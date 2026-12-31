//! Tests of `winds` and `subgrid`: fixtures from tools/oracle/winds.py, identities, invalid inputs, seams,
//! settings and a Monte Carlo check with a fixed seed.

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

use ricemath_blackhole::{
    Error, Measured, Settings, WarningKind, accretion, subgrid as g, winds as w,
};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/winds.tsv");

fn close(got: f64, want: f64, rel: f64) -> bool {
    got == want || (got - want).abs() <= rel * want.abs()
}

fn out_of_range<T: core::fmt::Debug>(r: Result<T, Error>, arg: &str) {
    match r {
        Err(Error::OutOfRange { argument }) => assert_eq!(argument, arg),
        other => panic!("want OutOfRange({arg}), got {other:?}"),
    }
}

/// Plain value and `_propagate` (value, gradient) of one named function at five inputs.
fn run(name: &str, x: &[f64]) -> (f64, Vec<f64>) {
    let s = &Settings::DEFAULT;
    macro_rules! go {
        ($n:literal, $plain:expr, $prop:expr) => {{
            let mut v = [0.0; $n];
            v.copy_from_slice(&x[..$n]);
            let p = $prop(&v, &[0.0; $n]).unwrap();
            ($plain.unwrap(), p.gradient.to_vec())
        }};
    }
    match name {
        "momentum_driven_critical_mass_msun" => go!(
            2,
            w::momentum_driven_critical_mass_msun(x[0], x[1]),
            |v, sd| w::momentum_driven_critical_mass_msun_propagate(s, v, sd, None)
        ),
        "energy_driven_shell_speed_km_s" => go!(
            3,
            w::energy_driven_shell_speed_km_s(x[0], x[1], x[2]),
            |v, sd| w::energy_driven_shell_speed_km_s_propagate(s, v, sd, None)
        ),
        "energy_driven_outflow_speed_km_s" => go!(
            4,
            w::energy_driven_outflow_speed_km_s(x[0], x[1], x[2], x[3]),
            |v, sd| w::energy_driven_outflow_speed_km_s_propagate(s, v, sd, None)
        ),
        "capped_bondi_rate_msun_yr" => go!(
            5,
            g::capped_bondi_rate_msun_yr(x[0], x[1], x[2], x[3], x[4]),
            |v, sd| g::capped_bondi_rate_msun_yr_propagate(s, v, sd, None)
        ),
        "rotation_limited_accretion_factor" => go!(
            3,
            g::rotation_limited_accretion_factor(x[0], x[1], x[2]),
            |v, sd| g::rotation_limited_accretion_factor_propagate(v, sd, None)
        ),
        "density_boost_factor" => go!(1, g::density_boost_factor(x[0]), |v, sd| {
            g::density_boost_factor_propagate(s, v, sd, None)
        }),
        "thermal_feedback_power_erg_s" => go!(1, g::thermal_feedback_power_erg_s(x[0]), |v, sd| {
            g::thermal_feedback_power_erg_s_propagate(s, v, sd, None)
        }),
        "black_hole_growth_rate_msun_yr" => {
            go!(1, g::black_hole_growth_rate_msun_yr(x[0]), |v, sd| {
                g::black_hole_growth_rate_msun_yr_propagate(s, v, sd, None)
            })
        }
        _ => panic!("unknown function {name}"),
    }
}

#[test]
fn fixtures_values_and_derivatives() {
    let mut rows = 0;
    for line in DATA.lines() {
        let f: Vec<&str> = line.split('\t').collect();
        assert_eq!(f.len(), 12);
        let x: Vec<f64> = f[1..6]
            .iter()
            .filter(|t| !t.is_empty())
            .map(|t| t.parse().unwrap())
            .collect();
        let want: f64 = f[6].parse().unwrap();
        let (value, grad) = run(f[0], &x);
        validation::note(f[0], value, want, 1e-12);
        assert!(
            close(value, want, 1e-12),
            "{} {x:?}: {value} vs {want}",
            f[0]
        );
        for (i, gi) in grad.iter().enumerate() {
            let d: f64 = f[7 + i].parse().unwrap();
            let scale = want.abs() / x[i].abs();
            assert!(
                (gi - d).abs() <= 1e-8 * d.abs() + 1e-9 * scale,
                "{} d{i}: {gi} vs {d}",
                f[0]
            );
        }
        rows += 1;
    }
    assert_eq!(rows, 26);
}

