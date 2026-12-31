//! The C calls with uncertainty (`_u` and `_propagate`) give the bits of the Rust calls: the table of
//! exports equals the public forms of the crate; the reference files are replayed through the exports;
//! each warning and each case that is not available is checked once; an exact input gives the value of
//! the plain call.
// The tests call the exports as a C caller does.
#![expect(
    unsafe_code,
    reason = "the tests must call unsafe C exports with caller-owned buffers"
)]

#[macro_use]
mod support;

use core::ptr::{null, null_mut};
use ricemath_blackhole::{
    Error, Measured, Settings, Uncertain, UncertainError, WarningKind, accretion, binary, gw, kerr,
    orbit, remnant, subgrid, tde, winds,
};
use ricemath_blackhole_capi::*;
use std::collections::BTreeSet;

const SENTINEL: f64 = -12_345.678;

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
        $m::$base($({ let $a = it.next().expect("fixture data and reference calls are valid"); $a }),+)
    }};
}

macro_rules! call_u {
    (settings, $s:ident, $m:ident, $u:ident, $x:ident, ($($a:ident),+)) => {{
        let mut it = $x.iter().copied();
        $m::$u($s, $({ let $a = it.next().expect("fixture data and reference calls are valid"); $a }),+)
    }};
    (nosettings, $s:ident, $m:ident, $u:ident, $x:ident, ($($a:ident),+)) => {{
        let _ = $s;
        let mut it = $x.iter().copied();
        $m::$u($({ let $a = it.next().expect("fixture data and reference calls are valid"); $a }),+)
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
        { c_call!($cu($sp, $({ let $a = it.next().expect("fixture data and reference calls are valid"); $a },)+ $o, $d)) }
    }};
    (nosettings, $cu:ident, $sp:ident, $x:ident, $o:ident, $d:ident, ($($a:ident),+)) => {{
        let _ = $sp;
        let mut it = $x.iter().copied();
        // SAFETY: the pointers are valid locals of the test.
        { c_call!($cu($({ let $a = it.next().expect("fixture data and reference calls are valid"); $a },)+ $o, $d)) }
    }};
}

macro_rules! call_cp {
    (settings, $cp:ident, $sp:ident, $v:ident, $sd:ident, $c:ident, $g:ident, $o:ident, $d:ident) => {
        // SAFETY: the pointers are valid locals of the test.
        { c_call!($cp($sp, $v.as_ptr(), $sd.as_ptr(), $c, $g, $o, $d)) }
    };
    (nosettings, $cp:ident, $sp:ident, $v:ident, $sd:ident, $c:ident, $g:ident, $o:ident, $d:ident) => {{
        let _ = $sp;
        // SAFETY: the pointers are valid locals of the test.
        { c_call!($cp($v.as_ptr(), $sd.as_ptr(), $c, $g, $o, $d)) }
    }};
}

/// The arrays of a `_propagate` call from slices (the matrix is row by row).
type Arrays<const N: usize> = ([f64; N], [f64; N], Option<[[f64; N]; N]>);

