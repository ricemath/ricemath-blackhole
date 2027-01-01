//! WebAssembly interface of `ricemath-blackhole`. Named exports, no wasm-bindgen.
//!
//! The calls are the calls of `capi/` with another way to pass memory. A pointer is a `usize` (an `i32` in
//! the wasm file) into a block that `rmw_alloc` gave; `rmw_free` takes the block back. Each export checks
//! that its pointer and length lie inside one live block. A wrong pointer or length gives a status
//! (`RMW_NULL_POINTER` or `RMW_BAD_ARGUMENT`) and never a trap. After an error the outputs are unchanged.
//!
//! * `rmw_<module>_<name>(inputs..., out)`: the plain call. `out` is a block with room for one `f64`.
//! * `rmw_<module>_<name>_with(settings, inputs..., out)`: the same with a settings handle.
//! * `rmw_<module>_<name>_u(settings, values, std_devs, out)`: `values` and `std_devs` are blocks of
//!   `n` doubles; `out` has 3 doubles: value, standard deviation, kind of the warning (`RMW_WARNING_*`).
//!   The forms without settings do not take the first argument.
//! * `rmw_<module>_<name>_propagate(settings, values, std_devs, correlation, gradient, out)`: as `_u`;
//!   `correlation` is 0 or `n * n` doubles; `gradient` has `n` doubles.
//! * `rmw_batch_<name>`: one block of doubles for each input, a length, and a result block.
//! * `rmw_settings_*`: a settings handle (a number) and config text in and out. A config error writes
//!   three `u32` (line, start, end) to the optional `detail` block (0 for none).
//!
//! The crate has no `_budget` calls: the root crate has no `_budget` function yet.
#![expect(
    clippy::indexing_slicing,
    reason = "the exports check each pointer and length before they index a block"
)]

use core::alloc::Layout;
use core::ptr;
use ricemath_blackhole::{
    ConfigError, ConfigErrorKind, Error, Measured, Settings, UncertainError, WarningKind,
    batch::{self, BatchError},
};
use std::alloc::{alloc_zeroed, dealloc};
use std::sync::{Mutex, MutexGuard, PoisonError};

/// Success.
pub const RMW_OK: i32 = 0;
/// A required pointer is 0.
pub const RMW_NULL_POINTER: i32 = 1;
/// An internal error.
pub const RMW_INTERNAL: i32 = 2;
/// A pointer or length is not inside a live block, text is not UTF-8, or a handle or index is wrong.
pub const RMW_BAD_ARGUMENT: i32 = 3;
/// The caller buffer is too small; the needed size is written.
pub const RMW_BUFFER_TOO_SMALL: i32 = 4;
/// `Error::OutOfRange`.
pub const RMW_ERROR_OUT_OF_RANGE: i32 = 10;
/// `Error::NotFinite`.
pub const RMW_ERROR_NOT_FINITE: i32 = 11;
/// `UncertainError::BadStdDev`.
pub const RMW_UNCERTAIN_BAD_STD_DEV: i32 = 20;
/// `UncertainError::BadCorrelation`.
pub const RMW_UNCERTAIN_BAD_CORRELATION: i32 = 21;
/// `UncertainError::Unavailable`.
pub const RMW_UNCERTAIN_UNAVAILABLE: i32 = 22;
/// First status of a `ConfigErrorKind` (30 unknown key ... 39 not supported, as in the C library).
pub const RMW_CONFIG_FIRST: i32 = 30;

/// The largest block.
const MAX_BLOCK: usize = 1 << 28;

static BLOCKS: Mutex<Vec<(usize, usize)>> = Mutex::new(Vec::new());
static SETTINGS: Mutex<Vec<Option<Settings>>> = Mutex::new(Vec::new());

fn lock<T>(m: &Mutex<T>) -> MutexGuard<'_, T> {
    m.lock().unwrap_or_else(PoisonError::into_inner)
}

fn layout(len: usize) -> Option<Layout> {
    Layout::from_size_align(len, 16).ok()
}

