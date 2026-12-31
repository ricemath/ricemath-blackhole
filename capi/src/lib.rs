//! C interface of `ricemath-blackhole`: the status codes, the settings block of the caller and the
//! config text. The header `include/ricemath_blackhole.h` is written from this file by `tools/gen_capi.py`.
//!
//! Rules: each export is `rm_blackhole_<name>` and returns an `int32_t` status (0 is success). An export
//! allocates no memory, keeps no thread-local state and lets no panic through. After an error the outputs
//! are unchanged (the detail struct is the only exception: it describes the error). A text argument is a
//! pointer and a byte length (UTF-8, no end byte needed).
//!
//! The functions here call `Settings` and `config` of the root crate. This crate has no second parser.
#![expect(
    clippy::indexing_slicing,
    reason = "the exports check each pointer and length before they index a block"
)]
#![expect(
    missing_debug_implementations,
    reason = "the opaque C struct has no fields to show"
)]

use core::panic::AssertUnwindSafe;
use ricemath_blackhole::{
    ConfigError, ConfigErrorKind, Error, Measured, Settings, UncertainError, Warning, WarningKind,
};
use std::panic::catch_unwind;

// ---- status codes ----

/// Success.
pub const RM_BLACKHOLE_OK: i32 = 0;
/// A required pointer is null.
pub const RM_BLACKHOLE_NULL_POINTER: i32 = 1;
/// An internal error (a panic was caught, or a kind that this version does not know).
pub const RM_BLACKHOLE_INTERNAL: i32 = 2;
/// An argument is not valid for the call (text that is not UTF-8, a block with a wrong alignment, an index).
pub const RM_BLACKHOLE_BAD_ARGUMENT: i32 = 3;
/// The caller buffer is too small; the needed size is written.
pub const RM_BLACKHOLE_BUFFER_TOO_SMALL: i32 = 4;
/// `Error::OutOfRange`.
pub const RM_BLACKHOLE_ERROR_OUT_OF_RANGE: i32 = 10;
/// `Error::NotFinite`.
pub const RM_BLACKHOLE_ERROR_NOT_FINITE: i32 = 11;
/// `UncertainError::BadStdDev`.
pub const RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV: i32 = 20;
/// `UncertainError::BadCorrelation`.
pub const RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION: i32 = 21;
/// `UncertainError::Unavailable`.
pub const RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE: i32 = 22;
/// `ConfigErrorKind::UnknownKey`.
pub const RM_BLACKHOLE_CONFIG_UNKNOWN_KEY: i32 = 30;
/// `ConfigErrorKind::UnknownSet`.
pub const RM_BLACKHOLE_CONFIG_UNKNOWN_SET: i32 = 31;
/// `ConfigErrorKind::BadNumber`.
pub const RM_BLACKHOLE_CONFIG_BAD_NUMBER: i32 = 32;
/// `ConfigErrorKind::OutOfRange`.
pub const RM_BLACKHOLE_CONFIG_OUT_OF_RANGE: i32 = 33;
/// `ConfigErrorKind::NegativeStdDev`.
pub const RM_BLACKHOLE_CONFIG_NEGATIVE_STD_DEV: i32 = 34;
/// `ConfigErrorKind::BadSyntax`.
pub const RM_BLACKHOLE_CONFIG_BAD_SYNTAX: i32 = 35;
/// `ConfigErrorKind::TooDeep`.
pub const RM_BLACKHOLE_CONFIG_TOO_DEEP: i32 = 36;
/// `ConfigErrorKind::DuplicateKey`.
pub const RM_BLACKHOLE_CONFIG_DUPLICATE_KEY: i32 = 37;
/// `ConfigErrorKind::DuplicateSection`.
pub const RM_BLACKHOLE_CONFIG_DUPLICATE_SECTION: i32 = 38;
/// `ConfigErrorKind::NotSupported`.
pub const RM_BLACKHOLE_CONFIG_NOT_SUPPORTED: i32 = 39;

/// The kind of a warning: none.
pub const RM_BLACKHOLE_WARNING_NONE: i32 = 0;
/// The kind of a warning: `WarningKind::NearLimit`.
pub const RM_BLACKHOLE_WARNING_NEAR_LIMIT: i32 = 1;
/// The kind of a warning: `WarningKind::OutsideCalibration`.
pub const RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION: i32 = 2;

// ---- structs ----

/// The settings block of the caller. Its size and alignment come from `rm_blackhole_settings_size`
/// and `rm_blackhole_settings_align`. The content is private.
#[repr(C)]
pub struct RmBlackholeSettings {
    _opaque: [u8; 0],
}

/// A measured number.
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RmBlackholeMeasured {
    /// The value.
    pub value: f64,
    /// The standard deviation.
    pub std_dev: f64,
}

/// An uncertain result. `warning_input` is a static text of `warning_input_len` bytes (null when no warning).
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RmBlackholeUncertain {
    /// The value.
    pub value: f64,
    /// The standard deviation.
    pub std_dev: f64,
    /// The kind of the warning (`RM_BLACKHOLE_WARNING_*`).
    pub warning_kind: i32,
    /// The name of the input of the warning.
    pub warning_input: *const u8,
    /// The length of `warning_input` in bytes.
    pub warning_input_len: usize,
}

/// An uncertainty budget.
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RmBlackholeBudget {
    /// The value.
    pub value: f64,
    /// The part from the inputs.
    pub from_inputs: f64,
    /// The part from the settings.
    pub from_settings: f64,
    /// The scatter.
    pub scatter: f64,
    /// The total.
    pub total: f64,
    /// The kind of the warning (`RM_BLACKHOLE_WARNING_*`).
    pub warning_kind: i32,
    /// The name of the input of the warning.
    pub warning_input: *const u8,
    /// The length of `warning_input` in bytes.
    pub warning_input_len: usize,
}

/// The detail of an error. The texts are static and have no end byte. Pass null when not needed.
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RmBlackholeDetail {
    /// The status that the call returned.
    pub kind: i32,
    /// The name of the argument that is wrong.
    pub argument: *const u8,
    /// The length of `argument` in bytes.
    pub argument_len: usize,
    /// The reason.
    pub reason: *const u8,
    /// The length of `reason` in bytes.
    pub reason_len: usize,
    /// The line of the config text (first line 1; 0 for a call that is not a text).
    pub line: u32,
    /// The first byte of the wrong text.
    pub start: u32,
    /// The byte after the wrong text.
    pub end: u32,
}

