//! Tests of `binary` and `gw`: fixtures from tools/oracle/binary.py, identities, invalid inputs, settings,
//! the warning `outside_calibration` and a Monte Carlo check with a fixed seed for each module.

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

use ricemath_blackhole::{Error, Measured, Settings, WarningKind, binary as b, gw};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/binary.tsv");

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
        "chirp_mass_msun" => go!(
            2,
            b::chirp_mass_msun(x[0], x[1]).unwrap(),
            b::chirp_mass_msun_propagate
        ),
        "eccentricity_enhancement" => go!(
            1,
            b::eccentricity_enhancement(x[0]).unwrap(),
            b::eccentricity_enhancement_propagate
        ),
        "merger_time_yr" => go_s!(
            4,
            b::merger_time_yr(x[0], x[1], x[2], x[3]).unwrap(),
            b::merger_time_yr_propagate
        ),
        "stellar_hardening_time_yr" => go_s!(
            4,
            b::stellar_hardening_time_yr(x[0], x[1], x[2], x[3]).unwrap(),
            b::stellar_hardening_time_yr_propagate
        ),
        "gw_frequency_hz" => go_s!(
            2,
            gw::gw_frequency_hz(x[0], x[1]).unwrap(),
            gw::gw_frequency_hz_propagate
        ),
        "strain_amplitude_face_on" => go_s!(
            3,
            gw::strain_amplitude_face_on(x[0], x[1], x[2]).unwrap(),
            gw::strain_amplitude_face_on_propagate
        ),
        "background_characteristic_strain" => go!(
            4,
            gw::background_characteristic_strain(x[0], x[1], x[2], x[3]).unwrap(),
            gw::background_characteristic_strain_propagate
        ),
        "hellings_downs" => go!(
            1,
            gw::hellings_downs(x[0]).unwrap(),
            gw::hellings_downs_propagate
        ),
        _ => panic!("unknown function {name}"),
    }
}

fn rows() -> Vec<(String, Vec<f64>, f64, Vec<f64>)> {
    DATA.lines()
        .map(|line| {
            let f: Vec<&str> = line.split('\t').collect();
            assert_eq!(f.len(), 10);
            let x: Vec<f64> = f[1..5]
                .iter()
                .filter(|v| !v.is_empty())
                .map(|v| v.parse().unwrap())
                .collect();
            let d: Vec<f64> = f[6..10]
                .iter()
                .filter(|v| !v.is_empty())
                .map(|v| v.parse().unwrap())
                .collect();
            (f[0].to_string(), x, f[5].parse().unwrap(), d)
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
        for (i, (g, d)) in grad.iter().zip(&ders).enumerate() {
            assert!(
                (g - d).abs() <= 1e-8 * d.abs() + 1e-30,
                "{name} {x:?} d{i}: {g} vs {d}"
            );
        }
        count += 1;
    }
    assert_eq!(count, 33);
}

#[test]
fn enhancement_equals_the_orbit_average() {
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_enhancement_average" {
            let got = b::eccentricity_enhancement(x[0]).unwrap();
            assert!(close(got, want, 1e-12), "e={}: {got} vs {want}", x[0]);
            n += 1;
        }
    }
    assert_eq!(n, 4);
    assert_eq!(b::eccentricity_enhancement(0.0).unwrap(), 1.0);
}

#[test]
fn fit_is_within_three_percent_of_the_exact_integral() {
    let mut n = 0;
    for (name, x, want, _) in rows() {
        if name == "check_merger_exact" {
            let got = b::merger_time_yr(x[0], x[1], x[2], x[3]).unwrap();
            assert!(
                (got / want - 1.0).abs() < 0.03,
                "e={}: {got} vs {want}",
                x[3]
            );
            n += 1;
        }
    }
    assert_eq!(n, 6);
}