// ---- blocks of the caller ----

/// Gives a zeroed block of `len` bytes (16-byte aligned) and returns its pointer; 0 when `len` is 0, more
/// than 256 MiB, or no memory is left.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_alloc(len: usize) -> usize {
    if len == 0 || len > MAX_BLOCK {
        return 0;
    }
    let Some(l) = layout(len) else { return 0 };
    // SAFETY: `l` has a size that is not 0.
    let p = unsafe { alloc_zeroed(l) };
    if p.is_null() {
        return 0;
    }
    let addr = p.expose_provenance();
    lock(&BLOCKS).push((addr, len));
    addr
}

/// Takes a block back. `ptr` and `len` must be those of `rmw_alloc`; else the status is `RMW_BAD_ARGUMENT`
/// and nothing is freed (a second free also gives this status).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_free(ptr: usize, len: usize) -> i32 {
    let mut blocks = lock(&BLOCKS);
    let Some(i) = blocks.iter().position(|&(p, l)| p == ptr && l == len) else {
        return RMW_BAD_ARGUMENT;
    };
    blocks.swap_remove(i);
    let Some(l) = layout(len) else {
        return RMW_INTERNAL;
    };
    // SAFETY: the pair came from `alloc_zeroed` with this layout and the registry no longer has it, so
    // it is freed once.
    unsafe { dealloc(ptr::with_exposed_provenance_mut::<u8>(ptr), l) };
    RMW_OK
}

/// Checks that `ptr..ptr+len` lies inside one live block.
fn check(addr: usize, len: usize) -> Result<(), i32> {
    if addr == 0 {
        return Err(RMW_NULL_POINTER);
    }
    let end = addr.checked_add(len).ok_or(RMW_BAD_ARGUMENT)?;
    if lock(&BLOCKS)
        .iter()
        .any(|&(p, l)| addr >= p && end <= p + l)
    {
        Ok(())
    } else {
        Err(RMW_BAD_ARGUMENT)
    }
}

fn read_bytes(addr: usize, len: usize) -> Result<Vec<u8>, i32> {
    check(addr, len)?;
    let mut v = vec![0_u8; len];
    // SAFETY: `check` showed that `len` bytes at `addr` are inside a live block; `v` has `len` bytes.
    unsafe {
        ptr::copy_nonoverlapping(
            ptr::with_exposed_provenance::<u8>(addr),
            v.as_mut_ptr(),
            len,
        );
    }
    Ok(v)
}

fn write_bytes(addr: usize, data: &[u8]) -> Result<(), i32> {
    check(addr, data.len())?;
    // SAFETY: `check` showed that the bytes are inside a live block; `ptr::copy` allows overlap.
    unsafe {
        ptr::copy(
            data.as_ptr(),
            ptr::with_exposed_provenance_mut::<u8>(addr),
            data.len(),
        );
    }
    Ok(())
}

fn read_f64s(addr: usize, n: usize) -> Result<Vec<f64>, i32> {
    let len = n.checked_mul(8).ok_or(RMW_BAD_ARGUMENT)?;
    let b = read_bytes(addr, len)?;
    Ok(b.chunks_exact(8)
        .map(|c| f64::from_le_bytes(c.try_into().unwrap_or([0; 8])))
        .collect())
}

fn write_f64s(addr: usize, v: &[f64]) -> Result<(), i32> {
    let b: Vec<u8> = v.iter().flat_map(|x| x.to_le_bytes()).collect();
    write_bytes(addr, &b)
}

fn text(addr: usize, len: usize) -> Result<String, i32> {
    if len == 0 {
        return Ok(String::new());
    }
    String::from_utf8(read_bytes(addr, len)?).map_err(|_| RMW_BAD_ARGUMENT)
}

/// The status of a write.
fn st(r: Result<(), i32>) -> i32 {
    r.err().unwrap_or(RMW_OK)
}