fn arrays<const N: usize>(v: &[f64], sd: &[f64], c: Option<&[f64]>) -> Arrays<N> {
    let m = c.map(|c| {
        let mut r = [[0.0; N]; N];
        for (i, row) in r.iter_mut().enumerate() {
            for (j, e) in row.iter_mut().enumerate() {
                *e = *c
                    .get(i * N + j)
                    .expect("the correlation matrix has N squared entries");
            }
        }
        r
    });
    (
        v.try_into()
            .expect("fixture data and reference calls are valid"),
        sd.try_into()
            .expect("fixture data and reference calls are valid"),
        m,
    )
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
        assert_eq!({ c_call!(rm_blackhole_settings_size(&raw mut size)) }, 0);
        let mut b = Block(vec![0; size.div_ceil(16)]);
        // SAFETY: the block has the size and a sufficient alignment.
        assert_eq!(
            { c_call!(rm_blackhole_settings_default(b.ptr(), null_mut())) },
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
    String::from_utf8({ c_call!(core::slice::from_raw_parts(p, len)) }.to_vec())
        .expect("fixture data and reference calls are valid")
}

/// Runs a C call with sentinel outputs. After an error the outputs must be unchanged.
fn run_c(
    n_gradient: usize,
    call: impl FnOnce(*mut f64, *mut RmBlackholeUncertain, *mut RmBlackholeDetail) -> i32,
) -> (Outcome, RmBlackholeDetail) {
    let mut g = vec![SENTINEL; n_gradient.max(1)];
    let mut out = sentinel();
    let mut d = empty_detail();
    let status = call(g.as_mut_ptr(), &raw mut out, &raw mut d);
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
        .map(|(&value, &std_dev)| {
            Measured::new(value, std_dev).expect("fixture data and reference calls are valid")
        })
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
    let first = data
        .lines()
        .next()
        .expect("fixture data and reference calls are valid");
    let n_in = if first.starts_with("function\t") {
        lines.next();
        first.split('\t').filter(|h| h.starts_with("in")).count()
    } else {
        default_n
    };
    lines
        .map(|l| {
            let mut c = l.split('\t');
            let name = c.next().expect("a fixture row has a name");
            let x = c
                .take(n_in)
                .filter(|t| !t.is_empty())
                .map(|t| {
                    t.parse::<f64>()
                        .expect("fixture data and reference calls are valid")
                })
                .collect();
            (name.to_string(), x)
        })
        .collect()
}

fn all_rows() -> Vec<(String, Vec<f64>)> {
    let mut v = rows_n(include_str!("../../tests/data/kerr.tsv"), 5);
    v.extend(rows_n(include_str!("../../tests/data/accretion.tsv"), 5));
    v.extend(rows_n(include_str!("../../tests/data/winds.tsv"), 5));
    v.extend(rows_n(include_str!("../../tests/data/tde.tsv"), 4));
    v.extend(rows_n(include_str!("../../tests/data/binary.tsv"), 4));
    v.extend(rows_n(include_str!("../../tests/data/remnant.tsv"), 7));
    v.extend(rows_n(include_str!("../../tests/data/orbit.tsv"), 6));
    v
}

// ---- tests ----

#[test]
fn the_table_equals_the_public_forms_of_the_crate() {
    let sources = [
        ("kerr", include_str!("../../src/kerr.rs")),
        ("accretion", include_str!("../../src/accretion.rs")),
        ("winds", include_str!("../../src/winds.rs")),
        ("subgrid", include_str!("../../src/subgrid.rs")),
        ("tde", include_str!("../../src/tde.rs")),
        ("binary", include_str!("../../src/binary.rs")),
        ("gw", include_str!("../../src/gw.rs")),
        ("remnant", include_str!("../../src/remnant.rs")),
        ("orbit", include_str!("../../src/orbit.rs")),
    ];
    // The public forms: `pub fn name_u(`, `pub fn name_propagate(`, and the names after `u ` and
    // `propagate ` in the `forms!` calls.
    let mut crate_forms = BTreeSet::new();
    let mut budget = vec![];
    for (module, src) in sources {
        let code: String = src
            .lines()
            .filter(|l| !l.trim_start().starts_with("//"))
            .collect::<Vec<_>>()
            .join("\n");
        let words: Vec<&str> = code
            .split(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
            .filter(|w| !w.is_empty())
            .collect();
        for w in words.windows(2) {
            let named = matches!(
                *w.get(0).expect("the fixture has each required input"),
                "fn" | "u" | "propagate"
            );
            if named
                && (*w
                    .get(1)
                    .expect("the fixture has each required input")
                    .ends_with("_u")
                    || *w
                        .get(1)
                        .expect("the fixture has each required input")
                        .ends_with("_propagate"))
                && *w.get(1).expect("the fixture has each required input") != "_u"
            {
                crate_forms.insert(format!(
                    "{module}::{}",
                    *w.get(1).expect("the fixture has each required input")
                ));
            }
            if *w.get(0).expect("the fixture has each required input") == "fn"
                && *w
                    .get(1)
                    .expect("the fixture has each required input")
                    .ends_with("_budget")
            {
                budget.push(format!(
                    "{module}::{}",
                    *w.get(1).expect("the fixture has each required input")
                ));
            }
        }
    }
    let header = include_str!("../include/ricemath_blackhole.h");
    let mut exported = BTreeSet::new();
    for f in UNCERTAIN_FORMS {
        assert_eq!(f.c_u, format!("rm_blackhole_{}_{}", f.module, f.u));
        assert_eq!(
            f.c_propagate,
            format!("rm_blackhole_{}_{}", f.module, f.propagate)
        );
        for (rust, c) in [(f.u, f.c_u), (f.propagate, f.c_propagate)] {
            exported.insert(format!("{}::{rust}", f.module));
            assert!(
                header.contains(&format!("int32_t {c}(")),
                "{c} is not in the header"
            );
        }
    }
    for (rust, c) in BY_HAND {
        exported.insert(rust.to_string());
        assert!(
            header.contains(&format!("int32_t {c}(")),
            "{c} is not in the header"
        );
    }
    let missing: Vec<_> = crate_forms.difference(&exported).collect();
    let extra: Vec<_> = exported.difference(&crate_forms).collect();
    assert!(
        missing.is_empty(),
        "forms of the crate with no export: {missing:?}"
    );
    assert!(
        extra.is_empty(),
        "exports with no form in the crate: {extra:?}"
    );
    // The header has no other export of these two kinds.
    let in_header = header
        .lines()
        .filter(|l| l.starts_with("int32_t rm_blackhole_"))
        .filter(|l| {
            let name = l
                .strip_prefix("int32_t ")
                .expect("the header line has its prefix")
                .split('(')
                .next()
                .expect("fixture data and reference calls are valid");
            name.ends_with("_u") || name.ends_with("_propagate")
        })
        .count();
    assert_eq!(in_header, exported.len());
    assert!(exported.len() >= 120, "{} forms", exported.len());
    // The crate has no `_budget` function now; the day it has one, this test names it.
    assert!(
        budget.is_empty(),
        "budget functions with no export: {budget:?}"
    );
    assert_eq!(forms().len(), UNCERTAIN_FORMS.len());
}

#[test]
fn the_reference_rows_replay_with_the_bits_of_the_rust_calls() {
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    let s = Settings::DEFAULT;
    let forms = forms();
    let mut replayed = std::collections::BTreeMap::<&str, usize>::new();
    for (name, x) in all_rows() {
        let Some(f) = forms.iter().find(|f| f.name == name && f.n == x.len()) else {
            continue;
        };
        *replayed.entry(f.name).or_default() += 1;
        let zero = vec![0.0; f.n];
        // A standard deviation of 1 percent of each value (0 stays 0): from the row, not typed.
        let some: Vec<f64> = x.iter().map(|v| v.abs() / 100.0).collect();
        for sd in [&zero, &some] {
            let label = format!("{name} {x:?} {sd:?}");
            let (rm, cm) = measured(&x, sd);
            let rust = from_rust((f.rust_u)(&s, &rm).map(|u| (u, vec![])));
            let (c, _) = run_c(0, |_, o, d| (f.c_u)(sp, &cm, o, d));
            assert_eq!(c, rust, "_u {label}");
            for corr in [None, Some(correlation(f.n))] {
                let cp = corr.as_ref().map_or(null(), |c| c.as_ptr());
                let rust = from_rust((f.rust_p)(&s, &x, sd, corr.as_deref()));
                let (c, _) = run_c(f.n, |g, o, d| (f.c_p)(sp, &x, sd, cp, g, o, d));
                assert_eq!(c, rust, "_propagate {label} correlation {}", corr.is_some());
            }
        }
        // An exact input gives the value of the plain call (or the status of its error).
        let (_, cm) = measured(&x, &zero);
        let (c, _) = run_c(0, |_, o, d| (f.c_u)(sp, &cm, o, d));
        match (f.rust_plain)(&s, &x) {
            Ok(v) => {
                assert_eq!(c.status, 0, "exact {name} {x:?}");
                assert_eq!(c.value, v.to_bits(), "exact {name} {x:?}");
            }
            Err(e) => assert_eq!(
                c.status,
                status_of_error(e, null_mut()),
                "exact {name} {x:?}"
            ),
        }
    }
    // Each form that has a reference row was replayed.
    assert!(replayed.len() >= 20, "{} forms replayed", replayed.len());
    assert!(replayed.values().sum::<usize>() >= 150);
}

#[test]
fn each_form_has_the_value_of_the_plain_call_at_a_valid_input() {
    // The exact-input check with a point of each form: the first reference row of the form that the
    // plain call accepts.
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    let s = Settings::DEFAULT;
    let rows = all_rows();
    let mut checked = 0;
    for f in forms() {
        let ok = rows
            .iter()
            .find(|(n, x)| n == f.name && x.len() == f.n && (f.rust_plain)(&s, x).is_ok());
        let Some((_, x)) = ok else { continue };
        let (_, cm) = measured(x, &vec![0.0; f.n]);
        let (c, _) = run_c(0, |_, o, d| (f.c_u)(sp, &cm, o, d));
        assert_eq!(c.status, 0, "{}", f.name);
        assert_eq!(
            c.value,
            (f.rust_plain)(&s, x)
                .expect("fixture data and reference calls are valid")
                .to_bits(),
            "{}",
            f.name
        );
        checked += 1;
    }
    assert!(checked >= 20, "{checked} forms checked");
}

#[test]
fn a_warning_is_a_field_of_the_result() {
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    let m = |value: f64, std_dev: f64| RmBlackholeMeasured { value, std_dev };
    // near_limit: the spin is within 2 standard deviations of 1.
    let (c, _) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        { c_call!(rm_blackhole_kerr_isco_radius_rg_u(m(0.999, 0.01), o, d)) }
    });
    assert_eq!(c.status, 0);
    assert_eq!(
        c.warning,
        Some((RM_BLACKHOLE_WARNING_NEAR_LIMIT, "spin".to_string()))
    );
    let rust = kerr::isco_radius_rg_u(
        Measured::new(0.999, 0.01).expect("fixture data and reference calls are valid"),
    )
    .expect("fixture data and reference calls are valid");
    assert_eq!(c.value, rust.value.to_bits());
    assert_eq!(c.std_dev, rust.std_dev.to_bits());
    // outside_calibration: an eccentricity above the range of the fit.
    let (c, _) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_binary_merger_time_yr_u(
                sp,
                m(1e8, 0.0),
                m(1e8, 0.0),
                m(0.01, 0.0),
                m(0.999_995, 0.0),
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, 0);
    assert_eq!(
        c.warning,
        Some((
            RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION,
            "eccentricity".to_string()
        ))
    );
    let plain = binary::merger_time_yr(1e8, 1e8, 0.01, 0.999_995)
        .expect("fixture data and reference calls are valid");
    assert_eq!(c.value, plain.to_bits());
    // No warning inside the range.
    let (c, _) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        { c_call!(rm_blackhole_kerr_isco_radius_rg_u(m(0.5, 0.01), o, d)) }
    });
    assert_eq!((c.status, c.warning), (0, None));
}