#[test]
fn hellings_downs_properties() {
    for (name, x, want, _) in rows() {
        if name == "check_hd_legendre" {
            let got = gw::hellings_downs(x[0]).unwrap();
            assert!((got - want).abs() < 1e-6, "{}: {got} vs {want}", x[0]);
        }
    }
    assert_eq!(gw::hellings_downs(0.0).unwrap(), 0.5);
    assert!(close(
        gw::hellings_downs(core::f64::consts::PI).unwrap(),
        0.25,
        1e-15
    ));
    // The mean over the sphere: cos(angle) is uniform, so x = sin^2(angle/2) is uniform on 0 to 1.
    let n = 200_000;
    let mut sum = 0.0;
    for i in 0..n {
        let x = (f64::from(i) + 0.5) / f64::from(n);
        sum += gw::hellings_downs(2.0 * x.sqrt().asin()).unwrap();
    }
    assert!(
        (sum / f64::from(n)).abs() < 1e-5,
        "mean {}",
        sum / f64::from(n)
    );
    for t in [0.0, core::f64::consts::PI] {
        let p = gw::hellings_downs_propagate(&[t], &[0.0], None).unwrap();
        assert_eq!(p.gradient[0], 0.0);
    }
}

#[test]
fn merger_time_identities() {
    let t = b::merger_time_yr(1e8, 1e8, 0.01, 0.0).unwrap();
    assert!(t > 2.90e6 && t < 2.92e6, "{t}");
    for e in [0.0, 0.4, 0.9] {
        assert_eq!(
            b::merger_time_yr(3e7, 1e6, 0.05, e).unwrap(),
            b::merger_time_yr(1e6, 3e7, 0.05, e).unwrap()
        );
    }
    // At e = 0 the set is not used: a broken set does not change the result.
    let mut s = Settings::DEFAULT;
    s.eccentric_merger_time.coefficient_1 = Measured::exact(5.0);
    assert_eq!(
        b::merger_time_yr_with(&s, 3e7, 1e6, 0.05, 0.0).unwrap(),
        b::merger_time_yr(3e7, 1e6, 0.05, 0.0).unwrap()
    );
    // Kepler's third law, chirp mass and the observed frequency at redshift 0.
    let k = Settings::DEFAULT.constants;
    let (gms, c, pc, yr) = (
        k.solar_mass_parameter.value(),
        k.speed_of_light.value(),
        k.parsec.value(),
        k.julian_year.value(),
    );
    let (m1, m2, a) = (3e7, 1e6, 0.05);
    let period = 2.0 * core::f64::consts::PI * ((a * pc).powi(3) / (gms * (m1 + m2))).sqrt() / yr;
    let f = gw::gw_frequency_hz(period, 0.0).unwrap();
    let mc = b::chirp_mass_msun(m1, m2).unwrap();
    let want = 5.0 / 256.0
        * (gms * mc / (c * c * c)).powf(-5.0 / 3.0)
        * (core::f64::consts::PI * f).powf(-8.0 / 3.0)
        / yr;
    assert!(close(
        b::merger_time_yr(m1, m2, a, 0.0).unwrap(),
        want,
        1e-10
    ));
    // The decay time scale a / |da/dt| of a circular orbit: 5/64 in place of 5/256, so 4 T_c.
    let da_dt = 64.0 / 5.0 * gms.powi(3) * m1 * m2 * (m1 + m2) / (c.powi(5) * (a * pc).powi(3));
    let scale = a * pc / da_dt / yr;
    assert!(close(
        scale,
        4.0 * b::merger_time_yr(m1, m2, a, 0.0).unwrap(),
        1e-12
    ));
}

#[test]
fn hardening_and_strain_identities() {
    let t1 = b::stellar_hardening_time_yr(1.0, 1e5, 200.0, 16.0).unwrap();
    let t2 = b::stellar_hardening_time_yr(1.0, 2e5, 200.0, 16.0).unwrap();
    assert!(close(t2, t1 / 2.0, 1e-14));
    let (mc, f, d, z) = (1e9, 1e-8, 100.0, 0.3);
    let near = gw::strain_amplitude_face_on(mc, f, d).unwrap();
    // Redshifted chirp mass, observed frequency and luminosity distance (1 + z) D.
    let far = gw::strain_amplitude_face_on(mc * (1.0 + z), f / (1.0 + z), d * (1.0 + z)).unwrap();
    assert!(close(
        gw::strain_amplitude_face_on(mc * (1.0 + z), f, d * (1.0 + z)).unwrap(),
        near * (1.0 + z).powf(5.0 / 3.0) / (1.0 + z),
        1e-12
    ));
    assert!(far > 0.0);
    // Same source, observer frame: Mc_obs = (1+z) Mc, f_obs = f/(1+z), D_L = (1+z) D_M.
    let source = gw::strain_amplitude_face_on(mc, f, d).unwrap();
    let observer =
        gw::strain_amplitude_face_on(mc * (1.0 + z), f / (1.0 + z), d * (1.0 + z)).unwrap();
    assert!(close(source, observer, 1e-12));
    assert!(close(
        gw::gw_frequency_hz(2.0, 1.0).unwrap(),
        gw::gw_frequency_hz(1.0, 0.0).unwrap() / 4.0,
        1e-14
    ));
}

