//! The C calls with uncertainty (`_u` and `_propagate`) give the bits of the Rust calls: the table of
//! exports equals the public forms of the crate; the reference files are replayed through the exports;
//! each warning and each case that is not available is checked once; an exact input gives the value of
//! the plain call.
#![expect(
    clippy::borrow_as_ptr,
    reason = "C exports receive pointers to live local inputs and output values"
)]
#![expect(
    clippy::indexing_slicing,
    reason = "fixture columns and caller-owned buffers have lengths checked by the test"
)]
#![expect(
    clippy::multiple_unsafe_ops_per_block,
    reason = "each grouped C call uses the same live settings block and output buffers"
)]
#![expect(
    clippy::redundant_closure_for_method_calls,
    reason = "the closure names the fixture value being converted"
)]
#![expect(
    clippy::too_many_lines,
    reason = "the replay groups each exported form with its input and status assertions"
)]
#![expect(
    clippy::undocumented_unsafe_blocks,
    reason = "the grouped assertions use live caller-owned buffers described by the enclosing test"
)]
#![expect(
    clippy::unreadable_literal,
    reason = "the invalid-input cases retain the decimal spelling of their test inputs"
)]
#![expect(
    clippy::unwrap_used,
    reason = "invalid fixture data or an unsuccessful reference call must fail the replay"
)]
// The tests call the exports as a C caller does.
#![expect(
    unsafe_code,
    reason = "the tests must call unsafe C exports with caller-owned buffers"
)]

use core::ptr::{null, null_mut};
use ricemath_blackhole::{
    Error, Measured, Settings, Uncertain, UncertainError, WarningKind, accretion, binary, gw, kerr,
    orbit, remnant, subgrid, tde, winds,
};
use ricemath_blackhole_capi::*;
use std::collections::BTreeSet;

const SENTINEL: f64 = -12345.678;

/// The forms with a mode key are written by hand: Rust name, C name.
const BY_HAND: [(&str, &str); 4] = [
    (
        "remnant::qnm_frequency_hz_u",
        "rm_blackhole_remnant_qnm_frequency_hz_u",
    ),
    (
        "remnant::qnm_frequency_hz_propagate",
        "rm_blackhole_remnant_qnm_frequency_hz_propagate",
    ),
    (
        "remnant::qnm_quality_factor_u",
        "rm_blackhole_remnant_qnm_quality_factor_u",
    ),
    (
        "remnant::qnm_quality_factor_propagate",
        "rm_blackhole_remnant_qnm_quality_factor_propagate",
    ),
];

// ---- the table: one entry for each row ----

type RustPlain = fn(&Settings, &[f64]) -> Result<f64, Error>;
type RustU = fn(&Settings, &[Measured<f64>]) -> Result<Uncertain<f64>, UncertainError>;
type RustP = fn(
    &Settings,
    &[f64],
    &[f64],
    Option<&[f64]>,
) -> Result<(Uncertain<f64>, Vec<f64>), UncertainError>;
type CU = fn(
    *const RmBlackholeSettings,
    &[RmBlackholeMeasured],
    *mut RmBlackholeUncertain,
    *mut RmBlackholeDetail,
) -> i32;
type CP = fn(
    *const RmBlackholeSettings,
    &[f64],
    &[f64],
    *const f64,
    *mut f64,
    *mut RmBlackholeUncertain,
    *mut RmBlackholeDetail,
) -> i32;

struct Form {
    name: &'static str,
    n: usize,
    rust_plain: RustPlain,
    rust_u: RustU,
    rust_p: RustP,
    c_u: CU,
    c_p: CP,
}

macro_rules! call_plain {
    ($settings:ident, $m:ident, $base:ident, $x:ident, ($($a:ident),+)) => {{
        let _ = $settings;
        let mut it = $x.iter().copied();
        $m::$base($({ let $a = it.next().unwrap(); $a }),+)
    }};
}

macro_rules! call_u {
    (settings, $s:ident, $m:ident, $u:ident, $x:ident, ($($a:ident),+)) => {{
        let mut it = $x.iter().copied();
        $m::$u($s, $({ let $a = it.next().unwrap(); $a }),+)
    }};
    (nosettings, $s:ident, $m:ident, $u:ident, $x:ident, ($($a:ident),+)) => {{
        let _ = $s;
        let mut it = $x.iter().copied();
        $m::$u($({ let $a = it.next().unwrap(); $a }),+)
    }};
}