macro_rules! tri {
    ($e:expr) => {
        match $e {
            Ok(v) => v,
            Err(status) => return status,
        }
    };
}

// ---- statuses ----

fn status_error(e: Error) -> i32 {
    match e {
        Error::OutOfRange { argument } => {
            note_argument(argument);
            RMW_ERROR_OUT_OF_RANGE
        }
        Error::NotFinite { argument } => {
            note_argument(argument);
            RMW_ERROR_NOT_FINITE
        }
        _ => RMW_INTERNAL,
    }
}

/// The argument name of the last `Error` that was turned into a status.
static LAST_ARGUMENT: Mutex<&'static str> = Mutex::new("");

fn note_argument(argument: &'static str) {
    if let Ok(mut g) = LAST_ARGUMENT.lock() {
        *g = argument;
    }
}

/// Writes the argument name of the last range or finite error to `buf` (`cap` bytes, no end byte).
/// `needed` (one `u64`) gets the length; a `cap` that is too small gives `RMW_BUFFER_TOO_SMALL`.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_last_error_argument(buf: usize, cap: usize, needed: usize) -> i32 {
    tri!(check(needed, 8));
    let t = LAST_ARGUMENT.lock().map_or("", |g| *g);
    tri!(write_bytes(needed, &(t.len() as u64).to_le_bytes()));
    if cap < t.len() {
        return RMW_BUFFER_TOO_SMALL;
    }
    st(write_bytes(buf, t.as_bytes()))
}

/// The status of an `Error` of the Rust calls (for the host tests).
#[must_use]
pub fn status_of(e: &Error) -> i32 {
    status_error(*e)
}

fn status_uncertain(e: UncertainError) -> i32 {
    match e {
        UncertainError::BadStdDev { .. } => RMW_UNCERTAIN_BAD_STD_DEV,
        UncertainError::BadCorrelation { .. } => RMW_UNCERTAIN_BAD_CORRELATION,
        UncertainError::Unavailable(_) => RMW_UNCERTAIN_UNAVAILABLE,
        UncertainError::Plain(p) => status_error(p),
        _ => RMW_INTERNAL,
    }
}

fn status_config(e: &ConfigError, detail: usize) -> i32 {
    let code = match e.kind {
        ConfigErrorKind::UnknownKey => 0,
        ConfigErrorKind::UnknownSet => 1,
        ConfigErrorKind::BadNumber => 2,
        ConfigErrorKind::OutOfRange => 3,
        ConfigErrorKind::NegativeStdDev => 4,
        ConfigErrorKind::BadSyntax => 5,
        ConfigErrorKind::TooDeep => 6,
        ConfigErrorKind::DuplicateKey => 7,
        ConfigErrorKind::DuplicateSection => 8,
        ConfigErrorKind::NotSupported => 9,
        _ => return RMW_INTERNAL,
    };
    if detail != 0 {
        let b: Vec<u8> = [e.line, e.start, e.end]
            .iter()
            .flat_map(|x| x.to_le_bytes())
            .collect();
        let _ = write_bytes(detail, &b);
    }
    RMW_CONFIG_FIRST + code
}

/// A measured number of the caller.
///
/// # Errors
/// `UncertainError::BadStdDev` when the standard deviation is not valid.
pub fn meas(value: f64, std_dev: f64) -> Result<Measured<f64>, UncertainError> {
    Measured::new(value, std_dev).map_err(|_| UncertainError::BadStdDev { input: "std_devs" })
}

fn warning_kind(w: Option<ricemath_blackhole::Warning>) -> f64 {
    match w.map(|w| w.kind) {
        None => 0.0,
        Some(WarningKind::NearLimit) => 1.0,
        Some(_) => 2.0,
    }
}

// ---- settings handles ----

fn settings_of(handle: u32) -> Result<Settings, i32> {
    let i = usize::try_from(handle).map_err(|_| RMW_BAD_ARGUMENT)?;
    lock(&SETTINGS)
        .get(i.wrapping_sub(1))
        .copied()
        .flatten()
        .ok_or(RMW_BAD_ARGUMENT)
}

