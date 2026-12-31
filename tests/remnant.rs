//! Tests of `remnant`: fixtures from tools/oracle/remnant.py, identities, invalid inputs, settings, the
//! warnings, the cases with no derivative and a Monte Carlo check with a fixed seed.

use core::f64::consts::PI;
use ricemath_blackhole::remnant as r;
use ricemath_blackhole::{
    Error, Measured, QuasinormalMode, Settings, UncertainError, WarningKind, named_set_value,
};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/remnant.tsv");

fn close(got: f64, want: f64, rel: f64) -> bool {
    got.partial_cmp(&want) == Some(core::cmp::Ordering::Equal)
        || (got - want).abs() <= rel * want.abs()
}

fn out_of_range<T: core::fmt::Debug>(res: Result<T, Error>, arg: &str) {
    match res {
        Err(Error::OutOfRange { argument }) => assert_eq!(argument, arg),
        other => panic!("want OutOfRange({arg}), got {other:?}"),
    }
}

fn mode(key: &str) -> QuasinormalMode {
    QuasinormalMode::by_key(key).unwrap()
}

fn rows() -> Vec<(String, Vec<f64>, f64, Vec<f64>)> {
    DATA.lines()
        .map(|line| {
            let f: Vec<&str> = line.split('\t').collect();
            assert_eq!(f.len(), 16);
            let x: Vec<f64> = f[1..8]
                .iter()
                .filter(|v| !v.is_empty())
                .map(|v| v.parse().unwrap())
                .collect();
            let d: Vec<f64> = f[9..16]
                .iter()
                .filter(|v| !v.is_empty())
                .map(|v| v.parse().unwrap())
                .collect();
            (f[0].to_string(), x, f[8].parse().unwrap(), d)
        })
        .collect()
}

fn run(name: &str, x: &[f64]) -> (f64, Vec<f64>) {
    let s = &Settings::DEFAULT;
    macro_rules! go {
        ($n:literal, $plain:expr, $prop:expr) => {{
            let p = $prop(s, &x[..$n].try_into().unwrap(), &[0.0; $n], None).unwrap();
            ($plain, p.gradient.to_vec())
        }};
    }
    if let Some(key) = name.strip_prefix("qnm_frequency_hz:") {
        let m = mode(key);
        let p = r::qnm_frequency_hz_propagate(s, &m, &[x[0], x[1]], &[0.0; 2], None).unwrap();
        return (
            r::qnm_frequency_hz(&m, x[0], x[1]).unwrap(),
            p.gradient.to_vec(),
        );
    }
    if let Some(key) = name.strip_prefix("qnm_quality_factor:") {
        let m = mode(key);
        let p = r::qnm_quality_factor_propagate(&m, &[x[0]], &[0.0], None).unwrap();
        return (
            r::qnm_quality_factor(&m, x[0]).unwrap(),
            p.gradient.to_vec(),
        );
    }
    match name {
        "final_spin_aligned" => go!(
            3,
            r::final_spin_aligned(x[0], x[1], x[2]).unwrap(),
            r::final_spin_aligned_propagate
        ),
        "final_spin" => go!(
            6,
            r::final_spin(x[0], x[1], x[2], x[3], x[4], x[5]).unwrap(),
            r::final_spin_propagate
        ),
        "final_mass_fraction" => go!(
            3,
            r::final_mass_fraction(x[0], x[1], x[2]).unwrap(),
            r::final_mass_fraction_propagate
        ),
        "recoil_speed_km_s" => go!(
            7,
            r::recoil_speed_km_s(x[0], x[1], x[2], x[3], x[4], x[5], x[6]).unwrap(),
            r::recoil_speed_km_s_propagate
        ),
        _ => panic!("unknown function {name}"),
    }
}

#[test]
fn fixtures_values_and_derivatives() {
    let mut count = 0;
    for (name, x, want, ders) in rows() {
        if name.starts_with("check_") {
            continue;
        }
        let (value, grad) = run(&name, &x);
        validation::note(&name, value, want, 1e-12);
        assert!(close(value, want, 1e-12), "{name} {x:?}: {value} vs {want}");
        assert_eq!(grad.len(), ders.len());
        for (i, (g, d)) in grad.iter().zip(&ders).enumerate() {
            assert!(
                (g - d).abs() <= 1e-8 * d.abs() + 1e-12,
                "{name} {x:?} d{i}: {g} vs {d}"
            );
        }
        count += 1;
    }
    assert_eq!(count, 4 + 4 + 6 + 4 + 7 * 5);
}