macro_rules! call_p {
    (settings, $s:ident, $m:ident, $p:ident, $n:literal, $v:ident, $sd:ident, $c:ident) => {{
        let (v, sd, c) = arrays::<$n>($v, $sd, $c);
        $m::$p($s, &v, &sd, c.as_ref()).map(|p| (p.output, p.gradient.to_vec()))
    }};
    (nosettings, $s:ident, $m:ident, $p:ident, $n:literal, $v:ident, $sd:ident, $c:ident) => {{
        let _ = $s;
        let (v, sd, c) = arrays::<$n>($v, $sd, $c);
        $m::$p(&v, &sd, c.as_ref()).map(|p| (p.output, p.gradient.to_vec()))
    }};
}

macro_rules! call_cu {
    (settings, $cu:ident, $sp:ident, $x:ident, $o:ident, $d:ident, ($($a:ident),+)) => {{
        let mut it = $x.iter().copied();
        // SAFETY: the pointers are valid locals of the test.
        unsafe { $cu($sp, $({ let $a = it.next().unwrap(); $a },)+ $o, $d) }
    }};
    (nosettings, $cu:ident, $sp:ident, $x:ident, $o:ident, $d:ident, ($($a:ident),+)) => {{
        let _ = $sp;
        let mut it = $x.iter().copied();
        // SAFETY: the pointers are valid locals of the test.
        unsafe { $cu($({ let $a = it.next().unwrap(); $a },)+ $o, $d) }
    }};
}

macro_rules! call_cp {
    (settings, $cp:ident, $sp:ident, $v:ident, $sd:ident, $c:ident, $g:ident, $o:ident, $d:ident) => {
        // SAFETY: the pointers are valid locals of the test.
        unsafe { $cp($sp, $v.as_ptr(), $sd.as_ptr(), $c, $g, $o, $d) }
    };
    (nosettings, $cp:ident, $sp:ident, $v:ident, $sd:ident, $c:ident, $g:ident, $o:ident, $d:ident) => {{
        let _ = $sp;
        // SAFETY: the pointers are valid locals of the test.
        unsafe { $cp($v.as_ptr(), $sd.as_ptr(), $c, $g, $o, $d) }
    }};
}

/// The arrays of a `_propagate` call from slices (the matrix is row by row).
type Arrays<const N: usize> = ([f64; N], [f64; N], Option<[[f64; N]; N]>);

fn arrays<const N: usize>(v: &[f64], sd: &[f64], c: Option<&[f64]>) -> Arrays<N> {
    let m = c.map(|c| {
        let mut r = [[0.0; N]; N];
        for (i, row) in r.iter_mut().enumerate() {
            for (j, e) in row.iter_mut().enumerate() {
                *e = c[i * N + j];
            }
        }
        r
    });
    (v.try_into().unwrap(), sd.try_into().unwrap(), m)
}

macro_rules! entries {
    ($(($m:ident, $base:ident, $u:ident, $p:ident, $cu:ident, $cp:ident, $s:ident, $n:literal, ($($a:ident),+)),)+) => {
        fn forms() -> Vec<Form> {
            vec![$(Form {
                name: stringify!($base),
                n: $n,
                rust_plain: |s, x| call_plain!(s, $m, $base, x, ($($a),+)),
                rust_u: |s, x| call_u!($s, s, $m, $u, x, ($($a),+)),
                rust_p: |s, v, sd, c| call_p!($s, s, $m, $p, $n, v, sd, c),
                c_u: |sp, x, o, d| call_cu!($s, $cu, sp, x, o, d, ($($a),+)),
                c_p: |sp, v, sd, c, g, o, d| call_cp!($s, $cp, sp, v, sd, c, g, o, d),
            },)+]
        }
    };
}

uncertain_forms!(entries);

// ---- helpers ----

/// A settings block of the caller, with the default settings.
struct Block(Vec<u128>);

impl Block {
    fn new() -> Self {
        let mut size = 0usize;
        // SAFETY: the pointer is a valid local.
        assert_eq!(unsafe { rm_blackhole_settings_size(&mut size) }, 0);
        let mut b = Block(vec![0; size.div_ceil(16)]);
        // SAFETY: the block has the size and a sufficient alignment.
        assert_eq!(
            unsafe { rm_blackhole_settings_default(b.ptr(), null_mut()) },
            0
        );
        b
    }
    fn ptr(&mut self) -> *mut RmBlackholeSettings {
        self.0.as_mut_ptr().cast()
    }
}

/// What a call gives, as bits: the status, the result and the gradient.
#[derive(Debug, PartialEq)]
struct Outcome {
    status: i32,
    value: u64,
    std_dev: u64,
    warning: Option<(i32, String)>,
    gradient: Vec<u64>,
}

impl Outcome {
    fn error(status: i32) -> Self {
        Outcome {
            status,
            value: 0,
            std_dev: 0,
            warning: None,
            gradient: vec![],
        }
    }
}