fn settings_edit<T>(
    handle: u32,
    f: impl FnOnce(&mut Settings) -> Result<T, ConfigError>,
    detail: usize,
) -> Result<T, i32> {
    let i = usize::try_from(handle).map_err(|_| RMW_BAD_ARGUMENT)?;
    let mut all = lock(&SETTINGS);
    let slot = all
        .get_mut(i.wrapping_sub(1))
        .and_then(Option::as_mut)
        .ok_or(RMW_BAD_ARGUMENT)?;
    let mut copy = *slot;
    match f(&mut copy) {
        Ok(v) => {
            *slot = copy;
            Ok(v)
        }
        Err(e) => Err(status_config(&e, detail)),
    }
}

/// Makes a settings object with the default values and returns its handle (never 0).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_new() -> u32 {
    let mut all = lock(&SETTINGS);
    let i = all.iter().position(Option::is_none).unwrap_or_else(|| {
        all.push(None);
        all.len() - 1
    });
    all[i] = Some(Settings::DEFAULT);
    u32::try_from(i + 1).unwrap_or(0)
}

/// Frees a settings object. A handle that is not live gives `RMW_BAD_ARGUMENT`.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_free(handle: u32) -> i32 {
    let i = usize::try_from(handle).unwrap_or(0);
    match lock(&SETTINGS).get_mut(i.wrapping_sub(1)) {
        Some(slot @ Some(_)) => {
            *slot = None;
            RMW_OK
        }
        _ => RMW_BAD_ARGUMENT,
    }
}

/// Sets the settings to the default values.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_reset(handle: u32) -> i32 {
    st(settings_edit(
        handle,
        |s| {
            *s = Settings::DEFAULT;
            Ok(())
        },
        0,
    ))
}

/// Writes the value and the standard deviation of a setting to `out` (2 doubles).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_get(handle: u32, key: usize, key_len: usize, out: usize) -> i32 {
    let s = tri!(settings_of(handle));
    let k = tri!(text(key, key_len));
    tri!(check(out, 16));
    match s.get(&k) {
        Some(m) => st(write_f64s(out, &[m.value(), m.std_dev()])),
        None => RMW_CONFIG_FIRST,
    }
}

/// Sets the value and the standard deviation of a setting.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_set(
    handle: u32,
    key: usize,
    key_len: usize,
    value: f64,
    std_dev: f64,
    detail: usize,
) -> i32 {
    let k = tri!(text(key, key_len));
    let Ok(m) = Measured::new(value, std_dev) else {
        return RMW_UNCERTAIN_BAD_STD_DEV;
    };
    st(settings_edit(handle, |s| s.set(&k, m), detail))
}

/// Sets an exact setting to the fraction `num / den`.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_set_fraction(
    handle: u32,
    key: usize,
    key_len: usize,
    num: i64,
    den: i64,
    detail: usize,
) -> i32 {
    let k = tri!(text(key, key_len));
    st(settings_edit(
        handle,
        |s| s.set_fraction(&k, num, den),
        detail,
    ))
}

/// Sets a setting from a named calibration set.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_set_named(
    handle: u32,
    key: usize,
    key_len: usize,
    set_key: usize,
    set_key_len: usize,
    detail: usize,
) -> i32 {
    let k = tri!(text(key, key_len));
    let n = tri!(text(set_key, set_key_len));
    st(settings_edit(handle, |s| s.set_named(&k, &n), detail))
}

/// Applies config text (YAML form). The number of keys applied is written to `applied` (one `u32`).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_apply_yaml(
    handle: u32,
    text_ptr: usize,
    text_len: usize,
    applied: usize,
    detail: usize,
) -> i32 {
    let t = tri!(text(text_ptr, text_len));
    tri!(check(applied, 4));
    let n = tri!(settings_edit(handle, |s| s.apply_yaml(&t), detail));
    st(write_bytes(
        applied,
        &u32::try_from(n).unwrap_or(u32::MAX).to_le_bytes(),
    ))
}