#[test]
fn isco_energy_equals_the_closed_form_at_50_digits() {
    // For a very small q, (1 - mass fraction) / nu tends to 1 - E_ISCO(chi1).
    let q = 1e-9;
    let nu = q / ((1.0 + q) * (1.0 + q));
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_isco_energy" {
            let at = x[0];
            let f = r::final_mass_fraction(q, at, 0.0).unwrap();
            let got = (1.0 - f) / nu;
            assert!(
                (got - (1.0 - want)).abs() < 1e-6,
                "a={at}: {got} vs {}",
                1.0 - want
            );
            n += 1;
        }
    }
    assert_eq!(n, 10);
    // E at spin 0 (r = 6), spin 1 (r tends to 1) and spin -1 (r tends to 9).
    let e = |a: f64| 1.0 - (1.0 - r::final_mass_fraction(q, a, 0.0).unwrap()) / nu;
    assert!(close(e(0.0), (8.0f64 / 9.0).sqrt(), 1e-6));
    assert!(close(e(1.0), (1.0f64 / 3.0).sqrt(), 5e-3));
    assert!(close(e(-1.0), (25.0f64 / 27.0).sqrt(), 1e-5));
}

#[test]
fn spin_identities() {
    let a = r::final_spin_aligned(1.0, 0.0, 0.0).unwrap();
    assert!(a > 0.686 && a < 0.687);
    for (q, s1, s2) in [(1.0, 0.5, 0.2), (0.4, 0.9, 0.7), (0.15, 0.3, 0.8)] {
        let al = r::final_spin_aligned(q, s1, s2).unwrap();
        assert!(al > 0.0);
        let g = r::final_spin(q, s1, s2, 0.0, 0.0, 0.3).unwrap();
        assert!(close(g, al, 1e-13), "{g} vs {al}");
        let flip = r::final_spin(q, s1, s2, PI, 0.0, 1.0).unwrap();
        let want = r::final_spin_aligned(q, -s1, s2).unwrap();
        assert!(want > 0.0 && close(flip, want, 1e-12), "{flip} vs {want}");
        let both = r::final_spin(q, s1, s2, PI, PI, 0.0).unwrap();
        let want = r::final_spin_aligned(q, -s1, -s2).unwrap().abs();
        assert!(close(both, want, 1e-12), "{both} vs {want}");
    }
}

#[test]
fn equal_mass_fraction_equals_the_equal_mass_fit() {
    let s = Settings::DEFAULT;
    let (p0, p1) = (s.radiated_energy.p0.value(), s.radiated_energy.p1.value());
    for (a1, a2) in [(0.0, 0.0), (0.5, 0.3), (-0.7, 0.2), (0.9, 0.9)] {
        let sum = a1 + a2;
        let want = 1.0 - (p0 + p1 * sum + p1 / 4.0 * sum * sum);
        let got = r::final_mass_fraction(1.0, a1, a2).unwrap();
        assert!(close(got, want, 1e-13), "{got} vs {want}");
    }
}

