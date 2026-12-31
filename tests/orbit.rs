//! Tests of `orbit`: fixtures from tools/oracle/orbit.py, identities, invalid inputs, a changed speed of
//! light, and Monte Carlo checks with a fixed seed.

#![expect(
    clippy::float_cmp,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::many_single_char_names,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::cast_precision_loss,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::unreadable_literal,
    reason = "test and example code: the lint is normal here"
)]

use core::f64::consts::{FRAC_PI_2, PI};
use ricemath_blackhole::{Error, Measured, Settings, orbit as o};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/orbit.tsv");

fn close(got: f64, want: f64, rel: f64) -> bool {
    got == want || (got - want).abs() <= rel * want.abs()
}

fn out_of_range<T: core::fmt::Debug>(r: Result<T, Error>, arg: &str) {
    match r {
        Err(Error::OutOfRange { argument }) => assert_eq!(argument, arg),
        other => panic!("want OutOfRange({arg}), got {other:?}"),
    }
}

fn run(name: &str, x: &[f64]) -> (f64, Vec<f64>) {
    let s = &Settings::DEFAULT;
    macro_rules! go {
        ($n:literal, $plain:expr, $prop:expr) => {{
            let p = $prop(&x[..$n].try_into().unwrap(), &[0.0; $n], None).unwrap();
            ($plain, p.gradient.to_vec())
        }};
    }
    macro_rules! go_s {
        ($n:literal, $plain:expr, $prop:expr) => {{
            let p = $prop(s, &x[..$n].try_into().unwrap(), &[0.0; $n], None).unwrap();
            ($plain, p.gradient.to_vec())
        }};
    }
    match name {
        "orbital_period_yr" => go_s!(
            2,
            o::orbital_period_yr(x[0], x[1]).unwrap(),
            o::orbital_period_yr_propagate
        ),
        "eccentric_anomaly_rad" => go!(
            2,
            o::eccentric_anomaly_rad(x[0], x[1]).unwrap(),
            o::eccentric_anomaly_rad_propagate
        ),
        "true_anomaly_rad" => go!(
            2,
            o::true_anomaly_rad(x[0], x[1]).unwrap(),
            o::true_anomaly_rad_propagate
        ),
        "sky_offset_north_arcsec" => go!(
            6,
            o::sky_offset_north_arcsec(x[0], x[1], x[2], x[3], x[4], x[5]).unwrap(),
            o::sky_offset_north_arcsec_propagate
        ),
        "sky_offset_east_arcsec" => go!(
            6,
            o::sky_offset_east_arcsec(x[0], x[1], x[2], x[3], x[4], x[5]).unwrap(),
            o::sky_offset_east_arcsec_propagate
        ),
        "radial_velocity_km_s" => go_s!(
            6,
            o::radial_velocity_km_s(x[0], x[1], x[2], x[3], x[4], x[5]).unwrap(),
            o::radial_velocity_km_s_propagate
        ),
        "schwarzschild_precession_rad" => go_s!(
            3,
            o::schwarzschild_precession_rad(x[0], x[1], x[2]).unwrap(),
            o::schwarzschild_precession_rad_propagate
        ),
        "relativistic_redshift" => go_s!(
            4,
            o::relativistic_redshift(x[0], x[1], x[2], x[3]).unwrap(),
            o::relativistic_redshift_propagate
        ),
        "roemer_delay_s" => go_s!(
            5,
            o::roemer_delay_s(x[0], x[1], x[2], x[3], x[4]).unwrap(),
            o::roemer_delay_s_propagate
        ),
        "shapiro_delay_s" => go_s!(
            5,
            o::shapiro_delay_s(x[0], x[1], x[2], x[3], x[4]).unwrap(),
            o::shapiro_delay_s_propagate
        ),
        _ => panic!("unknown function {name}"),
    }
}