/// Applies config text (environment form). The number of keys applied is written to `applied` (one `u32`).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_apply_env_text(
    handle: u32,
    text_ptr: usize,
    text_len: usize,
    applied: usize,
    detail: usize,
) -> i32 {
    let t = tri!(text(text_ptr, text_len));
    tri!(check(applied, 4));
    let n = tri!(settings_edit(handle, |s| s.apply_env_text(&t), detail));
    st(write_bytes(
        applied,
        &u32::try_from(n).unwrap_or(u32::MAX).to_le_bytes(),
    ))
}

/// Applies one environment variable. `used` (one `u32`) gets 1 when the name is a setting, else 0.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_apply_env_var(
    handle: u32,
    name: usize,
    name_len: usize,
    value: usize,
    value_len: usize,
    used: usize,
    detail: usize,
) -> i32 {
    let n = tri!(text(name, name_len));
    let v = tri!(text(value, value_len));
    tri!(check(used, 4));
    let b = tri!(settings_edit(handle, |s| s.apply_env_var(&n, &v), detail));
    st(write_bytes(used, &u32::from(b).to_le_bytes()))
}

/// Writes the settings as YAML text to `buf` (`cap` bytes, no end byte). `needed` (one `u64`) gets the
/// length of the text; a `cap` that is too small gives `RMW_BUFFER_TOO_SMALL` and leaves `buf` unchanged.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_yaml(handle: u32, buf: usize, cap: usize, needed: usize) -> i32 {
    let s = tri!(settings_of(handle));
    tri!(check(needed, 8));
    let t = s.yaml().to_string();
    tri!(write_bytes(needed, &(t.len() as u64).to_le_bytes()));
    if cap < t.len() {
        return RMW_BUFFER_TOO_SMALL;
    }
    st(write_bytes(buf, t.as_bytes()))
}

/// Writes the fingerprint of the settings to `out` (one `u64`).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_fingerprint(handle: u32, out: usize) -> i32 {
    let s = tri!(settings_of(handle));
    st(write_bytes(out, &s.fingerprint().to_le_bytes()))
}

/// Checks the settings.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_settings_validate(handle: u32, detail: usize) -> i32 {
    let s = tri!(settings_of(handle));
    match s.validate() {
        Ok(()) => RMW_OK,
        Err(e) => status_config(&e, detail),
    }
}

// Number forms keep fractions in integer form across the wasm boundary.
fn number_ratio_input(
    num: i64,
    den: i64,
    argument: &'static str,
    rounded: bool,
) -> Result<ricemath_blackhole::Fraction, i32> {
    use ricemath_blackhole::{ExactNumber, Fraction};
    let error = || status_error(Error::OutOfRange { argument });
    let fraction = Fraction::new(i128::from(num), i128::from(den)).ok_or_else(error)?;
    if rounded && fraction.denom() == 1 {
        let integer = i64::try_from(fraction.numer()).map_err(|_| error())?;
        integer.to_f64().ok_or_else(error)?;
    }
    Ok(fraction)
}

fn number_ratio_output(out: usize, value: ricemath_blackhole::Fraction) -> Result<(), i32> {
    let mut bytes = [0_u8; 32];
    let (num, den) = bytes.split_at_mut(16);
    num.copy_from_slice(&value.numer().to_le_bytes());
    den.copy_from_slice(&value.denom().to_le_bytes());
    write_bytes(out, &bytes)
}

// The shared list can contain no exact formula yet.
const _: fn(usize, ricemath_blackhole::Fraction) -> Result<(), i32> = number_ratio_output;

// ---- the calls of the modules ----

macro_rules! plain_fn {
    ($name:ident, $path:path, ($($a:ident),+)) => {
        /// The plain call of a function: default settings. The result goes to `out` (one double).
        #[unsafe(no_mangle)]
        pub extern "C" fn $name($($a: f64,)+ out: usize) -> i32 {
            tri!(check(out, 8));
            match $path($($a),+) {
                Ok(v) => st(write_f64s(out, &[v])),
                Err(e) => status_error(e),
            }
        }
    };
}