/// The text of one setting (see `Settings::info`). Each text is static, UTF-8, with no end byte.
#[repr(C)]
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RmBlackholeInfo {
    /// The key.
    pub key: *const u8,
    /// The length of `key`.
    pub key_len: usize,
    /// The unit, `-` for none.
    pub unit: *const u8,
    /// The length of `unit`.
    pub unit_len: usize,
    /// The citation.
    pub citation: *const u8,
    /// The length of `citation`.
    pub citation_len: usize,
    /// The locator in the citation.
    pub locator: *const u8,
    /// The length of `locator`.
    pub locator_len: usize,
    /// The description.
    pub text: *const u8,
    /// The length of `text`.
    pub text_len: usize,
    /// 1 when the default is exact, else 0.
    pub exact: i32,
}

// ---- conversions of results and errors (used by each export) ----

/// Writes the detail (when the pointer is not null) and gives the status.
fn fail(
    detail: *mut RmBlackholeDetail,
    status: i32,
    argument: &'static str,
    reason: &'static str,
    at: (u32, u32, u32),
) -> i32 {
    if !detail.is_null() {
        // SAFETY: the caller promises that a non-null `detail` points to a writable detail struct.
        unsafe {
            detail.write(RmBlackholeDetail {
                kind: status,
                argument: argument.as_ptr(),
                argument_len: argument.len(),
                reason: reason.as_ptr(),
                reason_len: reason.len(),
                line: at.0,
                start: at.1,
                end: at.2,
            });
        }
    }
    status
}

/// The status of a `ConfigErrorKind`.
#[must_use]
pub fn status_of_config_kind(kind: ConfigErrorKind) -> i32 {
    match kind {
        ConfigErrorKind::UnknownKey => RM_BLACKHOLE_CONFIG_UNKNOWN_KEY,
        ConfigErrorKind::UnknownSet => RM_BLACKHOLE_CONFIG_UNKNOWN_SET,
        ConfigErrorKind::BadNumber => RM_BLACKHOLE_CONFIG_BAD_NUMBER,
        ConfigErrorKind::OutOfRange => RM_BLACKHOLE_CONFIG_OUT_OF_RANGE,
        ConfigErrorKind::NegativeStdDev => RM_BLACKHOLE_CONFIG_NEGATIVE_STD_DEV,
        ConfigErrorKind::BadSyntax => RM_BLACKHOLE_CONFIG_BAD_SYNTAX,
        ConfigErrorKind::TooDeep => RM_BLACKHOLE_CONFIG_TOO_DEEP,
        ConfigErrorKind::DuplicateKey => RM_BLACKHOLE_CONFIG_DUPLICATE_KEY,
        ConfigErrorKind::DuplicateSection => RM_BLACKHOLE_CONFIG_DUPLICATE_SECTION,
        ConfigErrorKind::NotSupported => RM_BLACKHOLE_CONFIG_NOT_SUPPORTED,
        _ => RM_BLACKHOLE_INTERNAL,
    }
}

/// The status of a `ConfigError`, with its detail.
pub fn status_of_config_error(e: ConfigError, detail: *mut RmBlackholeDetail) -> i32 {
    fail(
        detail,
        status_of_config_kind(e.kind),
        "",
        e.kind.text(),
        (e.line, e.start, e.end),
    )
}

/// The status of an `Error`, with its detail.
pub fn status_of_error(e: Error, detail: *mut RmBlackholeDetail) -> i32 {
    match e {
        Error::OutOfRange { argument } => fail(
            detail,
            RM_BLACKHOLE_ERROR_OUT_OF_RANGE,
            argument,
            "the argument is outside its range",
            (0, 0, 0),
        ),
        Error::NotFinite { argument } => fail(
            detail,
            RM_BLACKHOLE_ERROR_NOT_FINITE,
            argument,
            "the result is not finite",
            (0, 0, 0),
        ),
        _ => fail(
            detail,
            RM_BLACKHOLE_INTERNAL,
            "",
            "unknown kind of error",
            (0, 0, 0),
        ),
    }
}

/// The status of an `UncertainError`, with its detail.
pub fn status_of_uncertain_error(e: UncertainError, detail: *mut RmBlackholeDetail) -> i32 {
    match e {
        UncertainError::BadStdDev { input } => fail(
            detail,
            RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV,
            input,
            "the standard deviation is negative, infinite or NaN",
            (0, 0, 0),
        ),
        UncertainError::BadCorrelation { reason } => fail(
            detail,
            RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION,
            "",
            reason,
            (0, 0, 0),
        ),
        UncertainError::Unavailable(u) => fail(
            detail,
            RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE,
            "",
            u.reason,
            (0, 0, 0),
        ),
        UncertainError::Plain(p) => status_of_error(p, detail),
        _ => fail(
            detail,
            RM_BLACKHOLE_INTERNAL,
            "",
            "unknown kind of error",
            (0, 0, 0),
        ),
    }
}

fn warning_parts(w: Option<Warning>) -> (i32, *const u8, usize) {
    match w {
        None => (RM_BLACKHOLE_WARNING_NONE, core::ptr::null(), 0),
        Some(w) => {
            let kind = match w.kind {
                WarningKind::NearLimit => RM_BLACKHOLE_WARNING_NEAR_LIMIT,
                _ => RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION,
            };
            (kind, w.input.as_ptr(), w.input.len())
        }
    }
}

/// The C struct of an uncertain result.
#[must_use]
pub fn uncertain_to_c(u: ricemath_blackhole::Uncertain<f64>) -> RmBlackholeUncertain {
    let (warning_kind, warning_input, warning_input_len) = warning_parts(u.warning);
    RmBlackholeUncertain {
        value: u.value,
        std_dev: u.std_dev,
        warning_kind,
        warning_input,
        warning_input_len,
    }
}

/// The C struct of a budget.
#[must_use]
pub fn budget_to_c(b: ricemath_blackhole::Budget<f64>) -> RmBlackholeBudget {
    let (warning_kind, warning_input, warning_input_len) = warning_parts(b.warning);
    RmBlackholeBudget {
        value: b.value,
        from_inputs: b.from_inputs,
        from_settings: b.from_settings,
        scatter: b.scatter,
        total: b.total,
        warning_kind,
        warning_input,
        warning_input_len,
    }
}

// ---- helpers for the exports ----