fn rows() -> Vec<(String, Vec<f64>, f64, Vec<f64>)> {
    DATA.lines()
        .map(|line| {
            let f: Vec<&str> = line.split('\t').collect();
            assert_eq!(f.len(), 14);
            let nums = |r: core::ops::Range<usize>| -> Vec<f64> {
                f[r].iter()
                    .filter(|v| !v.is_empty())
                    .map(|v| v.parse().unwrap())
                    .collect()
            };
            (
                f[0].to_string(),
                nums(1..7),
                f[7].parse().unwrap(),
                nums(8..14),
            )
        })
        .collect()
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
        let scale = ders.iter().fold(0.0_f64, |m, d| m.max(d.abs()));
        for (i, (g, d)) in grad.iter().zip(&ders).enumerate() {
            assert!(
                (g - d).abs() <= 1e-8 * d.abs() + 1e-10 * scale,
                "{name} {x:?} d{i}: {g} vs {d}"
            );
        }
        count += 1;
    }
    assert_eq!(count, 38);
}

#[test]
fn radial_velocity_is_the_time_derivative_of_z() {
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_rv" {
            let got = o::radial_velocity_km_s(x[0], x[1], x[2], x[3], x[4], x[5]).unwrap();
            assert!(close(got, want, 1e-9), "{x:?}: {got} vs {want}");
            n += 1;
        }
    }
    assert_eq!(n, 3);
}

#[test]
fn redshift_is_the_second_form_with_v_squared_from_the_coordinates() {
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_redshift" {
            let got = o::relativistic_redshift(x[0], x[1], x[2], x[3]).unwrap();
            assert!(close(got, want, 1e-9), "{x:?}: {got} vs {want}");
            assert!(got > 0.0);
            n += 1;
        }
    }
    assert_eq!(n, 3);
}

#[test]
fn precession_is_the_limit_of_the_exact_schwarzschild_orbit() {
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_precession" {
            let got = o::schwarzschild_precession_rad(x[0], x[1], x[2]).unwrap();
            // The next order is of the size 1 / (a c^2 / (G M)): 1e-5 for a = 1000 au, 1e-7 for 1e5 au.
            let rel = if x[1] < 2000.0 { 1.5e-2 } else { 1.5e-4 };
            assert!(close(got, want, rel), "{x:?}: {got} vs {want}");
            n += 1;
        }
    }
    assert_eq!(n, 3);
}

#[test]
fn kepler_equation_is_solved_for_the_whole_range() {
    let es = [0.0, 1e-6, 0.3, 0.9, 0.999, 0.99999, 0.999999];
    let ms = [
        1e-12,
        1e-6,
        1e-3,
        0.1,
        1.0,
        3.0,
        PI - 1e-9,
        PI,
        PI + 1e-9,
        4.0,
        6.2,
        -2.5,
        20.0,
        -1000.5,
    ];
    for e in es {
        for m in ms {
            let ea = o::eccentric_anomaly_rad(m, e).unwrap();
            let back = ea - e * ea.sin();
            assert!(
                (back - m).abs() <= 1e-13 * m.abs().max(1.0) + 4.0 * f64::EPSILON * m.abs(),
                "e={e} m={m}: E={ea} gives {back}"
            );
            let shifted = o::eccentric_anomaly_rad(m + 2.0 * PI, e).unwrap();
            assert!(
                (shifted - ea - 2.0 * PI).abs() < 1e-12 + 2e-15 / (1.0 - e),
                "e={e} m={m}"
            );
        }
        assert_eq!(o::eccentric_anomaly_rad(0.0, e).unwrap(), 0.0);
        assert_eq!(o::eccentric_anomaly_rad(PI, e).unwrap(), PI);
    }
    for m in ms {
        assert_eq!(o::eccentric_anomaly_rad(m, 0.0).unwrap(), m);
    }
}