#[test]
fn eddington_luminosity_of_critical_mass() {
    let mut s = Settings::DEFAULT;
    let (sig, f) = (180.0, 0.2);
    for mu in [1.0, 1.17, 2.0, 2.5] {
        s.electron_mean_molecular_weight = Measured::exact(mu);
        let m = w::momentum_driven_critical_mass_msun_with(&s, sig, f).unwrap();
        let l = accretion::eddington_luminosity_erg_s_with(&s, m).unwrap();
        let k = &s.constants;
        let v = sig * 1e3;
        let want =
            4.0 * f * k.speed_of_light.value() * v.powi(4) / k.gravitational_constant.value() * 1e7;
        assert!(close(l, want, 1e-9), "mu_e {mu}: {l} vs {want}");
    }
}

#[test]
fn shell_speed_cube_identity() {
    let s = Settings::DEFAULT;
    let (sig, l, fc, fg) = (220.0, 0.7, 0.2, 0.1);
    let v = w::energy_driven_shell_speed_km_s_with(&s, sig, l, fc / fg).unwrap() * 1e3;
    let m = w::momentum_driven_critical_mass_msun_with(&s, sig, fc).unwrap();
    let ledd = accretion::eddington_luminosity_erg_s_with(&s, m).unwrap() / 1e7;
    let big_g = s.constants.gravitational_constant.value();
    let eta = s.radiative_efficiency.value();
    let want = eta * l * big_g * ledd / (6.0 * fg * (sig * 1e3).powi(2));
    assert!(close(v * v * v, want, 1e-9), "{} vs {want}", v * v * v);
}

#[test]
fn rounded_numbers_of_records() {
    let v = w::energy_driven_shell_speed_km_s(200.0, 1.0, 1.0).unwrap();
    assert!(close(v, 925.0, 0.02));
    let u = w::energy_driven_outflow_speed_km_s(200.0, 1.0, 1.0, 5.0 / 3.0).unwrap();
    assert!(close(u, 1230.0, 0.02));
    assert!(close(u / v, 4.0 / 3.0, 1e-12));
    // gamma = 1 gives the shell speed itself.
    assert!(close(
        w::energy_driven_outflow_speed_km_s(200.0, 1.0, 1.0, 1.0).unwrap(),
        v,
        1e-12
    ));
}

#[test]
fn capped_rate_limits() {
    let big = g::capped_bondi_rate_msun_yr(1.0e6, 1.0e-3, 1.0e5, 0.0, 1.0).unwrap();
    assert_eq!(
        big,
        accretion::eddington_accretion_rate_msun_yr(1.0e6).unwrap()
    );
    let a = g::capped_bondi_rate_msun_yr(1.0e6, 1.0e-30, 1.0e5, 1.0e3, 2.0).unwrap();
    let b = g::capped_bondi_rate_msun_yr(1.0e6, 2.0e-30, 1.0e5, 1.0e3, 2.0).unwrap();
    assert!(close(b / a, 2.0, 1e-12));
    let plain =
        accretion::bondi_hoyle_lyttleton_rate_msun_yr(1.0e6, 1.0e-30, 1.0e5, 1.0e3).unwrap();
    assert!(close(a, 2.0 * plain, 1e-12));
}

#[test]
fn rotation_factor_limits() {
    assert_eq!(
        g::rotation_limited_accretion_factor(1.0e6, 1.0e3, 1.0).unwrap(),
        1.0
    );
    let f = g::rotation_limited_accretion_factor(1.0e3, 1.0e5, 2.0).unwrap();
    assert!(close(f, 1.0e-6 / 2.0, 1e-12));
}

#[test]
fn invalid_inputs() {
    out_of_range(
        w::momentum_driven_critical_mass_msun(0.0, 0.1),
        "velocity_dispersion_km_s",
    );
    out_of_range(
        w::momentum_driven_critical_mass_msun(200.0, 0.0),
        "gas_fraction",
    );
    out_of_range(
        w::momentum_driven_critical_mass_msun(200.0, 1.5),
        "gas_fraction",
    );
    out_of_range(
        w::energy_driven_shell_speed_km_s(-1.0, 1.0, 1.0),
        "velocity_dispersion_km_s",
    );
    out_of_range(
        w::energy_driven_shell_speed_km_s(200.0, 0.0, 1.0),
        "eddington_ratio",
    );
    out_of_range(
        w::energy_driven_shell_speed_km_s(200.0, 1.0, f64::NAN),
        "gas_fraction_ratio",
    );
    out_of_range(
        w::energy_driven_outflow_speed_km_s(200.0, 1.0, 1.0, 0.9),
        "adiabatic_index",
    );
    out_of_range(
        w::energy_driven_outflow_speed_km_s(200.0, 1.0, 1.0, 1.7),
        "adiabatic_index",
    );
    out_of_range(
        g::capped_bondi_rate_msun_yr(0.0, 1e-20, 1e5, 0.0, 1.0),
        "mass_msun",
    );
    out_of_range(
        g::capped_bondi_rate_msun_yr(1e6, 1e-20, 1e5, -1.0, 1.0),
        "relative_speed",
    );
    out_of_range(
        g::capped_bondi_rate_msun_yr(1e6, 1e-20, 1e5, 0.0, 0.0),
        "boost_factor",
    );
    out_of_range(
        g::rotation_limited_accretion_factor(0.0, 1.0, 1.0),
        "sound_speed",
    );
    out_of_range(
        g::rotation_limited_accretion_factor(1.0, 0.0, 1.0),
        "rotation_speed",
    );
    out_of_range(
        g::rotation_limited_accretion_factor(1.0, 1.0, 0.0),
        "viscosity_parameter",
    );
}