/// Runs `f` and turns a panic into the internal status.
fn guard(f: impl FnOnce() -> i32) -> i32 {
    catch_unwind(AssertUnwindSafe(f)).unwrap_or(RM_BLACKHOLE_INTERNAL)
}

fn null(detail: *mut RmBlackholeDetail, argument: &'static str) -> i32 {
    fail(
        detail,
        RM_BLACKHOLE_NULL_POINTER,
        argument,
        "the pointer is null",
        (0, 0, 0),
    )
}

/// A text argument: pointer and length.
///
/// # Safety
/// A non-null `ptr` must point to `len` readable bytes.
unsafe fn text<'a>(
    ptr: *const u8,
    len: usize,
    name: &'static str,
    detail: *mut RmBlackholeDetail,
) -> Result<&'a str, i32> {
    if ptr.is_null() {
        return Err(null(detail, name));
    }
    // SAFETY: the caller promises `len` readable bytes at the non-null `ptr`.
    let bytes = unsafe { core::slice::from_raw_parts(ptr, len) };
    core::str::from_utf8(bytes).map_err(|_| {
        fail(
            detail,
            RM_BLACKHOLE_BAD_ARGUMENT,
            name,
            "the text is not UTF-8",
            (0, 0, 0),
        )
    })
}

fn check_block(ptr: *const RmBlackholeSettings, detail: *mut RmBlackholeDetail) -> Result<(), i32> {
    if ptr.is_null() {
        return Err(null(detail, "settings"));
    }
    if (ptr as usize) % align_of::<Settings>() != 0 {
        return Err(fail(
            detail,
            RM_BLACKHOLE_BAD_ARGUMENT,
            "settings",
            "the block has a wrong alignment",
            (0, 0, 0),
        ));
    }
    Ok(())
}

/// A settings block that `rm_blackhole_settings_default` filled.
///
/// # Safety
/// A non-null `ptr` must point to a block of `rm_blackhole_settings_size` bytes that holds settings.
unsafe fn settings_ref<'a>(
    ptr: *const RmBlackholeSettings,
    detail: *mut RmBlackholeDetail,
) -> Result<&'a Settings, i32> {
    check_block(ptr, detail)?;
    // SAFETY: not null and aligned (checked); the caller promises that the block holds settings.
    Ok(unsafe { &*ptr.cast::<Settings>() })
}

/// The same, writable.
///
/// # Safety
/// As `settings_ref`; and nothing else uses the block during the call.
unsafe fn settings_mut<'a>(
    ptr: *mut RmBlackholeSettings,
    detail: *mut RmBlackholeDetail,
) -> Result<&'a mut Settings, i32> {
    check_block(ptr, detail)?;
    // SAFETY: not null and aligned (checked); the caller promises that the block holds settings
    // and that nothing else uses it.
    Ok(unsafe { &mut *ptr.cast::<Settings>() })
}

/// Writes `value` to a non-null `out`.
fn put<T>(out: *mut T, value: T, detail: *mut RmBlackholeDetail, name: &'static str) -> i32 {
    if out.is_null() {
        return null(detail, name);
    }
    // SAFETY: `out` is not null; the caller promises that it is aligned and writable.
    unsafe { out.write(value) };
    RM_BLACKHOLE_OK
}

macro_rules! tri {
    ($e:expr) => {
        match $e {
            Ok(v) => v,
            Err(status) => return status,
        }
    };
}

// ---- exports ----

/// Gives the size in bytes of the settings block.
///
/// # Safety
/// `out` must be null or point to a writable `size_t`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_size(out: *mut usize) -> i32 {
    guard(|| put(out, size_of::<Settings>(), core::ptr::null_mut(), "out"))
}

/// Gives the alignment in bytes of the settings block.
///
/// # Safety
/// `out` must be null or point to a writable `size_t`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_align(out: *mut usize) -> i32 {
    guard(|| put(out, align_of::<Settings>(), core::ptr::null_mut(), "out"))
}

/// Writes the default settings into the block of the caller.
///
/// # Safety
/// `settings` must be null or point to a writable block of the size and alignment of the settings.
/// `detail` must be null or point to a writable detail struct.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_default(
    settings: *mut RmBlackholeSettings,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        tri!(check_block(settings, detail));
        // SAFETY: not null and aligned (checked); the caller promises the block is writable and big enough.
        unsafe { settings.cast::<Settings>().write(Settings::DEFAULT) };
        RM_BLACKHOLE_OK
    })
}

/// Reads a value and its standard deviation by key (`constants.speed_of_light`). With `_sd` at the end of
/// the key, the value is that standard deviation.
///
/// # Safety
/// The pointers must be null or valid: `settings` holds settings, `key` has `key_len` bytes,
/// `out` and `detail` are writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_get(
    settings: *const RmBlackholeSettings,
    key: *const u8,
    key_len: usize,
    out: *mut RmBlackholeMeasured,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_ref(settings, detail) });
        // SAFETY: as above.
        let key = tri!(unsafe { text(key, key_len, "key", detail) });
        if out.is_null() {
            return null(detail, "out");
        }
        let Some(m) = s.get(key) else {
            return status_of_config_error(
                ConfigError {
                    kind: ConfigErrorKind::UnknownKey,
                    line: 0,
                    start: 0,
                    end: 0,
                },
                detail,
            );
        };
        put(
            out,
            RmBlackholeMeasured {
                value: m.value(),
                std_dev: m.std_dev(),
            },
            detail,
            "out",
        )
    })
}