#[test]
fn an_output_that_is_not_available_has_its_status_and_reason() {
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    // The derivative of the horizon radius at spin 1 is not finite; with a standard deviation above 0 the
    // output is not available.
    let rust = kerr::horizon_radius_rg_u(
        Measured::new(1.0, 0.01).expect("fixture data and reference calls are valid"),
    );
    let Err(UncertainError::Unavailable(u)) = rust else {
        panic!("expected Unavailable, got {rust:?}");
    };
    let (c, d) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_horizon_radius_rg_u(
                RmBlackholeMeasured {
                    value: 1.0,
                    std_dev: 0.01,
                },
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE);
    assert_eq!(text(d.reason, d.reason_len), u.reason);
    let (c, d) = run_c(1, |g, o, d| {
        let (v, sd) = ([1.0], [0.01]);
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_horizon_radius_rg_propagate(
                v.as_ptr(),
                sd.as_ptr(),
                null(),
                g,
                o,
                d
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE);
    assert_eq!(text(d.reason, d.reason_len), u.reason);
    // With an exact input the same call is available.
    let (c, _) = run_c(1, |g, o, d| {
        let (v, sd) = ([1.0], [0.0]);
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_horizon_radius_rg_propagate(
                v.as_ptr(),
                sd.as_ptr(),
                null(),
                g,
                o,
                d
            ))
        }
    });
    assert_eq!(c.status, 0);
    // The seam of the fallback rate is its own case in the same status.
    let _ = sp;
}