macro_rules! with_fn {
    ($name:ident, $path:path, ($($a:ident),+)) => {
        /// The `_with` call of a function: a settings handle comes first.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(settings: u32, $($a: f64,)+ out: usize) -> i32 {
            let s = tri!(settings_of(settings));
            tri!(check(out, 8));
            match $path(&s, $($a),+) {
                Ok(v) => st(write_f64s(out, &[v])),
                Err(e) => status_error(e),
            }
        }
    };
}

/// Reads the values and standard deviations of `$n` inputs and makes the measured numbers.
macro_rules! measured_inputs {
    ($n:literal, $values:ident, $std_devs:ident, $v:ident, $sd:ident) => {
        tri!(check($values, 8 * $n));
        tri!(check($std_devs, 8 * $n));
        let $v = tri!(read_f64s($values, $n));
        let $sd = tri!(read_f64s($std_devs, $n));
    };
}

macro_rules! u_fn {
    (settings, $n:literal, $m:ident, $u:ident, $name:ident, ($($a:ident),+)) => {
        /// The `_u` form: values and standard deviations in, value, standard deviation and warning out.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(settings: u32, values: usize, std_devs: usize, out: usize) -> i32 {
            let s = tri!(settings_of(settings));
            tri!(check(out, 24));
            measured_inputs!($n, values, std_devs, v, sd);
            let mut i = 0;
            $(let $a = tri!(meas(v[i], sd[i]).map_err(status_uncertain)); i += 1;)+
            let _ = i;
            match ricemath_blackhole::$m::$u(&s, $($a),+) {
                Ok(r) => st(write_f64s(out, &[r.value, r.std_dev, warning_kind(r.warning)])),
                Err(e) => status_uncertain(e),
            }
        }
    };
    (nosettings, $n:literal, $m:ident, $u:ident, $name:ident, ($($a:ident),+)) => {
        /// The `_u` form: values and standard deviations in, value, standard deviation and warning out.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(values: usize, std_devs: usize, out: usize) -> i32 {
            tri!(check(out, 24));
            measured_inputs!($n, values, std_devs, v, sd);
            let mut i = 0;
            $(let $a = tri!(meas(v[i], sd[i]).map_err(status_uncertain)); i += 1;)+
            let _ = i;
            match ricemath_blackhole::$m::$u($($a),+) {
                Ok(r) => st(write_f64s(out, &[r.value, r.std_dev, warning_kind(r.warning)])),
                Err(e) => status_uncertain(e),
            }
        }
    };
}

/// The inputs of a `_propagate` call: arrays of `$n`, and the optional correlation matrix.
macro_rules! propagate_inputs {
    ($n:literal, $values:ident, $std_devs:ident, $correlation:ident, $gradient:ident, $out:ident,
     $v:ident, $sd:ident, $c:ident) => {
        tri!(check($out, 24));
        tri!(check($gradient, 8 * $n));
        measured_inputs!($n, $values, $std_devs, $v, $sd);
        let $v: [f64; $n] = tri!($v.try_into().map_err(|_| RMW_INTERNAL));
        let $sd: [f64; $n] = tri!($sd.try_into().map_err(|_| RMW_INTERNAL));
        let $c = if $correlation == 0 {
            None
        } else {
            let flat = tri!(read_f64s($correlation, $n * $n));
            let mut m = [[0.0_f64; $n]; $n];
            for (row, values) in m.iter_mut().zip(flat.chunks($n)) {
                row.copy_from_slice(values);
            }
            Some(m)
        };
    };
}