#[test]
fn changed_coefficient_changes_only_the_merger_time() {
    let mut s = Settings::DEFAULT;
    s.eccentric_merger_time.coefficient_1 = Measured::exact(0.5);
    let d = Settings::DEFAULT;
    assert_ne!(
        b::merger_time_yr_with(&s, 1e8, 1e8, 0.01, 0.95).unwrap(),
        b::merger_time_yr_with(&d, 1e8, 1e8, 0.01, 0.95).unwrap()
    );
    assert_eq!(
        b::merger_time_yr_with(&s, 1e8, 1e8, 0.01, 0.0).unwrap(),
        b::merger_time_yr_with(&d, 1e8, 1e8, 0.01, 0.0).unwrap()
    );
    assert_eq!(
        b::stellar_hardening_time_yr_with(&s, 1.0, 1e5, 200.0, 16.0).unwrap(),
        b::stellar_hardening_time_yr_with(&d, 1.0, 1e5, 200.0, 16.0).unwrap()
    );
    assert_eq!(
        gw::strain_amplitude_face_on_with(&s, 1e9, 1e-8, 100.0).unwrap(),
        gw::strain_amplitude_face_on_with(&d, 1e9, 1e-8, 100.0).unwrap()
    );
    assert_eq!(
        gw::gw_frequency_hz_with(&s, 1.0, 0.5).unwrap(),
        gw::gw_frequency_hz_with(&d, 1.0, 0.5).unwrap()
    );
    // Config key and named set.
    let mut t = Settings::DEFAULT;
    t.set("eccentric_merger_time.coefficient_1", Measured::exact(0.5))
        .unwrap();
    assert_eq!(t.eccentric_merger_time.coefficient_1.value(), 0.5);
    assert!(
        t.set_named("eccentric_merger_time", "mandel21_merger_time_fit")
            .is_ok()
    );
    assert_eq!(t.eccentric_merger_time.coefficient_1.value(), 0.27);
    assert!(t.set_named("eccentric_merger_time", "nope").is_err());
    assert!(t.set_named("eccentric_merger_time", "bs09_boost").is_err());
    let v =
        ricemath_blackhole::named_set_value("mandel21_merger_time_fit", "valid_max.eccentricity");
    assert_eq!(v.unwrap().value(), 0.99999);
    // A set outside its range is an error.
    let mut bad = Settings::DEFAULT;
    bad.eccentric_merger_time.exponent_2 = Measured::exact(0.0);
    out_of_range(
        b::merger_time_yr_with(&bad, 1e8, 1e8, 0.01, 0.5),
        "eccentric_merger_time",
    );
}

#[test]
fn outside_calibration_warning() {
    let s = Settings::DEFAULT;
    let m = |v: f64| Measured::exact(v);
    let inside = b::merger_time_yr_u(&s, m(1e8), m(1e8), m(0.01), m(0.5)).unwrap();
    assert!(inside.warning.is_none());
    let outside = b::merger_time_yr_u(&s, m(1e8), m(1e8), m(0.01), m(0.999995)).unwrap();
    assert_eq!(
        outside.warning.unwrap().kind,
        WarningKind::OutsideCalibration
    );
    assert_eq!(outside.warning.unwrap().input, "eccentricity");
    assert_eq!(
        outside.value,
        b::merger_time_yr(1e8, 1e8, 0.01, 0.999995).unwrap()
    );
}