/// Sets a value and its standard deviation by key. With `_sd` at the end of the key it sets only the
/// standard deviation, to `value`.
///
/// # Safety
/// As `rm_blackhole_settings_get`; `settings` is writable and not used by another thread.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_set(
    settings: *mut RmBlackholeSettings,
    key: *const u8,
    key_len: usize,
    value: f64,
    std_dev: f64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let key = tri!(unsafe { text(key, key_len, "key", detail) });
        let m = match Measured::new(value, std_dev) {
            Ok(m) => m,
            Err(e) => return status_of_uncertain_error(e.into(), detail),
        };
        match s.set(key, m) {
            Ok(()) => RM_BLACKHOLE_OK,
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Sets a value to the fraction `num / den` (an exact number).
///
/// # Safety
/// As `rm_blackhole_settings_set`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_set_fraction(
    settings: *mut RmBlackholeSettings,
    key: *const u8,
    key_len: usize,
    num: i64,
    den: i64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let key = tri!(unsafe { text(key, key_len, "key", detail) });
        match s.set_fraction(key, num, den) {
            Ok(()) => RM_BLACKHOLE_OK,
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Sets a field to a named set (for example `constants` to `codata2022_iau2015`).
///
/// # Safety
/// As `rm_blackhole_settings_set`; `set_key` has `set_key_len` bytes.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_set_named(
    settings: *mut RmBlackholeSettings,
    key: *const u8,
    key_len: usize,
    set_key: *const u8,
    set_key_len: usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let key = tri!(unsafe { text(key, key_len, "key", detail) });
        // SAFETY: as above.
        let set_key = tri!(unsafe { text(set_key, set_key_len, "set_key", detail) });
        match s.set_named(key, set_key) {
            Ok(()) => RM_BLACKHOLE_OK,
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Applies config text (the YAML subset). It writes the number of lines applied to `applied`.
///
/// # Safety
/// As `rm_blackhole_settings_set`; `applied` is null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_apply_yaml(
    settings: *mut RmBlackholeSettings,
    text_ptr: *const u8,
    text_len: usize,
    applied: *mut usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let t = tri!(unsafe { text(text_ptr, text_len, "text", detail) });
        if applied.is_null() {
            return null(detail, "applied");
        }
        match s.apply_yaml(t) {
            Ok(n) => put(applied, n, detail, "applied"),
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Applies the text of a `.env` file. It writes the number of lines applied to `applied`.
///
/// # Safety
/// As `rm_blackhole_settings_apply_yaml`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_apply_env_text(
    settings: *mut RmBlackholeSettings,
    text_ptr: *const u8,
    text_len: usize,
    applied: *mut usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let t = tri!(unsafe { text(text_ptr, text_len, "text", detail) });
        if applied.is_null() {
            return null(detail, "applied");
        }
        match s.apply_env_text(t) {
            Ok(n) => put(applied, n, detail, "applied"),
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Applies one environment variable. `used` gets 1 when the name is for this library, else 0.
///
/// # Safety
/// As `rm_blackhole_settings_apply_yaml`; `used` is null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_apply_env_var(
    settings: *mut RmBlackholeSettings,
    name: *const u8,
    name_len: usize,
    value: *const u8,
    value_len: usize,
    used: *mut i32,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_mut(settings, detail) });
        // SAFETY: as above.
        let name = tri!(unsafe { text(name, name_len, "name", detail) });
        // SAFETY: as above.
        let value = tri!(unsafe { text(value, value_len, "value", detail) });
        if used.is_null() {
            return null(detail, "used");
        }
        match s.apply_env_var(name, value) {
            Ok(b) => put(used, i32::from(b), detail, "used"),
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Counts the bytes that are written and writes the ones that fit.
struct Sink<'a> {
    buf: &'a mut [u8],
    needed: usize,
}

impl core::fmt::Write for Sink<'_> {
    fn write_str(&mut self, s: &str) -> core::fmt::Result {
        let end = self.needed + s.len();
        if end <= self.buf.len() {
            self.buf[self.needed..end].copy_from_slice(s.as_bytes());
        }
        self.needed = end;
        Ok(())
    }
}

/// Writes the settings as config text into the buffer of the caller, with an end byte 0 after it.
/// `needed` gets the length of the text without the end byte. When `cap` is below `needed + 1`, the
/// buffer is not changed and the status is `RM_BLACKHOLE_BUFFER_TOO_SMALL` (call with `buf` null and
/// `cap` 0 to ask for the size).
///
/// # Safety
/// As `rm_blackhole_settings_get`; `buf` is null or has `cap` writable bytes.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_yaml(
    settings: *const RmBlackholeSettings,
    buf: *mut u8,
    cap: usize,
    needed: *mut usize,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        use core::fmt::Write;
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_ref(settings, detail) });
        if needed.is_null() {
            return null(detail, "needed");
        }
        if buf.is_null() && cap != 0 {
            return null(detail, "buf");
        }
        let mut count = Sink {
            buf: &mut [],
            needed: 0,
        };
        let _ = write!(count, "{}", s.yaml());
        let n = count.needed;
        // SAFETY: `needed` is not null; the caller promises that it is writable.
        unsafe { needed.write(n) };
        if cap < n + 1 {
            return fail(
                detail,
                RM_BLACKHOLE_BUFFER_TOO_SMALL,
                "cap",
                "the buffer is too small",
                (0, 0, 0),
            );
        }
        // SAFETY: `buf` is not null here (cap > 0) and the caller promises `cap` writable bytes.
        let out = unsafe { core::slice::from_raw_parts_mut(buf, cap) };
        let mut sink = Sink {
            buf: out,
            needed: 0,
        };
        let _ = write!(sink, "{}", s.yaml());
        out[n] = 0;
        RM_BLACKHOLE_OK
    })
}

/// Gives the fingerprint (FNV-1a, 64 bit) of the written settings.
///
/// # Safety
/// As `rm_blackhole_settings_get`; `out` is null or a writable `uint64_t`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_fingerprint(
    settings: *const RmBlackholeSettings,
    out: *mut u64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_ref(settings, detail) });
        put(out, s.fingerprint(), detail, "out")
    })
}

/// Checks each value of the settings against its range.
///
/// # Safety
/// As `rm_blackhole_settings_get`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_validate(
    settings: *const RmBlackholeSettings,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_ref(settings, detail) });
        match s.validate() {
            Ok(()) => RM_BLACKHOLE_OK,
            Err(e) => status_of_config_error(e, detail),
        }
    })
}

/// Gives the number of settings that `rm_blackhole_settings_info` describes.
///
/// # Safety
/// `out` must be null or point to a writable `size_t`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_info_count(out: *mut usize) -> i32 {
    guard(|| put(out, Settings::info().len(), core::ptr::null_mut(), "out"))
}

/// Gives the key, unit, citation, locator and text of the setting at `index`.
///
/// # Safety
/// `out` and `detail` must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_settings_info(
    index: usize,
    out: *mut RmBlackholeInfo,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        if out.is_null() {
            return null(detail, "out");
        }
        let Some(i) = Settings::info().get(index) else {
            return fail(
                detail,
                RM_BLACKHOLE_BAD_ARGUMENT,
                "index",
                "the index is outside the list",
                (0, 0, 0),
            );
        };
        put(
            out,
            RmBlackholeInfo {
                key: i.key.as_ptr(),
                key_len: i.key.len(),
                unit: i.unit.as_ptr(),
                unit_len: i.unit.len(),
                citation: i.citation.as_ptr(),
                citation_len: i.citation.len(),
                locator: i.locator.as_ptr(),
                locator_len: i.locator.len(),
                text: i.text.as_ptr(),
                text_len: i.text.len(),
                exact: i32::from(i.exact),
            },
            detail,
            "out",
        )
    })
}