macro_rules! propagate_fn {
    (settings, $n:literal, $m:ident, $p:ident, $name:ident) => {
        /// The `_propagate` form: values, standard deviations, optional correlation; the gradient is written.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(
            settings: u32,
            values: usize,
            std_devs: usize,
            correlation: usize,
            gradient: usize,
            out: usize,
        ) -> i32 {
            let s = tri!(settings_of(settings));
            propagate_inputs!($n, values, std_devs, correlation, gradient, out, v, sd, c);
            match ricemath_blackhole::$m::$p(&s, &v, &sd, c.as_ref()) {
                Ok(p) => {
                    let r = &p.output;
                    tri!(write_f64s(gradient, &p.gradient));
                    st(write_f64s(
                        out,
                        &[r.value, r.std_dev, warning_kind(r.warning)],
                    ))
                }
                Err(e) => status_uncertain(e),
            }
        }
    };
    (nosettings, $n:literal, $m:ident, $p:ident, $name:ident) => {
        /// The `_propagate` form: values, standard deviations, optional correlation; the gradient is written.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(
            values: usize,
            std_devs: usize,
            correlation: usize,
            gradient: usize,
            out: usize,
        ) -> i32 {
            propagate_inputs!($n, values, std_devs, correlation, gradient, out, v, sd, c);
            match ricemath_blackhole::$m::$p(&v, &sd, c.as_ref()) {
                Ok(p) => {
                    let r = &p.output;
                    tri!(write_f64s(gradient, &p.gradient));
                    st(write_f64s(
                        out,
                        &[r.value, r.std_dev, warning_kind(r.warning)],
                    ))
                }
                Err(e) => status_uncertain(e),
            }
        }
    };
}

// ---- the batch calls ----

/// Reads the input arrays of a batch call, checks all blocks, and writes the results.
fn batch_run(
    inputs: &[usize],
    len: usize,
    out: usize,
    out_len: usize,
    run: impl FnOnce(&[Vec<f64>], &mut [f64]) -> Result<(), BatchError>,
    detail: usize,
) -> i32 {
    if out_len < len {
        return RMW_BUFFER_TOO_SMALL;
    }
    if out_len > len {
        return RMW_BAD_ARGUMENT;
    }
    if len == 0 {
        return RMW_OK;
    }
    let mut cols = Vec::with_capacity(inputs.len());
    for &p in inputs {
        cols.push(tri!(read_f64s(p, len)));
    }
    tri!(check(out, 8 * len));
    let mut res = vec![0.0_f64; len];
    let r = run(&cols, &mut res);
    let status = match r {
        Ok(()) => RMW_OK,
        Err(BatchError::Element { index, error }) => {
            if detail != 0 {
                let i = u32::try_from(index).unwrap_or(u32::MAX);
                let _ = write_bytes(
                    detail,
                    &[0, i, i.saturating_add(1)]
                        .iter()
                        .flat_map(|x| u32::to_le_bytes(*x))
                        .collect::<Vec<u8>>(),
                );
            }
            status_error(error)
        }
        Err(_) => RMW_BAD_ARGUMENT,
    };
    // The results of the valid elements are written also when an element is not valid (it has NaN).
    if matches!(status, RMW_OK) || status != RMW_BAD_ARGUMENT {
        let w = write_f64s(out, &res);
        if w.is_err() {
            return st(w);
        }
    }
    status
}

macro_rules! batch_fn {
    ($name:ident, $path:path, ($($a:ident),+)) => {
        /// The batch call: `len` values of each input; the results go to `out` (`out_len` must equal `len`).
        /// An invalid element gets NaN and the first one gives its status, with its index in `detail[1]`.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name($($a: usize,)+ len: usize, out: usize, out_len: usize, detail: usize) -> i32 {
            batch_run(&[$($a),+], len, out, out_len, |c, o| {
                let mut it = c.iter();
                $(let $a = it.next().map_or(&[][..], Vec::as_slice);)+
                $path($($a,)+ o)
            }, detail)
        }
    };
    ($name:ident, $path:path, settings, ($($a:ident),+)) => {
        /// The batch call with a settings handle first.
        #[unsafe(no_mangle)]
        pub extern "C" fn $name(settings: u32, $($a: usize,)+ len: usize, out: usize, out_len: usize, detail: usize) -> i32 {
            let s = tri!(settings_of(settings));
            batch_run(&[$($a),+], len, out, out_len, |c, o| {
                let mut it = c.iter();
                $(let $a = it.next().map_or(&[][..], Vec::as_slice);)+
                $path(&s, $($a,)+ o)
            }, detail)
        }
    };
}