#[test]
fn settings_change_only_their_functions() {
    let d = Settings::DEFAULT;
    let mut s = d;
    s.set("radiative_efficiency", Measured::exact(0.2)).unwrap();
    let v0 = w::energy_driven_shell_speed_km_s_with(&d, 200.0, 1.0, 1.0).unwrap();
    let v1 = w::energy_driven_shell_speed_km_s_with(&s, 200.0, 1.0, 1.0).unwrap();
    assert!(close(v1 / v0, 2f64.cbrt(), 1e-12));
    assert_eq!(
        w::momentum_driven_critical_mass_msun_with(&d, 200.0, 0.1).unwrap(),
        w::momentum_driven_critical_mass_msun_with(&s, 200.0, 0.1).unwrap()
    );
    assert_eq!(
        g::capped_bondi_rate_msun_yr_with(&d, 1e6, 1e-20, 1e5, 0.0, 1.0).unwrap(),
        g::capped_bondi_rate_msun_yr_with(&s, 1e6, 1e-20, 1e5, 0.0, 1.0).unwrap()
    );
    assert!(s.set("radiative_efficiency", Measured::exact(1.0)).is_err());
    assert!(s.set("radiative_efficiency", Measured::exact(0.0)).is_err());
    s.radiative_efficiency = Measured::exact(1.5);
    out_of_range(
        w::energy_driven_shell_speed_km_s_with(&s, 200.0, 1.0, 1.0),
        "radiative_efficiency",
    );
    let mut t = d;
    t.electron_mean_molecular_weight = Measured::exact(2.0);
    let m0 = w::momentum_driven_critical_mass_msun_with(&d, 200.0, 0.1).unwrap();
    let m1 = w::momentum_driven_critical_mass_msun_with(&t, 200.0, 0.1).unwrap();
    assert!(close(m0 / m1, 2.0, 1e-12));
}

#[test]
fn seam_gives_warning_and_larger_sd() {
    let s = Settings::DEFAULT;
    let r = g::rotation_limited_accretion_factor_u(
        Measured::exact(1.0e5),
        Measured::exact(1.0e5),
        Measured::new(1.0, 0.05).unwrap(),
    )
    .unwrap();
    assert_eq!(r.value, 1.0);
    assert!(r.std_dev > 0.0);
    assert_eq!(r.warning.unwrap().kind, WarningKind::NearLimit);
    // Away from the seam: no warning.
    let r = g::rotation_limited_accretion_factor_u(
        Measured::exact(1.0e4),
        Measured::exact(1.0e5),
        Measured::new(1.0, 0.05).unwrap(),
    )
    .unwrap();
    assert!(r.warning.is_none());
    // The cap: a density 1 % below the crossing, 5 % standard deviation.
    let (m, cs) = (1.0e6, 1.0e5);
    let h = accretion::bondi_hoyle_lyttleton_rate_msun_yr_with(&s, m, 1.0e-20, cs, 0.0).unwrap();
    let e = accretion::eddington_accretion_rate_msun_yr_with(&s, m).unwrap();
    let rho = 1.0e-20 * e / h * 0.99;
    let r = g::capped_bondi_rate_msun_yr_u(
        &s,
        Measured::exact(m),
        Measured::new(rho, 0.05 * rho).unwrap(),
        Measured::exact(cs),
        Measured::exact(0.0),
        Measured::exact(1.0),
    )
    .unwrap();
    assert!(close(r.value, 0.99 * e, 1e-9));
    assert_eq!(r.warning.unwrap().kind, WarningKind::NearLimit);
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

fn monte_carlo(x: [f64; 3], rel: [f64; 3], f: impl Fn(&[f64; 3]) -> f64, sd: f64, seed: u64) {
    let mut rng = Lcg(seed);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let y = [
            x[0] * (1.0 + rel[0] * rng.normal()),
            x[1] * (1.0 + rel[1] * rng.normal()),
            x[2] * (1.0 + rel[2] * rng.normal()),
        ];
        let v = f(&y);
        s1 += v;
        s2 += v * v;
    }
    let mean = s1 / f64::from(n);
    let var = s2 / f64::from(n) - mean * mean;
    assert!(close(var.sqrt(), sd, 0.04), "mc {} vs {sd}", var.sqrt());
}