#[test]
fn true_anomaly_gives_the_conic_and_stays_in_the_turn() {
    for e in [0.0, 0.2, 0.7, 0.95] {
        for ea in [-7.0, -1.0, 0.0, 0.4, 3.0, 5.5, 12.0] {
            let f = o::true_anomaly_rad(ea, e).unwrap();
            let a = 2.5;
            let r = a * (1.0 - e * ea.cos());
            let want = a * (1.0 - e * e) / (1.0 + e * f.cos());
            assert!(close(r, want, 1e-12), "e={e} E={ea}");
            assert!((f - ea).abs() < PI, "same turn: E={ea} f={f}");
        }
    }
}

#[test]
fn squares_of_the_coordinates_add_to_r_squared() {
    let c = Settings::DEFAULT.constants.speed_of_light.value();
    let au = Settings::DEFAULT.constants.astronomical_unit.value();
    for (e, i, node, w, ea) in [
        (0.3, 1.0, 0.5, 2.0, 1.0),
        (0.9, 2.8, -2.0, 5.0, 4.0),
        (0.0, 0.2, 1.0, 0.0, 2.0),
    ] {
        let n = o::sky_offset_north_arcsec(1.0, e, i, node, w, ea).unwrap();
        let ea_ = o::sky_offset_east_arcsec(1.0, e, i, node, w, ea).unwrap();
        let z = c * o::roemer_delay_s(1.0, e, i, w, ea).unwrap() / au;
        let r = 1.0 - e * ea.cos();
        assert!(close(n * n + ea_ * ea_ + z * z, r * r, 1e-12), "e={e}");
        // The two forms of the Shapiro delay: ln((r - z) / a) from the coordinates.
        let gm = Settings::DEFAULT.constants.solar_mass_parameter.value();
        let want = -2.0 * gm * 5e6 / (c * c * c) * (r - z).ln();
        let got = o::shapiro_delay_s(5e6, e, i, w, ea).unwrap();
        assert!(
            (got - want).abs() <= 1e-12 * want.abs() + 1e-15,
            "{got} {want}"
        );
    }
}

#[test]
fn period_of_one_solar_mass_at_one_au() {
    let p = o::orbital_period_yr(1.0, 1.0).unwrap();
    assert!(p > 1.0000 && p < 1.0001, "{p}");
    // A binary: the caller passes the sum of the masses.
    assert!(close(
        o::orbital_period_yr(8.0, 1.0).unwrap(),
        p / 8.0_f64.sqrt(),
        1e-14
    ));
}

#[test]
fn face_on_orbit_has_no_radial_velocity_and_no_roemer_delay() {
    for ea in [0.0, 1.0, 2.0, 4.0] {
        assert_eq!(
            o::radial_velocity_km_s(4e6, 1000.0, 0.5, 0.0, 0.7, ea).unwrap(),
            0.0
        );
        assert_eq!(o::roemer_delay_s(1000.0, 0.5, 0.0, 0.7, ea).unwrap(), 0.0);
    }
}

#[test]
fn speed_of_light_changes_only_the_relativistic_functions() {
    let mut s = Settings::DEFAULT;
    s.constants.speed_of_light = Measured::exact(1.5e8);
    let d = &Settings::DEFAULT;
    assert_ne!(
        o::schwarzschild_precession_rad_with(&s, 4e6, 1000.0, 0.5).unwrap(),
        o::schwarzschild_precession_rad_with(d, 4e6, 1000.0, 0.5).unwrap()
    );
    assert_ne!(
        o::relativistic_redshift_with(&s, 4e6, 1000.0, 0.5, 1.0).unwrap(),
        o::relativistic_redshift_with(d, 4e6, 1000.0, 0.5, 1.0).unwrap()
    );
    assert_ne!(
        o::roemer_delay_s_with(&s, 1000.0, 0.5, 1.0, 0.7, 1.0).unwrap(),
        o::roemer_delay_s_with(d, 1000.0, 0.5, 1.0, 0.7, 1.0).unwrap()
    );
    assert_ne!(
        o::shapiro_delay_s_with(&s, 4e6, 0.5, 1.0, 0.7, 1.0).unwrap(),
        o::shapiro_delay_s_with(d, 4e6, 0.5, 1.0, 0.7, 1.0).unwrap()
    );
    assert_eq!(
        o::radial_velocity_km_s_with(&s, 4e6, 1000.0, 0.5, 1.0, 0.7, 1.0).unwrap(),
        o::radial_velocity_km_s_with(d, 4e6, 1000.0, 0.5, 1.0, 0.7, 1.0).unwrap()
    );
    assert_eq!(
        o::orbital_period_yr_with(&s, 4e6, 1000.0).unwrap(),
        o::orbital_period_yr_with(d, 4e6, 1000.0).unwrap()
    );
    // The standard deviation of a constant goes into the result: the precession is linear in G M.
    let mut t = Settings::DEFAULT;
    let gm = t.constants.solar_mass_parameter.value();
    t.constants.solar_mass_parameter = Measured::new(gm, 1e-3 * gm).unwrap();
    let u = o::schwarzschild_precession_rad_u(
        &t,
        Measured::exact(4e6),
        Measured::exact(1000.0),
        Measured::exact(0.5),
    )
    .unwrap();
    assert!(close(u.std_dev, 1e-3 * u.value, 1e-9), "{}", u.std_dev);
}