// ---- the functions of the modules kerr, accretion, winds and subgrid ----
//
// Each call is `status = rm_blackhole_<module>_<name>(inputs..., out, detail)`; the `_with` form takes
// the settings block first. The inputs are `double` with the unit in the name (as in Rust). `out` gets
// the result; after an error it is unchanged. `tools/gen_capi.py` reads the two macro forms below.

/// The plain call of a function: default settings.
macro_rules! plain_fn {
    ($name:ident, $path:path, ($($a:ident),+)) => {
        /// # Safety
        /// `out` and `detail` must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $name($($a: f64,)+ out: *mut f64, detail: *mut RmBlackholeDetail) -> i32 {
            guard(|| {
                if out.is_null() {
                    return null(detail, "out");
                }
                match $path($($a),+) {
                    Ok(v) => put(out, v, detail, "out"),
                    Err(e) => status_of_error(e, detail),
                }
            })
        }
    };
}

/// The `_with` call of a function: the settings block of the caller comes first.
macro_rules! with_fn {
    ($name:ident, $path:path, ($($a:ident),+)) => {
        /// # Safety
        /// `settings` must hold settings (see `rm_blackhole_settings_default`); `out` and `detail`
        /// must be null or writable.
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $name(
            settings: *const RmBlackholeSettings,
            $($a: f64,)+
            out: *mut f64,
            detail: *mut RmBlackholeDetail,
        ) -> i32 {
            guard(|| {
                // SAFETY: the caller promises valid pointers (see the function comment).
                let s = tri!(unsafe { settings_ref(settings, detail) });
                if out.is_null() {
                    return null(detail, "out");
                }
                match $path(s, $($a),+) {
                    Ok(v) => put(out, v, detail, "out"),
                    Err(e) => status_of_error(e, detail),
                }
            })
        }
    };
}