#[test]
fn monte_carlo_winds() {
    let s = Settings::DEFAULT;
    let x = [200.0, 1.0, 1.0];
    let rel = [0.05, 0.1, 0.08];
    let sd = [x[0] * rel[0], x[1] * rel[1], x[2] * rel[2]];
    let p = w::energy_driven_shell_speed_km_s_propagate(&s, &x, &sd, None).unwrap();
    monte_carlo(
        x,
        rel,
        |y| w::energy_driven_shell_speed_km_s(y[0], y[1], y[2]).unwrap(),
        p.output.std_dev,
        7,
    );
}

#[test]
fn monte_carlo_subgrid() {
    let s = Settings::DEFAULT;
    // Bondi branch, away from the cap: inputs mass, density, boost.
    let x = [1.0e6, 1.0e-20, 5.0];
    let rel = [0.05, 0.1, 0.08];
    let vals = [x[0], x[1], 1.0e5, 1.0e4, x[2]];
    let sds = [x[0] * rel[0], x[1] * rel[1], 0.0, 0.0, x[2] * rel[2]];
    let p = g::capped_bondi_rate_msun_yr_propagate(&s, &vals, &sds, None).unwrap();
    monte_carlo(
        x,
        rel,
        |y| g::capped_bondi_rate_msun_yr(y[0], y[1], 1.0e5, 1.0e4, y[2]).unwrap(),
        p.output.std_dev,
        11,
    );
}

// ---------------------------------------------------------------------------------------------------
// d, g, h: density boost, thermal feedback power, growth rate

#[test]
fn density_boost_is_one_at_and_below_threshold() {
    for n in [1e-6, 0.01, 0.0999, 0.1] {
        assert_eq!(g::density_boost_factor(n).unwrap(), 1.0, "n = {n}");
    }
    assert!(close(g::density_boost_factor(1.0).unwrap(), 100.0, 1e-12));
    assert!(close(g::density_boost_factor(0.2).unwrap(), 4.0, 1e-12));
}

#[test]
fn density_boost_is_continuous_at_the_threshold() {
    let below = g::density_boost_factor(0.1 * (1.0 - 1e-12)).unwrap();
    let above = g::density_boost_factor(0.1 * (1.0 + 1e-12)).unwrap();
    assert!(close(below, 1.0, 1e-9) && close(above, 1.0, 1e-9));
}

#[test]
fn density_boost_seam_warns_near_threshold() {
    let s = Settings::DEFAULT;
    let near = g::density_boost_factor_u(&s, Measured::new(0.1, 0.01).unwrap()).unwrap();
    assert_eq!(near.value, 1.0);
    assert_eq!(near.warning.unwrap().kind, WarningKind::NearLimit);
    // The larger of the two standard deviations: the branch above has slope 2 n / n*^2 = 20 per cm^-3.
    assert!(close(near.std_dev, 0.2, 1e-9));
    let far = g::density_boost_factor_u(&s, Measured::new(5.0, 0.01).unwrap()).unwrap();
    assert!(far.warning.is_none());
}

#[test]
fn feedback_power_and_growth_share_the_accretion_rate() {
    let c = Settings::DEFAULT.constants.speed_of_light.value();
    let msun = Settings::DEFAULT.constants.solar_mass().value();
    let year = Settings::DEFAULT.constants.julian_year.value();
    for mdot in [0.0, 1e-3, 1.0, 250.0] {
        let p = g::thermal_feedback_power_erg_s(mdot).unwrap();
        let gr = g::black_hole_growth_rate_msun_yr(mdot).unwrap();
        // g + h c^2 never exceeds Mdot c^2 (both in erg/s).
        let total = mdot * msun / year * c * c * 1e7;
        assert!(p + gr * msun / year * c * c * 1e7 <= total * (1.0 + 1e-12));
        assert!(close(gr, 0.9 * mdot, 1e-12));
    }
    assert_eq!(g::thermal_feedback_power_erg_s(0.0).unwrap(), 0.0);
}