#[test]
fn recoil_checks() {
    let k = Settings::DEFAULT.recoil;
    // q = 1 and two equal spin vectors: no kick.
    assert_eq!(
        r::recoil_speed_km_s(1.0, 0.6, 0.6, 0.7, 0.7, 0.0, 0.4).unwrap(),
        0.0
    );
    // No spins: the largest speed over q.
    let mut top: f64 = 0.0;
    for i in 1..=1000 {
        let q = f64::from(i) / 1000.0;
        top = top.max(r::recoil_speed_km_s(q, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap());
    }
    assert!(top > 174.0 && top < 177.0, "{top}");
    // The superkick configuration.
    let v = r::recoil_speed_km_s(1.0, 1.0, 1.0, PI / 2.0, PI / 2.0, PI, 0.0).unwrap();
    assert!(close(v, k.v11_km_s.value(), 1e-12), "{v}");
    // delta_phi + 2 pi gives the same speed.
    let a = r::recoil_speed_km_s(0.6, 0.8, 0.5, 1.1, 0.9, 0.7, 0.3).unwrap();
    let b = r::recoil_speed_km_s(0.6, 0.8, 0.5, 1.1, 0.9, 0.7 + 2.0 * PI, 0.3).unwrap();
    assert!(close(a, b, 1e-12));
    // phase pi/2 removes the part along L.
    let p = r::recoil_speed_km_s(0.6, 0.8, 0.5, 1.1, 0.9, 0.7, PI / 2.0).unwrap();
    assert!(p < a || a < 1.0);
}

#[test]
fn qnm_checks() {
    let s = Settings::DEFAULT;
    let f = r::qnm_frequency_hz(&s.quasinormal_mode, 10.0, 0.0).unwrap();
    assert!(f > 1185.0 && f < 1195.0, "{f}");
    let f2 = r::qnm_frequency_hz(&s.quasinormal_mode, 20.0, 0.0).unwrap();
    assert!(close(f2, f / 2.0, 1e-14));
    let q = r::qnm_quality_factor(&s.quasinormal_mode, 0.0).unwrap();
    assert!(close(q, 0.7 + 1.4187, 1e-14));
    assert_eq!(s.quasinormal_mode.key, "berti06_l2_m2_n0");
}

#[test]
fn changed_coefficient_changes_only_its_kind() {
    let d = Settings::DEFAULT;
    let base = |s: &Settings| {
        [
            r::final_spin_aligned_with(s, 0.5, 0.5, 0.3).unwrap(),
            r::final_spin_with(s, 0.5, 0.5, 0.3, 0.4, 0.8, 0.5).unwrap(),
            r::final_mass_fraction_with(s, 0.5, 0.5, 0.3).unwrap(),
            r::recoil_speed_km_s_with(s, 0.5, 0.5, 0.3, 0.4, 0.8, 0.5, 0.2).unwrap(),
            r::qnm_frequency_hz_with(s, &s.quasinormal_mode, 10.0, 0.5).unwrap(),
        ]
    };
    let b0 = base(&d);
    let mut s = d;
    s.remnant_spin.s4 = Measured::exact(0.5);
    let b = base(&s);
    assert!(
        b[0].partial_cmp(&b0[0]) != Some(core::cmp::Ordering::Equal)
            && b[1].partial_cmp(&b0[1]) != Some(core::cmp::Ordering::Equal)
            && b[2].partial_cmp(&b0[2]) == Some(core::cmp::Ordering::Equal)
            && b[3].partial_cmp(&b0[3]) == Some(core::cmp::Ordering::Equal)
            && b[4].partial_cmp(&b0[4]) == Some(core::cmp::Ordering::Equal)
    );
    let mut s = d;
    s.radiated_energy.p0 = Measured::exact(0.5);
    let b = base(&s);
    assert!(
        b[2].partial_cmp(&b0[2]) != Some(core::cmp::Ordering::Equal)
            && b[0].partial_cmp(&b0[0]) == Some(core::cmp::Ordering::Equal)
            && b[1].partial_cmp(&b0[1]) == Some(core::cmp::Ordering::Equal)
            && b[3].partial_cmp(&b0[3]) == Some(core::cmp::Ordering::Equal)
            && b[4].partial_cmp(&b0[4]) == Some(core::cmp::Ordering::Equal)
    );
    let mut s = d;
    s.recoil.v11_km_s = Measured::exact(1.0);
    let b = base(&s);
    assert!(
        b[3].partial_cmp(&b0[3]) != Some(core::cmp::Ordering::Equal)
            && b[0].partial_cmp(&b0[0]) == Some(core::cmp::Ordering::Equal)
            && b[1].partial_cmp(&b0[1]) == Some(core::cmp::Ordering::Equal)
            && b[2].partial_cmp(&b0[2]) == Some(core::cmp::Ordering::Equal)
            && b[4].partial_cmp(&b0[4]) == Some(core::cmp::Ordering::Equal)
    );
    let mut s = d;
    s.set_named("quasinormal_mode", "berti06_l3_m3_n0").unwrap();
    let b = base(&s);
    assert!(
        b[4].partial_cmp(&b0[4]) != Some(core::cmp::Ordering::Equal)
            && b[0].partial_cmp(&b0[0]) == Some(core::cmp::Ordering::Equal)
            && b[1].partial_cmp(&b0[1]) == Some(core::cmp::Ordering::Equal)
            && b[2].partial_cmp(&b0[2]) == Some(core::cmp::Ordering::Equal)
            && b[3].partial_cmp(&b0[3]) == Some(core::cmp::Ordering::Equal)
    );
}

#[test]
fn named_sets_and_settings_keys() {
    let mut s = Settings::DEFAULT;
    for key in QuasinormalMode::KEYS {
        s.set_named("quasinormal_mode", key).unwrap();
        assert_eq!(s.quasinormal_mode.key, *key);
    }
    assert_eq!(QuasinormalMode::KEYS.len(), 7);
    s.set_named("remnant_spin", "barausse09_spin_aligned")
        .unwrap();
    s.set_named("radiated_energy", "bmr12_radiated_energy_equal_mass")
        .unwrap();
    s.set_named("recoil", "gerosa_kesden16_kick").unwrap();
    assert!(s.set_named("recoil", "berti06_l2_m2_n0").is_err());
    assert!(
        s.set_named("quasinormal_mode", "gerosa_kesden16_kick")
            .is_err()
    );
    s.set("recoil.v11_km_s", Measured::exact(3000.0)).unwrap();
    assert_eq!(s.recoil.v11_km_s.value(), 3000.0);
    assert!(
        s.set(
            "quasinormal_mode.valid_max.spin_final",
            Measured::exact(2.0)
        )
        .is_err()
    );
    assert_eq!(
        named_set_value("berti06_l2_m2_n0", "valid_max.spin_final")
            .unwrap()
            .value(),
        0.99
    );
    assert_eq!(
        named_set_value("gerosa_kesden16_kick", "zeta_deg")
            .unwrap()
            .value(),
        145.0
    );
    assert_eq!(
        named_set_value("barausse09_spin_aligned", "scatter")
            .unwrap()
            .value(),
        0.0
    );
}

#[test]
fn invalid_inputs() {
    out_of_range(r::final_spin_aligned(0.0, 0.0, 0.0), "mass_ratio");
    out_of_range(r::final_spin_aligned(1.5, 0.0, 0.0), "mass_ratio");
    out_of_range(r::final_spin_aligned(1.0, 1.5, 0.0), "spin1_parallel");
    out_of_range(r::final_spin_aligned(1.0, 0.0, f64::NAN), "spin2_parallel");
    out_of_range(
        r::final_spin(f64::NAN, 0.0, 0.0, 0.0, 0.0, 0.0),
        "mass_ratio",
    );
    out_of_range(r::final_spin(1.0, -0.1, 0.0, 0.0, 0.0, 0.0), "spin1");
    out_of_range(r::final_spin(1.0, 0.0, 1.1, 0.0, 0.0, 0.0), "spin2");
    out_of_range(r::final_spin(1.0, 0.0, 0.0, -0.1, 0.0, 0.0), "tilt1_rad");
    out_of_range(r::final_spin(1.0, 0.0, 0.0, 0.0, 3.2, 0.0), "tilt2_rad");
    out_of_range(
        r::final_spin(1.0, 0.0, 0.0, 0.0, 0.0, f64::INFINITY),
        "delta_phi_rad",
    );
    out_of_range(r::final_mass_fraction(-1.0, 0.0, 0.0), "mass_ratio");
    out_of_range(r::final_mass_fraction(1.0, -1.1, 0.0), "spin1_parallel");
    out_of_range(r::final_mass_fraction(1.0, 0.0, 1.1), "spin2_parallel");
    out_of_range(
        r::recoil_speed_km_s(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0),
        "mass_ratio",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 2.0, 0.0, 0.0, 0.0, 0.0, 0.0),
        "spin1",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 0.0, 2.0, 0.0, 0.0, 0.0, 0.0),
        "spin2",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 0.0, 0.0, 4.0, 0.0, 0.0, 0.0),
        "tilt1_rad",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 0.0, 0.0, 0.0, 4.0, 0.0, 0.0),
        "tilt2_rad",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 0.0, 0.0, 0.0, 0.0, f64::NAN, 0.0),
        "delta_phi_rad",
    );
    out_of_range(
        r::recoil_speed_km_s(1.0, 0.0, 0.0, 0.0, 0.0, 0.0, f64::NAN),
        "phase_rad",
    );
    let m = Settings::DEFAULT.quasinormal_mode;
    out_of_range(r::qnm_frequency_hz(&m, 0.0, 0.5), "mass_final_msun");
    out_of_range(r::qnm_frequency_hz(&m, 10.0, 1.0), "spin_final");
    out_of_range(r::qnm_frequency_hz(&m, 10.0, -0.1), "spin_final");
    out_of_range(r::qnm_quality_factor(&m, 1.0), "spin_final");
    out_of_range(r::qnm_quality_factor(&m, f64::NAN), "spin_final");
    let mut bad = Settings::DEFAULT;
    bad.recoil.a_km_s = Measured::exact(f64::NAN);
    out_of_range(
        r::recoil_speed_km_s_with(&bad, 0.5, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0),
        "recoil",
    );
}