#[test]
fn bad_standard_deviations_correlations_and_pointers_have_statuses() {
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    // A negative standard deviation names the input.
    let (c, d) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_orbital_frequency_hz_u(
                sp,
                RmBlackholeMeasured {
                    value: 1e6,
                    std_dev: 0.0,
                },
                RmBlackholeMeasured {
                    value: 0.5,
                    std_dev: -1.0,
                },
                RmBlackholeMeasured {
                    value: 10.0,
                    std_dev: 0.0,
                },
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV);
    assert_eq!(text(d.argument, d.argument_len), "spin");
    // NaN is refused too.
    let (c, _) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_isco_radius_rg_u(
                RmBlackholeMeasured {
                    value: 0.5,
                    std_dev: f64::NAN,
                },
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV);
    // A correlation matrix with a diagonal other than 1.
    let bad = [2.0, 0.0, 0.0, 1.0];
    let (c, d) = run_c(2, |g, o, d| {
        let (v, sd) = ([0.5, 10.0], [0.01, 0.1]);
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_orbit_specific_energy_propagate(
                v.as_ptr(),
                sd.as_ptr(),
                bad.as_ptr(),
                g,
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION);
    assert!(d.reason_len > 0);
    // A plain error keeps its status (a spin above 1).
    let (c, d) = run_c(0, |_, o, d| {
        // SAFETY: valid locals.
        {
            c_call!(rm_blackhole_kerr_isco_radius_rg_u(
                RmBlackholeMeasured {
                    value: 2.0,
                    std_dev: 0.0,
                },
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_ERROR_OUT_OF_RANGE);
    assert_eq!(text(d.argument, d.argument_len), "spin");
    // Null pointers: out, gradient, values and the settings block.
    let (v, sd) = ([0.5], [0.0]);
    let mut out = sentinel();
    let mut g = [SENTINEL];
    // SAFETY (all calls below): the pointers are valid or null on purpose.
    {
        assert_eq!(
            c_call!(rm_blackhole_kerr_isco_radius_rg_propagate(
                v.as_ptr(),
                sd.as_ptr(),
                null(),
                null_mut(),
                &raw mut out,
                null_mut()
            )),
            RM_BLACKHOLE_NULL_POINTER
        );
        assert_eq!(
            c_call!(rm_blackhole_kerr_isco_radius_rg_propagate(
                null(),
                sd.as_ptr(),
                null(),
                g.as_mut_ptr(),
                &raw mut out,
                null_mut()
            )),
            RM_BLACKHOLE_NULL_POINTER
        );
        assert_eq!(
            c_call!(rm_blackhole_kerr_isco_radius_rg_propagate(
                v.as_ptr(),
                sd.as_ptr(),
                null(),
                g.as_mut_ptr(),
                null_mut(),
                null_mut()
            )),
            RM_BLACKHOLE_NULL_POINTER
        );
        assert_eq!(
            c_call!(rm_blackhole_kerr_isco_radius_rg_u(
                RmBlackholeMeasured {
                    value: 0.5,
                    std_dev: 0.0
                },
                null_mut(),
                null_mut()
            )),
            RM_BLACKHOLE_NULL_POINTER
        );
        assert_eq!(
            c_call!(rm_blackhole_kerr_gravitational_radius_u(
                null(),
                RmBlackholeMeasured {
                    value: 1.0,
                    std_dev: 0.0
                },
                &raw mut out,
                null_mut()
            )),
            RM_BLACKHOLE_NULL_POINTER
        );
    }
    assert_eq!(out, sentinel());
    assert_eq!(
        *g.get(0)
            .expect("the fixture has each required input")
            .to_bits(),
        SENTINEL.to_bits()
    );
}

#[test]
fn the_mode_forms_replay_with_the_bits_of_the_rust_calls() {
    let mut block = Block::new();
    let sp = block.ptr().cast_const();
    let s = Settings::DEFAULT;
    let mut count = 0;
    for (f, x) in rows_n(include_str!("../../tests/data/remnant.tsv"), 7) {
        let Some((name, key)) = f.split_once(':') else {
            continue;
        };
        if !name.starts_with("qnm_") {
            continue;
        }
        let mode = ricemath_blackhole::QuasinormalMode::by_key(key).expect("a shipped key");
        let k = key.as_bytes();
        let some: Vec<f64> = x.iter().map(|v| v.abs() / 100.0).collect();
        for sd in [vec![0.0; x.len()], some] {
            let (rm, cm) = measured(&x, &sd);
            let (rust, c) = if name == "qnm_frequency_hz" {
                let rust = remnant::qnm_frequency_hz_u(
                    &s,
                    &mode,
                    *rm.get(0).expect("the fixture has each required input"),
                    *rm.get(1).expect("the fixture has each required input"),
                );
                let p = remnant::qnm_frequency_hz_propagate(
                    &s,
                    &mode,
                    &[
                        *x.get(0).expect("the fixture has each required input"),
                        *x.get(1).expect("the fixture has each required input"),
                    ],
                    &[
                        *sd.get(0).expect("the fixture has each required input"),
                        *sd.get(1).expect("the fixture has each required input"),
                    ],
                    None,
                )
                .map(|p| (p.output, p.gradient.to_vec()));
                // SAFETY: valid key and locals.
                let cu = run_c(0, |_, o, d| {
                    c_call!(rm_blackhole_remnant_qnm_frequency_hz_u(
                        sp,
                        k.as_ptr(),
                        k.len(),
                        *cm.get(0).expect("the fixture has each required input"),
                        *cm.get(1).expect("the fixture has each required input"),
                        o,
                        d,
                    ))
                });
                // SAFETY: valid key and locals.
                let cp = run_c(2, |g, o, d| {
                    c_call!(rm_blackhole_remnant_qnm_frequency_hz_propagate(
                        sp,
                        k.as_ptr(),
                        k.len(),
                        x.as_ptr(),
                        sd.as_ptr(),
                        null(),
                        g,
                        o,
                        d,
                    ))
                });
                ((rust, p), (cu.0, cp.0))
            } else {
                let rust = remnant::qnm_quality_factor_u(
                    &mode,
                    *rm.get(0).expect("the fixture has each required input"),
                );
                let p = remnant::qnm_quality_factor_propagate(
                    &mode,
                    &[*x.get(0).expect("the fixture has each required input")],
                    &[*sd.get(0).expect("the fixture has each required input")],
                    None,
                )
                .map(|p| (p.output, p.gradient.to_vec()));
                // SAFETY: valid key and locals.
                let cu = run_c(0, |_, o, d| {
                    c_call!(rm_blackhole_remnant_qnm_quality_factor_u(
                        k.as_ptr(),
                        k.len(),
                        *cm.get(0).expect("the fixture has each required input"),
                        o,
                        d
                    ))
                });
                // SAFETY: valid key and locals.
                let cp = run_c(1, |g, o, d| {
                    c_call!(rm_blackhole_remnant_qnm_quality_factor_propagate(
                        k.as_ptr(),
                        k.len(),
                        x.as_ptr(),
                        sd.as_ptr(),
                        null(),
                        g,
                        o,
                        d,
                    ))
                });
                ((rust, p), (cu.0, cp.0))
            };
            assert_eq!(c.0, from_rust(rust.0.map(|u| (u, vec![]))), "{f} _u");
            assert_eq!(c.1, from_rust(rust.1), "{f} _propagate");
            count += 1;
        }
    }
    assert!(count >= 4, "{count} mode rows");
    // A wrong key has its own status; the mode forms warn outside the calibration.
    let key = "no_such_set";
    let (c, _) = run_c(0, |_, o, d| {
        // SAFETY: valid key and locals.
        {
            c_call!(rm_blackhole_remnant_qnm_quality_factor_u(
                key.as_ptr(),
                key.len(),
                RmBlackholeMeasured {
                    value: 0.5,
                    std_dev: 0.0,
                },
                o,
                d,
            ))
        }
    });
    assert_eq!(c.status, RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
    let key =
        ricemath_blackhole::QuasinormalMode::by_key("berti06_l2_m2_n0").map(|_| "berti06_l2_m2_n0");
    if let Some(key) = key {
        let (c, _) = run_c(0, |_, o, d| {
            // SAFETY: valid key and locals.
            {
                c_call!(rm_blackhole_remnant_qnm_quality_factor_u(
                    key.as_ptr(),
                    key.len(),
                    RmBlackholeMeasured {
                        value: 0.995,
                        std_dev: 0.0,
                    },
                    o,
                    d,
                ))
            }
        });
        assert_eq!(c.status, 0);
        assert_eq!(
            c.warning.map(|w| w.0),
            Some(RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION)
        );
    }
}