#[test]
fn shapiro_is_not_finite_at_the_line_of_sight_and_has_both_signs() {
    // e = 0, i = pi/2, w = pi/2, E = 0: the star is exactly between the hole and the observer.
    match o::shapiro_delay_s(4e6, 0.0, FRAC_PI_2, FRAC_PI_2, 0.0) {
        Err(Error::NotFinite { .. }) => {}
        other => panic!("want NotFinite, got {other:?}"),
    }
    // In front of the hole (z = -r) the argument is 2 and the delay is negative; behind it, positive.
    let front = o::shapiro_delay_s(4e6, 0.0, FRAC_PI_2, -FRAC_PI_2, 0.0).unwrap();
    let behind = o::shapiro_delay_s(4e6, 0.0, FRAC_PI_2, FRAC_PI_2, 1.0).unwrap();
    assert!(front < 0.0 && behind > 0.0, "{front} {behind}");
}

#[test]
fn invalid_inputs() {
    out_of_range(o::orbital_period_yr(0.0, 1.0), "mass_msun");
    out_of_range(o::orbital_period_yr(1.0, -1.0), "semi_major_axis_au");
    out_of_range(o::eccentric_anomaly_rad(f64::NAN, 0.1), "mean_anomaly_rad");
    out_of_range(o::eccentric_anomaly_rad(1.0, 1.0), "eccentricity");
    out_of_range(o::eccentric_anomaly_rad(1.0, -0.1), "eccentricity");
    out_of_range(
        o::true_anomaly_rad(f64::INFINITY, 0.1),
        "eccentric_anomaly_rad",
    );
    out_of_range(o::true_anomaly_rad(1.0, 1.0), "eccentricity");
    out_of_range(
        o::sky_offset_north_arcsec(0.0, 0.1, 1.0, 0.0, 0.0, 0.0),
        "semi_major_axis_arcsec",
    );
    out_of_range(
        o::sky_offset_north_arcsec(1.0, 1.1, 1.0, 0.0, 0.0, 0.0),
        "eccentricity",
    );
    out_of_range(
        o::sky_offset_east_arcsec(1.0, 0.1, 3.2, 0.0, 0.0, 0.0),
        "inclination_rad",
    );
    out_of_range(
        o::sky_offset_east_arcsec(1.0, 0.1, -0.1, 0.0, 0.0, 0.0),
        "inclination_rad",
    );
    out_of_range(
        o::sky_offset_east_arcsec(1.0, 0.1, 1.0, f64::NAN, 0.0, 0.0),
        "node_rad",
    );
    out_of_range(
        o::sky_offset_east_arcsec(1.0, 0.1, 1.0, 0.0, f64::NAN, 0.0),
        "pericentre_rad",
    );
    out_of_range(
        o::sky_offset_east_arcsec(1.0, 0.1, 1.0, 0.0, 0.0, f64::NAN),
        "eccentric_anomaly_rad",
    );
    out_of_range(
        o::radial_velocity_km_s(-1.0, 1.0, 0.1, 1.0, 0.0, 0.0),
        "mass_msun",
    );
    out_of_range(
        o::radial_velocity_km_s(1.0, 0.0, 0.1, 1.0, 0.0, 0.0),
        "semi_major_axis_au",
    );
    out_of_range(
        o::radial_velocity_km_s(1.0, 1.0, 0.1, 4.0, 0.0, 0.0),
        "inclination_rad",
    );
    out_of_range(
        o::schwarzschild_precession_rad(1.0, 1.0, 1.0),
        "eccentricity",
    );
    out_of_range(
        o::relativistic_redshift(1.0, 1.0, 0.1, f64::NAN),
        "eccentric_anomaly_rad",
    );
    out_of_range(
        o::roemer_delay_s(0.0, 0.1, 1.0, 0.0, 0.0),
        "semi_major_axis_au",
    );
    out_of_range(
        o::roemer_delay_s(1.0, 0.1, 1.0, f64::INFINITY, 0.0),
        "pericentre_rad",
    );
    out_of_range(o::shapiro_delay_s(0.0, 0.1, 1.0, 0.0, 0.0), "mass_msun");
    out_of_range(
        o::shapiro_delay_s(1.0, 0.1, -1.0, 0.0, 0.0),
        "inclination_rad",
    );
}