fn m(v: f64, sd: f64) -> Measured<f64> {
    Measured::new(v, sd).unwrap()
}

#[test]
fn warnings_and_seams() {
    let s = Settings::DEFAULT;
    let mode = s.quasinormal_mode;
    let inside = r::qnm_frequency_hz_u(&s, &mode, m(10.0, 0.1), m(0.5, 0.01)).unwrap();
    assert!(inside.warning.is_none());
    let out = r::qnm_frequency_hz_u(&s, &mode, m(10.0, 0.1), m(0.995, 0.0)).unwrap();
    assert_eq!(out.warning.unwrap().kind, WarningKind::OutsideCalibration);
    assert_eq!(out.value, r::qnm_frequency_hz(&mode, 10.0, 0.995).unwrap());
    let qo = r::qnm_quality_factor_u(&mode, m(0.995, 0.0)).unwrap();
    assert_eq!(qo.warning.unwrap().kind, WarningKind::OutsideCalibration);
    let near = r::qnm_quality_factor_u(&mode, m(0.5, 0.3)).unwrap();
    assert_eq!(near.warning.unwrap().kind, WarningKind::NearLimit);

    // The cut at 1: a value above 1 is 1, with the seam rule near the cut.
    let base = r::final_spin_aligned(1.0, 0.0, 0.0).unwrap();
    let mut big = s;
    let t3 = s.remnant_spin.t3.value() + 64.0 * (1.0001 - base);
    big.remnant_spin.t3 = Measured::exact(t3);
    assert_eq!(
        r::final_spin_aligned_with(&big, 1.0, 0.0, 0.0).unwrap(),
        1.0
    );
    let u = r::final_spin_aligned_u(&big, m(1.0, 0.0), m(0.0, 0.01), m(0.0, 0.0)).unwrap();
    assert_eq!(u.value, 1.0);
    assert!(u.std_dev > 0.0);
    assert_eq!(u.warning.unwrap().kind, WarningKind::NearLimit);
    let p = r::final_spin_aligned_propagate(&big, &[1.0, 0.0, 0.0], &[0.0; 3], None).unwrap();
    assert_eq!(p.gradient, [0.0; 3]);
    assert_eq!(p.output.std_dev, 0.0);
    // Far inside the cut there is no warning.
    let far = r::final_spin_aligned_u(&s, m(0.5, 0.01), m(0.2, 0.01), m(0.1, 0.01)).unwrap();
    assert!(far.warning.is_none() && far.std_dev > 0.0);
    // A negative value below -1 is -1.
    let mut neg = s;
    neg.remnant_spin.t2 = Measured::exact(-60.0);
    assert_eq!(
        r::final_spin_aligned_with(&neg, 1.0, 0.0, 0.0).unwrap(),
        -1.0
    );
    // final_spin is cut at 1 as well.
    assert_eq!(
        r::final_spin_with(&big, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap(),
        1.0
    );
}

#[test]
fn no_derivative_at_a_zero_vector() {
    let s = Settings::DEFAULT;
    // q = 1 with two equal spin vectors: the speed is 0.
    let x = [1.0, 0.6, 0.6, 0.7, 0.7, 0.0, 0.4];
    let exact = r::recoil_speed_km_s_propagate(&s, &x, &[0.0; 7], None).unwrap();
    assert!(exact.gradient.iter().all(|g| g.is_finite()));
    assert_eq!(exact.output.std_dev, 0.0);
    // An input that does not move the vector (the phase) has the derivative 0.
    let mut sd = [0.0; 7];
    sd[6] = 0.1;
    let p = r::recoil_speed_km_s_propagate(&s, &x, &sd, None).unwrap();
    assert_eq!(p.gradient[6], 0.0);
    assert_eq!(p.output.std_dev, 0.0);
    // An input that moves it has no derivative.
    sd[5] = 0.1;
    match r::recoil_speed_km_s_propagate(&s, &x, &sd, None) {
        Err(UncertainError::Unavailable(_)) => {}
        other => panic!("want Unavailable, got {other:?}"),
    }
    // The gradient of an exact input is 0 at that point.
    assert_eq!(exact.gradient[5], 0.0);
}

#[test]
fn u_forms_equal_plain_values() {
    let s = Settings::DEFAULT;
    let a = r::final_spin_u(
        &s,
        m(0.5, 0.01),
        m(0.5, 0.02),
        m(0.3, 0.02),
        m(0.4, 0.01),
        m(0.8, 0.01),
        m(0.5, 0.1),
    )
    .unwrap();
    assert_eq!(
        a.value,
        r::final_spin(0.5, 0.5, 0.3, 0.4, 0.8, 0.5).unwrap()
    );
    assert!(a.std_dev > 0.0);
    let b = r::final_mass_fraction_u(&s, m(0.5, 0.01), m(0.5, 0.02), m(0.3, 0.02)).unwrap();
    assert_eq!(b.value, r::final_mass_fraction(0.5, 0.5, 0.3).unwrap());
    let c = r::recoil_speed_km_s_u(
        &s,
        m(0.5, 0.01),
        m(0.5, 0.02),
        m(0.3, 0.02),
        m(0.4, 0.01),
        m(0.8, 0.01),
        m(0.5, 0.1),
        m(0.2, 0.1),
    )
    .unwrap();
    assert_eq!(
        c.value,
        r::recoil_speed_km_s(0.5, 0.5, 0.3, 0.4, 0.8, 0.5, 0.2).unwrap()
    );
    // Exact inputs and coefficients with no standard deviation give 0 for the recoil.
    let e = r::recoil_speed_km_s_u(
        &s,
        m(0.5, 0.0),
        m(0.5, 0.0),
        m(0.3, 0.0),
        m(0.4, 0.0),
        m(0.8, 0.0),
        m(0.5, 0.0),
        m(0.2, 0.0),
    )
    .unwrap();
    assert_eq!(e.std_dev, 0.0);
}

struct Lcg(u64);

/// A `u64` below 2^53 as an exact `f64`.
fn exact_f64(x: u64) -> f64 {
    let hi = u32::try_from(x >> 32).unwrap_or(u32::MAX);
    let lo = u32::try_from(x & 0xFFFF_FFFF).unwrap_or(u32::MAX);
    f64::from(hi) * 4_294_967_296.0 + f64::from(lo)
}

impl Lcg {
    fn uniform(&mut self) -> f64 {
        self.0 = self
            .0
            .wrapping_mul(6_364_136_223_846_793_005)
            .wrapping_add(1_442_695_040_888_963_407);
        (exact_f64(self.0 >> 11) + 0.5) / 9_007_199_254_740_992.0
    }
    fn normal(&mut self) -> f64 {
        let (a, b) = (self.uniform(), self.uniform());
        (-2.0 * a.ln()).sqrt() * (2.0 * PI * b).cos()
    }
}

#[test]
fn monte_carlo_remnant() {
    let s = Settings::DEFAULT;
    let x = [0.6, 0.7, 0.5, 0.8, 1.9, 0.6, 0.3];
    let rel = [0.02, 0.03, 0.03, 0.02, 0.0, 0.0, 0.0];
    let sd: Vec<f64> = (0..7).map(|i| x[i] * rel[i]).collect();
    let p = r::recoil_speed_km_s_propagate(&s, &x, &sd.clone().try_into().unwrap(), None).unwrap();
    let mut rng = Lcg(11);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let y: Vec<f64> = (0..4)
            .map(|i| x[i] * (1.0 + rel[i] * rng.normal()))
            .collect();
        let v = r::recoil_speed_km_s(y[0], y[1], y[2], y[3], x[4], x[5], x[6]).unwrap();
        s1 += v;
        s2 += v * v;
    }
    let mean = s1 / f64::from(n);
    let std = (s2 / f64::from(n) - mean * mean).sqrt();
    assert!(
        close(std, p.output.std_dev, 0.04),
        "mc {std} vs {}",
        p.output.std_dev
    );
}