// kerr
plain_fn!(
    rm_blackhole_kerr_gravitational_radius,
    ricemath_blackhole::kerr::gravitational_radius,
    (mass_msun)
);
with_fn!(
    rm_blackhole_kerr_gravitational_radius_with,
    ricemath_blackhole::kerr::gravitational_radius_with,
    (mass_msun)
);
plain_fn!(
    rm_blackhole_kerr_horizon_radius_rg,
    ricemath_blackhole::kerr::horizon_radius_rg,
    (spin)
);
plain_fn!(
    rm_blackhole_kerr_isco_radius_rg,
    ricemath_blackhole::kerr::isco_radius_rg,
    (spin)
);
plain_fn!(
    rm_blackhole_kerr_photon_orbit_radius_rg,
    ricemath_blackhole::kerr::photon_orbit_radius_rg,
    (spin)
);
plain_fn!(
    rm_blackhole_kerr_orbit_specific_energy,
    ricemath_blackhole::kerr::orbit_specific_energy,
    (spin, radius_rg)
);
plain_fn!(
    rm_blackhole_kerr_isco_efficiency,
    ricemath_blackhole::kerr::isco_efficiency,
    (spin)
);
plain_fn!(
    rm_blackhole_kerr_orbital_frequency_hz,
    ricemath_blackhole::kerr::orbital_frequency_hz,
    (mass_msun, spin, radius_rg)
);
with_fn!(
    rm_blackhole_kerr_orbital_frequency_hz_with,
    ricemath_blackhole::kerr::orbital_frequency_hz_with,
    (mass_msun, spin, radius_rg)
);
plain_fn!(
    rm_blackhole_kerr_radial_epicyclic_frequency_hz,
    ricemath_blackhole::kerr::radial_epicyclic_frequency_hz,
    (mass_msun, spin, radius_rg)
);
with_fn!(
    rm_blackhole_kerr_radial_epicyclic_frequency_hz_with,
    ricemath_blackhole::kerr::radial_epicyclic_frequency_hz_with,
    (mass_msun, spin, radius_rg)
);
plain_fn!(
    rm_blackhole_kerr_vertical_epicyclic_frequency_hz,
    ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz,
    (mass_msun, spin, radius_rg)
);
with_fn!(
    rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with,
    ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz_with,
    (mass_msun, spin, radius_rg)
);
plain_fn!(
    rm_blackhole_kerr_spin_from_isco_efficiency,
    ricemath_blackhole::kerr::spin_from_isco_efficiency,
    (efficiency)
);
// accretion
plain_fn!(
    rm_blackhole_accretion_eddington_luminosity_erg_s,
    ricemath_blackhole::accretion::eddington_luminosity_erg_s,
    (mass_msun)
);
with_fn!(
    rm_blackhole_accretion_eddington_luminosity_erg_s_with,
    ricemath_blackhole::accretion::eddington_luminosity_erg_s_with,
    (mass_msun)
);
plain_fn!(
    rm_blackhole_accretion_eddington_accretion_rate_msun_yr,
    ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr,
    (mass_msun)
);
with_fn!(
    rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with,
    ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr_with,
    (mass_msun)
);
plain_fn!(
    rm_blackhole_accretion_thin_disc_flux,
    ricemath_blackhole::accretion::thin_disc_flux,
    (
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg
    )
);
with_fn!(
    rm_blackhole_accretion_thin_disc_flux_with,
    ricemath_blackhole::accretion::thin_disc_flux_with,
    (
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg
    )
);
plain_fn!(
    rm_blackhole_accretion_thin_disc_temperature,
    ricemath_blackhole::accretion::thin_disc_temperature,
    (
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg
    )
);
with_fn!(
    rm_blackhole_accretion_thin_disc_temperature_with,
    ricemath_blackhole::accretion::thin_disc_temperature_with,
    (
        mass_msun,
        accretion_rate_msun_yr,
        radius_rg,
        inner_radius_rg
    )
);
plain_fn!(
    rm_blackhole_accretion_disc_viscous_time_yr,
    ricemath_blackhole::accretion::disc_viscous_time_yr,
    (mass_msun, radius_rg, viscosity_alpha, aspect_ratio)
);
with_fn!(
    rm_blackhole_accretion_disc_viscous_time_yr_with,
    ricemath_blackhole::accretion::disc_viscous_time_yr_with,
    (mass_msun, radius_rg, viscosity_alpha, aspect_ratio)
);
plain_fn!(
    rm_blackhole_accretion_toomre_q_gas,
    ricemath_blackhole::accretion::toomre_q_gas,
    (sound_speed, epicyclic_frequency, surface_density)
);
with_fn!(
    rm_blackhole_accretion_toomre_q_gas_with,
    ricemath_blackhole::accretion::toomre_q_gas_with,
    (sound_speed, epicyclic_frequency, surface_density)
);
plain_fn!(
    rm_blackhole_accretion_bondi_radius,
    ricemath_blackhole::accretion::bondi_radius,
    (mass_msun, sound_speed)
);
with_fn!(
    rm_blackhole_accretion_bondi_radius_with,
    ricemath_blackhole::accretion::bondi_radius_with,
    (mass_msun, sound_speed)
);
plain_fn!(
    rm_blackhole_accretion_bondi_eigenvalue,
    ricemath_blackhole::accretion::bondi_eigenvalue,
    (adiabatic_index)
);
plain_fn!(
    rm_blackhole_accretion_bondi_accretion_rate_msun_yr,
    ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr,
    (mass_msun, density, sound_speed, adiabatic_index)
);
with_fn!(
    rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with,
    ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr_with,
    (mass_msun, density, sound_speed, adiabatic_index)
);
plain_fn!(
    rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr,
    ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr,
    (mass_msun, density, sound_speed, relative_speed)
);
with_fn!(
    rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with,
    ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr_with,
    (mass_msun, density, sound_speed, relative_speed)
);
// winds
plain_fn!(
    rm_blackhole_winds_momentum_driven_critical_mass_msun,
    ricemath_blackhole::winds::momentum_driven_critical_mass_msun,
    (velocity_dispersion_km_s, gas_fraction)
);
with_fn!(
    rm_blackhole_winds_momentum_driven_critical_mass_msun_with,
    ricemath_blackhole::winds::momentum_driven_critical_mass_msun_with,
    (velocity_dispersion_km_s, gas_fraction)
);
plain_fn!(
    rm_blackhole_winds_energy_driven_shell_speed_km_s,
    ricemath_blackhole::winds::energy_driven_shell_speed_km_s,
    (
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio
    )
);
with_fn!(
    rm_blackhole_winds_energy_driven_shell_speed_km_s_with,
    ricemath_blackhole::winds::energy_driven_shell_speed_km_s_with,
    (
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio
    )
);
plain_fn!(
    rm_blackhole_winds_energy_driven_outflow_speed_km_s,
    ricemath_blackhole::winds::energy_driven_outflow_speed_km_s,
    (
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio,
        adiabatic_index
    )
);
with_fn!(
    rm_blackhole_winds_energy_driven_outflow_speed_km_s_with,
    ricemath_blackhole::winds::energy_driven_outflow_speed_km_s_with,
    (
        velocity_dispersion_km_s,
        eddington_ratio,
        gas_fraction_ratio,
        adiabatic_index
    )
);
// subgrid
plain_fn!(
    rm_blackhole_subgrid_capped_bondi_rate_msun_yr,
    ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr,
    (
        mass_msun,
        density,
        sound_speed,
        relative_speed,
        boost_factor
    )
);
with_fn!(
    rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with,
    ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr_with,
    (
        mass_msun,
        density,
        sound_speed,
        relative_speed,
        boost_factor
    )
);
plain_fn!(
    rm_blackhole_subgrid_rotation_limited_accretion_factor,
    ricemath_blackhole::subgrid::rotation_limited_accretion_factor,
    (sound_speed, rotation_speed, viscosity_parameter)
);
plain_fn!(
    rm_blackhole_subgrid_density_boost_factor,
    ricemath_blackhole::subgrid::density_boost_factor,
    (hydrogen_density_cm3)
);
with_fn!(
    rm_blackhole_subgrid_density_boost_factor_with,
    ricemath_blackhole::subgrid::density_boost_factor_with,
    (hydrogen_density_cm3)
);
plain_fn!(
    rm_blackhole_subgrid_thermal_feedback_power_erg_s,
    ricemath_blackhole::subgrid::thermal_feedback_power_erg_s,
    (accretion_rate_msun_yr)
);
with_fn!(
    rm_blackhole_subgrid_thermal_feedback_power_erg_s_with,
    ricemath_blackhole::subgrid::thermal_feedback_power_erg_s_with,
    (accretion_rate_msun_yr)
);
plain_fn!(
    rm_blackhole_subgrid_black_hole_growth_rate_msun_yr,
    ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr,
    (accretion_rate_msun_yr)
);
with_fn!(
    rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with,
    ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr_with,
    (accretion_rate_msun_yr)
);

// ---- the functions of the modules tde, binary, gw, remnant and orbit ----
//
// The same two forms as above. The calls of the quasinormal modes take the calibration set by its key
// (a text: pointer and length); a wrong key gives `RM_BLACKHOLE_CONFIG_UNKNOWN_SET`.