#[test]
fn invalid_inputs() {
    out_of_range(b::chirp_mass_msun(0.0, 1.0), "mass1_msun");
    out_of_range(b::chirp_mass_msun(1.0, -1.0), "mass2_msun");
    out_of_range(b::eccentricity_enhancement(1.0), "eccentricity");
    out_of_range(b::eccentricity_enhancement(-0.1), "eccentricity");
    out_of_range(b::merger_time_yr(0.0, 1.0, 1.0, 0.1), "mass1_msun");
    out_of_range(b::merger_time_yr(1.0, f64::NAN, 1.0, 0.1), "mass2_msun");
    out_of_range(b::merger_time_yr(1.0, 1.0, 0.0, 0.1), "semi_major_axis_pc");
    out_of_range(b::merger_time_yr(1.0, 1.0, 1.0, 1.0), "eccentricity");
    out_of_range(b::merger_time_yr(1.0, 1.0, 1.0, -0.1), "eccentricity");
    out_of_range(
        b::stellar_hardening_time_yr(0.0, 1.0, 1.0, 1.0),
        "semi_major_axis_pc",
    );
    out_of_range(
        b::stellar_hardening_time_yr(1.0, 0.0, 1.0, 1.0),
        "stellar_density_msun_pc3",
    );
    out_of_range(
        b::stellar_hardening_time_yr(1.0, 1.0, 0.0, 1.0),
        "velocity_dispersion_km_s",
    );
    out_of_range(
        b::stellar_hardening_time_yr(1.0, 1.0, 1.0, 0.0),
        "hardening_rate",
    );
    out_of_range(gw::gw_frequency_hz(0.0, 0.0), "orbital_period_yr");
    out_of_range(gw::gw_frequency_hz(1.0, -0.1), "redshift");
    out_of_range(
        gw::strain_amplitude_face_on(0.0, 1.0, 1.0),
        "chirp_mass_msun",
    );
    out_of_range(
        gw::strain_amplitude_face_on(1.0, 0.0, 1.0),
        "gw_frequency_hz",
    );
    out_of_range(gw::strain_amplitude_face_on(1.0, 1.0, 0.0), "distance_mpc");
    out_of_range(
        gw::background_characteristic_strain(0.0, 1.0, 1.0, 0.0),
        "frequency_hz",
    );
    out_of_range(
        gw::background_characteristic_strain(1.0, 0.0, 1.0, 0.0),
        "amplitude",
    );
    out_of_range(
        gw::background_characteristic_strain(1.0, 1.0, 0.0, 0.0),
        "reference_frequency_hz",
    );
    out_of_range(
        gw::background_characteristic_strain(1.0, 1.0, 1.0, f64::INFINITY),
        "spectral_exponent",
    );
    out_of_range(gw::hellings_downs(-0.1), "separation_rad");
    out_of_range(gw::hellings_downs(3.2), "separation_rad");
    assert_eq!(
        gw::background_characteristic_strain(2.0, 3.0, 2.0, -0.5).unwrap(),
        3.0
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
        (-2.0 * a.ln()).sqrt() * (2.0 * core::f64::consts::PI * b).cos()
    }
}

#[test]
fn monte_carlo_binary() {
    let s = Settings::DEFAULT;
    let x = [1e8, 5e7, 0.02, 0.5];
    let rel = [0.02, 0.02, 0.01, 0.0];
    let sd = [x[0] * rel[0], x[1] * rel[1], x[2] * rel[2], 0.0];
    let p = b::merger_time_yr_propagate(&s, &x, &sd, None).unwrap();
    let mut rng = Lcg(7);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let y: Vec<f64> = (0..3)
            .map(|i| x[i] * (1.0 + rel[i] * rng.normal()))
            .collect();
        let v = b::merger_time_yr(y[0], y[1], y[2], x[3]).unwrap();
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

#[test]
fn monte_carlo_gw() {
    let s = Settings::DEFAULT;
    let x = [1e9, 1e-8, 100.0];
    let rel = [0.05, 0.02, 0.03];
    let sd = [x[0] * rel[0], x[1] * rel[1], x[2] * rel[2]];
    let p = gw::strain_amplitude_face_on_propagate(&s, &x, &sd, None).unwrap();
    let mut rng = Lcg(5);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let y: Vec<f64> = (0..3)
            .map(|i| x[i] * (1.0 + rel[i] * rng.normal()))
            .collect();
        let v = gw::strain_amplitude_face_on(y[0], y[1], y[2]).unwrap();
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