struct Lcg(u64);

impl Lcg {
    fn uniform(&mut self) -> f64 {
        self.0 = self
            .0
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        ((self.0 >> 11) as f64 + 0.5) / (1u64 << 53) as f64
    }
    fn normal(&mut self) -> f64 {
        let (a, b) = (self.uniform(), self.uniform());
        (-2.0 * a.ln()).sqrt() * (2.0 * PI * b).cos()
    }
}

#[test]
fn monte_carlo_orbit() {
    let s = Settings::DEFAULT;
    // Radial velocity with the mass and the semi-major axis uncertain.
    let x = [4e6, 1000.0, 0.5, 1.2, 0.7, 0.9];
    let rel = [0.05, 0.03, 0.0, 0.0, 0.0, 0.0];
    let sd: Vec<f64> = x.iter().zip(&rel).map(|(v, r)| v * r).collect();
    let p =
        o::radial_velocity_km_s_propagate(&s, &x, &sd.clone().try_into().unwrap(), None).unwrap();
    let mut rng = Lcg(11);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let m = x[0] * (1.0 + rel[0] * rng.normal());
        let a = x[1] * (1.0 + rel[1] * rng.normal());
        let v = o::radial_velocity_km_s(m, a, x[2], x[3], x[4], x[5]).unwrap();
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
    // Eccentric anomaly with a correlated mean anomaly and eccentricity.
    let xs = [1.0, 0.5];
    let sds = [0.02, 0.03];
    let r = [[1.0, 0.6], [0.6, 1.0]];
    let p = o::eccentric_anomaly_rad_propagate(&xs, &sds, Some(&r)).unwrap();
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let (z1, z2) = (rng.normal(), rng.normal());
        let m = xs[0] + sds[0] * z1;
        let e = xs[1] + sds[1] * (0.6 * z1 + 0.8 * z2);
        let v = o::eccentric_anomaly_rad(m, e).unwrap();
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
    // Position on the sky with the semi-major axis and the anomaly uncertain.
    let xs = [0.1, 0.5, 1.0, 0.7, 2.0, 0.8];
    let sds = [0.005, 0.0, 0.0, 0.0, 0.0, 0.03];
    let p = o::sky_offset_north_arcsec_propagate(&xs, &sds, None).unwrap();
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let a = xs[0] + sds[0] * rng.normal();
        let ea = xs[5] + sds[5] * rng.normal();
        let v = o::sky_offset_north_arcsec(a, xs[1], xs[2], xs[3], xs[4], ea).unwrap();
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