// tde
plain_fn!(
    rm_blackhole_tde_tidal_radius,
    ricemath_blackhole::tde::tidal_radius,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_tidal_radius_with,
    ricemath_blackhole::tde::tidal_radius_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_tidal_radius_rg,
    ricemath_blackhole::tde::tidal_radius_rg,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_tidal_radius_rg_with,
    ricemath_blackhole::tde::tidal_radius_rg_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_penetration_factor,
    ricemath_blackhole::tde::penetration_factor,
    (
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
        pericentre_radius
    )
);
with_fn!(
    rm_blackhole_tde_penetration_factor_with,
    ricemath_blackhole::tde::penetration_factor_with,
    (
        mass_msun,
        star_mass_msun,
        star_radius_rsun,
        pericentre_radius
    )
);
plain_fn!(
    rm_blackhole_tde_hills_mass_msun,
    ricemath_blackhole::tde::hills_mass_msun,
    (star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_hills_mass_msun_with,
    ricemath_blackhole::tde::hills_mass_msun_with,
    (star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_debris_energy_spread,
    ricemath_blackhole::tde::debris_energy_spread,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_debris_energy_spread_with,
    ricemath_blackhole::tde::debris_energy_spread_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_fallback_time_yr,
    ricemath_blackhole::tde::fallback_time_yr,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_fallback_time_yr_with,
    ricemath_blackhole::tde::fallback_time_yr_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_peak_fallback_rate_msun_yr,
    ricemath_blackhole::tde::peak_fallback_rate_msun_yr,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_peak_fallback_rate_msun_yr_with,
    ricemath_blackhole::tde::peak_fallback_rate_msun_yr_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_fallback_rate_msun_yr,
    ricemath_blackhole::tde::fallback_rate_msun_yr,
    (time_yr, mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_fallback_rate_msun_yr_with,
    ricemath_blackhole::tde::fallback_rate_msun_yr_with,
    (time_yr, mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_peak_fallback_eddington_ratio,
    ricemath_blackhole::tde::peak_fallback_eddington_ratio,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_peak_fallback_eddington_ratio_with,
    ricemath_blackhole::tde::peak_fallback_eddington_ratio_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
plain_fn!(
    rm_blackhole_tde_super_eddington_end_time_yr,
    ricemath_blackhole::tde::super_eddington_end_time_yr,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
with_fn!(
    rm_blackhole_tde_super_eddington_end_time_yr_with,
    ricemath_blackhole::tde::super_eddington_end_time_yr_with,
    (mass_msun, star_mass_msun, star_radius_rsun)
);
// binary
plain_fn!(
    rm_blackhole_binary_chirp_mass_msun,
    ricemath_blackhole::binary::chirp_mass_msun,
    (mass1_msun, mass2_msun)
);
plain_fn!(
    rm_blackhole_binary_eccentricity_enhancement,
    ricemath_blackhole::binary::eccentricity_enhancement,
    (eccentricity)
);
plain_fn!(
    rm_blackhole_binary_merger_time_yr,
    ricemath_blackhole::binary::merger_time_yr,
    (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)
);
with_fn!(
    rm_blackhole_binary_merger_time_yr_with,
    ricemath_blackhole::binary::merger_time_yr_with,
    (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)
);
plain_fn!(
    rm_blackhole_binary_stellar_hardening_time_yr,
    ricemath_blackhole::binary::stellar_hardening_time_yr,
    (
        semi_major_axis_pc,
        stellar_density_msun_pc3,
        velocity_dispersion_km_s,
        hardening_rate
    )
);
with_fn!(
    rm_blackhole_binary_stellar_hardening_time_yr_with,
    ricemath_blackhole::binary::stellar_hardening_time_yr_with,
    (
        semi_major_axis_pc,
        stellar_density_msun_pc3,
        velocity_dispersion_km_s,
        hardening_rate
    )
);
// gw
plain_fn!(
    rm_blackhole_gw_gw_frequency_hz,
    ricemath_blackhole::gw::gw_frequency_hz,
    (orbital_period_yr, redshift)
);
with_fn!(
    rm_blackhole_gw_gw_frequency_hz_with,
    ricemath_blackhole::gw::gw_frequency_hz_with,
    (orbital_period_yr, redshift)
);
plain_fn!(
    rm_blackhole_gw_strain_amplitude_face_on,
    ricemath_blackhole::gw::strain_amplitude_face_on,
    (chirp_mass_msun, gw_frequency_hz, distance_mpc)
);
with_fn!(
    rm_blackhole_gw_strain_amplitude_face_on_with,
    ricemath_blackhole::gw::strain_amplitude_face_on_with,
    (chirp_mass_msun, gw_frequency_hz, distance_mpc)
);
plain_fn!(
    rm_blackhole_gw_background_characteristic_strain,
    ricemath_blackhole::gw::background_characteristic_strain,
    (
        frequency_hz,
        amplitude,
        reference_frequency_hz,
        spectral_exponent
    )
);
plain_fn!(
    rm_blackhole_gw_hellings_downs,
    ricemath_blackhole::gw::hellings_downs,
    (separation_rad)
);
// remnant
plain_fn!(
    rm_blackhole_remnant_final_spin_aligned,
    ricemath_blackhole::remnant::final_spin_aligned,
    (mass_ratio, spin1_parallel, spin2_parallel)
);
with_fn!(
    rm_blackhole_remnant_final_spin_aligned_with,
    ricemath_blackhole::remnant::final_spin_aligned_with,
    (mass_ratio, spin1_parallel, spin2_parallel)
);
plain_fn!(
    rm_blackhole_remnant_final_spin,
    ricemath_blackhole::remnant::final_spin,
    (
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad
    )
);
with_fn!(
    rm_blackhole_remnant_final_spin_with,
    ricemath_blackhole::remnant::final_spin_with,
    (
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad
    )
);
plain_fn!(
    rm_blackhole_remnant_final_mass_fraction,
    ricemath_blackhole::remnant::final_mass_fraction,
    (mass_ratio, spin1_parallel, spin2_parallel)
);
with_fn!(
    rm_blackhole_remnant_final_mass_fraction_with,
    ricemath_blackhole::remnant::final_mass_fraction_with,
    (mass_ratio, spin1_parallel, spin2_parallel)
);
plain_fn!(
    rm_blackhole_remnant_recoil_speed_km_s,
    ricemath_blackhole::remnant::recoil_speed_km_s,
    (
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
        phase_rad
    )
);
with_fn!(
    rm_blackhole_remnant_recoil_speed_km_s_with,
    ricemath_blackhole::remnant::recoil_speed_km_s_with,
    (
        mass_ratio,
        spin1,
        spin2,
        tilt1_rad,
        tilt2_rad,
        delta_phi_rad,
        phase_rad
    )
);
// orbit
plain_fn!(
    rm_blackhole_orbit_orbital_period_yr,
    ricemath_blackhole::orbit::orbital_period_yr,
    (mass_msun, semi_major_axis_au)
);
with_fn!(
    rm_blackhole_orbit_orbital_period_yr_with,
    ricemath_blackhole::orbit::orbital_period_yr_with,
    (mass_msun, semi_major_axis_au)
);
plain_fn!(
    rm_blackhole_orbit_eccentric_anomaly_rad,
    ricemath_blackhole::orbit::eccentric_anomaly_rad,
    (mean_anomaly_rad, eccentricity)
);
plain_fn!(
    rm_blackhole_orbit_true_anomaly_rad,
    ricemath_blackhole::orbit::true_anomaly_rad,
    (eccentric_anomaly_rad, eccentricity)
);
plain_fn!(
    rm_blackhole_orbit_sky_offset_north_arcsec,
    ricemath_blackhole::orbit::sky_offset_north_arcsec,
    (
        semi_major_axis_arcsec,
        eccentricity,
        inclination_rad,
        node_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
plain_fn!(
    rm_blackhole_orbit_sky_offset_east_arcsec,
    ricemath_blackhole::orbit::sky_offset_east_arcsec,
    (
        semi_major_axis_arcsec,
        eccentricity,
        inclination_rad,
        node_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
plain_fn!(
    rm_blackhole_orbit_radial_velocity_km_s,
    ricemath_blackhole::orbit::radial_velocity_km_s,
    (
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
with_fn!(
    rm_blackhole_orbit_radial_velocity_km_s_with,
    ricemath_blackhole::orbit::radial_velocity_km_s_with,
    (
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
plain_fn!(
    rm_blackhole_orbit_schwarzschild_precession_rad,
    ricemath_blackhole::orbit::schwarzschild_precession_rad,
    (mass_msun, semi_major_axis_au, eccentricity)
);
with_fn!(
    rm_blackhole_orbit_schwarzschild_precession_rad_with,
    ricemath_blackhole::orbit::schwarzschild_precession_rad_with,
    (mass_msun, semi_major_axis_au, eccentricity)
);
plain_fn!(
    rm_blackhole_orbit_relativistic_redshift,
    ricemath_blackhole::orbit::relativistic_redshift,
    (
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        eccentric_anomaly_rad
    )
);
with_fn!(
    rm_blackhole_orbit_relativistic_redshift_with,
    ricemath_blackhole::orbit::relativistic_redshift_with,
    (
        mass_msun,
        semi_major_axis_au,
        eccentricity,
        eccentric_anomaly_rad
    )
);
plain_fn!(
    rm_blackhole_orbit_roemer_delay_s,
    ricemath_blackhole::orbit::roemer_delay_s,
    (
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
with_fn!(
    rm_blackhole_orbit_roemer_delay_s_with,
    ricemath_blackhole::orbit::roemer_delay_s_with,
    (
        semi_major_axis_au,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
plain_fn!(
    rm_blackhole_orbit_shapiro_delay_s,
    ricemath_blackhole::orbit::shapiro_delay_s,
    (
        mass_msun,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);
with_fn!(
    rm_blackhole_orbit_shapiro_delay_s_with,
    ricemath_blackhole::orbit::shapiro_delay_s_with,
    (
        mass_msun,
        eccentricity,
        inclination_rad,
        pericentre_rad,
        eccentric_anomaly_rad
    )
);

/// The quasinormal mode of a calibration set by its key (for example `berti06_l2_m2_n0`).
///
/// # Safety
/// A non-null `key` must point to `key_len` readable bytes.
unsafe fn mode_by_key(
    key: *const u8,
    key_len: usize,
    detail: *mut RmBlackholeDetail,
) -> Result<ricemath_blackhole::QuasinormalMode, i32> {
    // SAFETY: the caller promises `key_len` readable bytes at a non-null `key`.
    let k = unsafe { text(key, key_len, "mode_key", detail) }?;
    ricemath_blackhole::QuasinormalMode::by_key(k).ok_or_else(|| {
        fail(
            detail,
            RM_BLACKHOLE_CONFIG_UNKNOWN_SET,
            "mode_key",
            "no calibration set has this key",
            (0, 0, 0),
        )
    })
}

/// The call of `remnant::qnm_frequency_hz` with the default settings. The mode is a calibration set by its
/// key (a text, for example `berti06_l2_m2_n0`); a wrong key gives the status of an unknown set. The result
/// goes to `out`; after an error `out` is unchanged. The units are in the argument names.
///
/// # Safety
/// `mode_key` has `mode_key_len` readable bytes; `out` and `detail` must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_frequency_hz(
    mode_key: *const u8,
    mode_key_len: usize,
    mass_final_msun: f64,
    spin_final: f64,
    out: *mut f64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        if out.is_null() {
            return null(detail, "out");
        }
        // SAFETY: the caller promises valid pointers (see the function comment).
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        match ricemath_blackhole::remnant::qnm_frequency_hz(&mode, mass_final_msun, spin_final) {
            Ok(v) => put(out, v, detail, "out"),
            Err(e) => status_of_error(e, detail),
        }
    })
}

/// The call of `remnant::qnm_frequency_hz_with` with the settings block of the caller. The mode is a
/// calibration set by its key; a wrong key gives the status of an unknown set. The result goes to `out`;
/// after an error `out` is unchanged. The units are in the argument names.
///
/// # Safety
/// `settings` must hold settings; `mode_key` has `mode_key_len` readable bytes; `out` and `detail`
/// must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_frequency_hz_with(
    settings: *const RmBlackholeSettings,
    mode_key: *const u8,
    mode_key_len: usize,
    mass_final_msun: f64,
    spin_final: f64,
    out: *mut f64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        // SAFETY: the caller promises valid pointers (see the function comment).
        let s = tri!(unsafe { settings_ref(settings, detail) });
        if out.is_null() {
            return null(detail, "out");
        }
        // SAFETY: as above.
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        match ricemath_blackhole::remnant::qnm_frequency_hz_with(
            s,
            &mode,
            mass_final_msun,
            spin_final,
        ) {
            Ok(v) => put(out, v, detail, "out"),
            Err(e) => status_of_error(e, detail),
        }
    })
}

/// The call of `remnant::qnm_quality_factor`. The mode is a calibration set by its key; a wrong key gives
/// the status of an unknown set. The result goes to `out`; after an error `out` is unchanged.
///
/// # Safety
/// `mode_key` has `mode_key_len` readable bytes; `out` and `detail` must be null or writable.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn rm_blackhole_remnant_qnm_quality_factor(
    mode_key: *const u8,
    mode_key_len: usize,
    spin_final: f64,
    out: *mut f64,
    detail: *mut RmBlackholeDetail,
) -> i32 {
    guard(|| {
        if out.is_null() {
            return null(detail, "out");
        }
        // SAFETY: the caller promises valid pointers (see the function comment).
        let mode = tri!(unsafe { mode_by_key(mode_key, mode_key_len, detail) });
        match ricemath_blackhole::remnant::qnm_quality_factor(&mode, spin_final) {
            Ok(v) => put(out, v, detail, "out"),
            Err(e) => status_of_error(e, detail),
        }
    })
}

mod batch;
#[macro_use]
mod uncertain_table;
mod uncertain;
pub use batch::*;
pub use uncertain::*;

mod number_forms;
mod number_forms_generated;
pub use number_forms::RmRatio;
pub use number_forms_generated::*;
use number_forms::{ratio_input, ratio_output};