batch_fn!(
    rmw_batch_horizon_radius_rg,
    batch::horizon_radius_rg_batch,
    (spin)
);
batch_fn!(
    rmw_batch_isco_radius_rg,
    batch::isco_radius_rg_batch,
    (spin)
);
batch_fn!(
    rmw_batch_photon_orbit_radius_rg,
    batch::photon_orbit_radius_rg_batch,
    (spin)
);
batch_fn!(
    rmw_batch_isco_efficiency,
    batch::isco_efficiency_batch,
    (spin)
);
batch_fn!(
    rmw_batch_orbital_frequency_hz_with,
    batch::orbital_frequency_hz_batch,
    settings,
    (mass_msun, spin, radius_rg)
);
batch_fn!(
    rmw_batch_gw_frequency_hz_with,
    batch::gw_frequency_hz_batch,
    settings,
    (orbital_period_yr, redshift)
);
batch_fn!(
    rmw_batch_strain_amplitude_face_on_with,
    batch::strain_amplitude_face_on_batch,
    settings,
    (chirp_mass_msun, gw_frequency_hz, distance_mpc)
);

// ---- the calls of the quasinormal modes: the mode is a calibration set by its key (text) ----

fn mode_by_key(key: usize, key_len: usize) -> Result<ricemath_blackhole::QuasinormalMode, i32> {
    let k = text(key, key_len)?;
    ricemath_blackhole::QuasinormalMode::by_key(&k).ok_or(RMW_CONFIG_FIRST + 1)
}

/// `remnant::qnm_frequency_hz` with the default settings; `mode_key` is a text (`berti06_l2_m2_n0`).
#[unsafe(no_mangle)]
pub extern "C" fn rmw_remnant_qnm_frequency_hz(
    mode_key: usize,
    mode_key_len: usize,
    mass_final_msun: f64,
    spin_final: f64,
    out: usize,
) -> i32 {
    let mode = tri!(mode_by_key(mode_key, mode_key_len));
    tri!(check(out, 8));
    match ricemath_blackhole::remnant::qnm_frequency_hz(&mode, mass_final_msun, spin_final) {
        Ok(v) => st(write_f64s(out, &[v])),
        Err(e) => status_error(e),
    }
}

/// `remnant::qnm_frequency_hz_with`: a settings handle first.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_remnant_qnm_frequency_hz_with(
    settings: u32,
    mode_key: usize,
    mode_key_len: usize,
    mass_final_msun: f64,
    spin_final: f64,
    out: usize,
) -> i32 {
    let s = tri!(settings_of(settings));
    let mode = tri!(mode_by_key(mode_key, mode_key_len));
    tri!(check(out, 8));
    match ricemath_blackhole::remnant::qnm_frequency_hz_with(&s, &mode, mass_final_msun, spin_final)
    {
        Ok(v) => st(write_f64s(out, &[v])),
        Err(e) => status_error(e),
    }
}

/// `remnant::qnm_quality_factor`; `mode_key` is a text.
#[unsafe(no_mangle)]
pub extern "C" fn rmw_remnant_qnm_quality_factor(
    mode_key: usize,
    mode_key_len: usize,
    spin_final: f64,
    out: usize,
) -> i32 {
    let mode = tri!(mode_by_key(mode_key, mode_key_len));
    tri!(check(out, 8));
    match ricemath_blackhole::remnant::qnm_quality_factor(&mode, spin_final) {
        Ok(v) => st(write_f64s(out, &[v])),
        Err(e) => status_error(e),
    }
}

#[rustfmt::skip]
mod generated;
pub use generated::*;