#[test]
fn named_feedback_sets_give_the_ratio_of_their_products() {
    let mut a = Settings::DEFAULT;
    let mut b = Settings::DEFAULT;
    a.set_named("thermal_feedback", "bs09_feedback").unwrap();
    b.set_named("thermal_feedback", "sdh05_feedback").unwrap();
    let pa = g::thermal_feedback_power_erg_s_with(&a, 3.0).unwrap();
    let pb = g::thermal_feedback_power_erg_s_with(&b, 3.0).unwrap();
    assert!(close(pa / pb, (0.15 * 0.1) / (0.05 * 0.1), 1e-12));
    assert!(a.set_named("thermal_feedback", "bs09_boost").is_err());
    assert!(a.set_named("density_boost", "nope").is_err());
}

#[test]
fn named_boost_sets_and_changed_settings_change_only_their_functions() {
    let d = Settings::DEFAULT;
    let mut s = d;
    s.set_named("density_boost", "dubois12_boost").unwrap();
    assert_eq!(
        g::density_boost_factor_with(&s, 2.0).unwrap(),
        g::density_boost_factor_with(&d, 2.0).unwrap()
    );
    s.set("density_boost.slope", Measured::exact(1.0)).unwrap();
    assert!(close(
        g::density_boost_factor_with(&s, 2.0).unwrap(),
        20.0,
        1e-12
    ));
    assert_eq!(
        g::thermal_feedback_power_erg_s_with(&s, 1.0).unwrap(),
        g::thermal_feedback_power_erg_s_with(&d, 1.0).unwrap()
    );
    let mut t = d;
    t.set(
        "thermal_feedback.radiative_efficiency",
        Measured::exact(0.2),
    )
    .unwrap();
    assert!(close(
        g::black_hole_growth_rate_msun_yr_with(&t, 1.0).unwrap(),
        0.8,
        1e-12
    ));
    assert_eq!(
        g::density_boost_factor_with(&t, 2.0).unwrap(),
        g::density_boost_factor_with(&d, 2.0).unwrap()
    );
    assert!(
        t.set(
            "thermal_feedback.radiative_efficiency",
            Measured::exact(1.0)
        )
        .is_err()
    );
    assert!(
        t.set("thermal_feedback.coupling_efficiency", Measured::exact(1.0))
            .is_ok()
    );
    assert!(
        t.set("thermal_feedback.coupling_efficiency", Measured::exact(1.5))
            .is_err()
    );
    assert!(
        t.set("density_boost.threshold_density_cm3", Measured::exact(0.0))
            .is_err()
    );
    assert!(t.set("density_boost.slope", Measured::exact(-1.0)).is_err());
}

#[test]
fn invalid_inputs_of_boost_power_and_growth() {
    out_of_range(g::density_boost_factor(0.0), "hydrogen_density_cm3");
    out_of_range(g::density_boost_factor(-1.0), "hydrogen_density_cm3");
    out_of_range(g::density_boost_factor(f64::NAN), "hydrogen_density_cm3");
    out_of_range(
        g::thermal_feedback_power_erg_s(-1.0),
        "accretion_rate_msun_yr",
    );
    out_of_range(
        g::black_hole_growth_rate_msun_yr(-1.0),
        "accretion_rate_msun_yr",
    );
    let mut s = Settings::DEFAULT;
    s.density_boost.slope = Measured::exact(-1.0);
    out_of_range(g::density_boost_factor_with(&s, 1.0), "density_boost");
    let mut s = Settings::DEFAULT;
    s.thermal_feedback.radiative_efficiency = Measured::exact(1.0);
    out_of_range(
        g::thermal_feedback_power_erg_s_with(&s, 1.0),
        "thermal_feedback",
    );
    out_of_range(
        g::black_hole_growth_rate_msun_yr_with(&s, 1.0),
        "thermal_feedback",
    );
}

#[test]
fn monte_carlo_feedback() {
    let s = Settings::DEFAULT;
    let (x, rel) = (2.0, 0.1);
    let p = g::thermal_feedback_power_erg_s_propagate(&s, &[x], &[x * rel], None).unwrap();
    let mut rng = Lcg(23);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let v = g::thermal_feedback_power_erg_s(x * (1.0 + rel * rng.normal())).unwrap();
        s1 += v;
        s2 += v * v;
    }
    let mean = s1 / f64::from(n);
    let sd = (s2 / f64::from(n) - mean * mean).sqrt();
    assert!(
        close(sd, p.output.std_dev, 0.04),
        "mc {sd} vs {}",
        p.output.std_dev
    );
}