fn warning_code(k: WarningKind) -> i32 {
    match k {
        WarningKind::NearLimit => RM_BLACKHOLE_WARNING_NEAR_LIMIT,
        _ => RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION,
    }
}

fn from_rust(r: Result<(Uncertain<f64>, Vec<f64>), UncertainError>) -> Outcome {
    match r {
        Err(e) => Outcome::error(status_of_uncertain_error(e, null_mut())),
        Ok((u, g)) => Outcome {
            status: 0,
            value: u.value.to_bits(),
            std_dev: u.std_dev.to_bits(),
            warning: u
                .warning
                .map(|w| (warning_code(w.kind), w.input.to_string())),
            gradient: g.iter().map(|v| v.to_bits()).collect(),
        },
    }
}

fn sentinel() -> RmBlackholeUncertain {
    RmBlackholeUncertain {
        value: SENTINEL,
        std_dev: SENTINEL,
        warning_kind: -1,
        warning_input: null(),
        warning_input_len: 0,
    }
}

fn empty_detail() -> RmBlackholeDetail {
    RmBlackholeDetail {
        kind: -1,
        argument: null(),
        argument_len: 0,
        reason: null(),
        reason_len: 0,
        line: 0,
        start: 0,
        end: 0,
    }
}

fn text(p: *const u8, len: usize) -> String {
    if p.is_null() {
        return String::new();
    }
    // SAFETY: the detail and the warning give static texts of this length.
    String::from_utf8(unsafe { core::slice::from_raw_parts(p, len) }.to_vec()).unwrap()
}

/// Runs a C call with sentinel outputs. After an error the outputs must be unchanged.
fn run_c(
    n_gradient: usize,
    call: impl FnOnce(*mut f64, *mut RmBlackholeUncertain, *mut RmBlackholeDetail) -> i32,
) -> (Outcome, RmBlackholeDetail) {
    let mut g = vec![SENTINEL; n_gradient.max(1)];
    let mut out = sentinel();
    let mut d = empty_detail();
    let status = call(g.as_mut_ptr(), &mut out, &mut d);
    if status != 0 {
        assert!(
            g.iter().all(|v| v.to_bits() == SENTINEL.to_bits()),
            "gradient changed after an error"
        );
        assert_eq!(out, sentinel(), "out changed after an error");
        assert_eq!(d.kind, status, "detail kind");
        return (Outcome::error(status), d);
    }
    let warning = (out.warning_kind != RM_BLACKHOLE_WARNING_NONE).then(|| {
        (
            out.warning_kind,
            text(out.warning_input, out.warning_input_len),
        )
    });
    let gradient = g[..n_gradient].iter().map(|v| v.to_bits()).collect();
    (
        Outcome {
            status,
            value: out.value.to_bits(),
            std_dev: out.std_dev.to_bits(),
            warning,
            gradient,
        },
        d,
    )
}

fn measured(x: &[f64], sd: &[f64]) -> (Vec<Measured<f64>>, Vec<RmBlackholeMeasured>) {
    // A bad standard deviation is checked in its own test: here the values are valid.
    let r = x
        .iter()
        .zip(sd)
        .map(|(&value, &std_dev)| Measured::new(value, std_dev).unwrap())
        .collect();
    let c = x
        .iter()
        .zip(sd)
        .map(|(&value, &std_dev)| RmBlackholeMeasured { value, std_dev })
        .collect();
    (r, c)
}

/// An equal correlation of 0.3 between each two inputs (row by row).
fn correlation(n: usize) -> Vec<f64> {
    let mut c = vec![0.0; n * n];
    for i in 0..n {
        for j in 0..n {
            c[i * n + j] = if i == j { 1.0 } else { 0.3 };
        }
    }
    c
}

/// The rows of a reference file: function name and the inputs (`default_n` columns without a header line).
fn rows_n(data: &str, default_n: usize) -> Vec<(String, Vec<f64>)> {
    let mut lines = data.lines();
    let first = data.lines().next().unwrap();
    let n_in = if first.starts_with("function\t") {
        lines.next();
        first.split('\t').filter(|h| h.starts_with("in")).count()
    } else {
        default_n
    };
    lines
        .map(|l| {
            let c: Vec<&str> = l.split('\t').collect();
            let x = c[1..=n_in]
                .iter()
                .filter(|t| !t.is_empty())
                .map(|t| t.parse::<f64>().unwrap())
                .collect();
            (c[0].to_string(), x)
        })
        .collect()
}

fn all_rows() -> Vec<(String, Vec<f64>)> {
    let mut v = rows_n(include_str!("../../tests/data/kerr.t
KIT NOTE, NOT FILE CONTENT: this output was shortened by the kit; the file on disk is whole; show a part with sed -n A,Bp FILE (kit removed 19518 bytes)
