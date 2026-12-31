//! Tests of `accretion`: fixtures from tools/oracle/accretion.py, identities, invalid inputs, warnings,
//! settings and a Monte Carlo check with a fixed seed.

#![expect(
    clippy::float_cmp,
    reason = "fixture identities and zero uncertainty are compared exactly; computed results use tolerances"
)]

use ricemath_blackhole::accretion as a;
use ricemath_blackhole::{Error, Measured, Settings, UncertainError, WarningKind, exact};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/accretion.tsv");

fn num(text: &str) -> f64 {
    match text {
        "inf" => f64::INFINITY,
        "-inf" => f64::NEG_INFINITY,
        _ => text.parse().unwrap(),
    }
}

fn close(got: f64, want: f64, rel: f64) -> bool {
    got == want || (got - want).abs() <= rel * want.abs()
}

fn arr<const N: usize>(x: &[f64; 4]) -> [f64; N] {
    let mut out = [0.0; N];
    out.copy_from_slice(&x[..N]);
    out
}

/// The plain value and the result of the `_propagate` form.
fn run(name: &str, x: &[f64; 4], sd: &[f64; 4]) -> (f64, Result<(f64, Vec<f64>), UncertainError>) {
    let s = &Settings::DEFAULT;
    macro_rules! go {
        ($n:literal, $plain:expr, $prop:expr) => {{
            let p = $prop(s, &arr::<$n>(x), &arr::<$n>(sd), None);
            (
                $plain.unwrap(),
                p.map(|p| (p.output.value, p.gradient.to_vec())),
            )
        }};
    }
    match name {
        "eddington_luminosity_erg_s" => go!(
            1,
            a::eddington_luminosity_erg_s(x[0]),
            a::eddington_luminosity_erg_s_propagate
        ),
        "eddington_accretion_rate_msun_yr" => go!(
            1,
            a::eddington_accretion_rate_msun_yr(x[0]),
            a::eddington_accretion_rate_msun_yr_propagate
        ),
        "thin_disc_flux" => go!(
            4,
            a::thin_disc_flux(x[0], x[1], x[2], x[3]),
            a::thin_disc_flux_propagate
        ),
        "thin_disc_temperature" => go!(
            4,
            a::thin_disc_temperature(x[0], x[1], x[2], x[3]),
            a::thin_disc_temperature_propagate
        ),
        "disc_viscous_time_yr" => go!(
            4,
            a::disc_viscous_time_yr(x[0], x[1], x[2], x[3]),
            a::disc_viscous_time_yr_propagate
        ),
        "toomre_q_gas" => go!(
            3,
            a::toomre_q_gas(x[0], x[1], x[2]),
            a::toomre_q_gas_propagate
        ),
        "bondi_radius" => go!(2, a::bondi_radius(x[0], x[1]), a::bondi_radius_propagate),
        "bondi_eigenvalue" => {
            let p = a::bondi_eigenvalue_propagate(&[x[0]], &[sd[0]], None);
            (
                a::bondi_eigenvalue(x[0]).unwrap(),
                p.map(|p| (p.output.value, p.gradient.to_vec())),
            )
        }
        "bondi_accretion_rate_msun_yr" => go!(
            4,
            a::bondi_accretion_rate_msun_yr(x[0], x[1], x[2], x[3]),
            a::bondi_accretion_rate_msun_yr_propagate
        ),
        "bondi_hoyle_lyttleton_rate_msun_yr" => go!(
            4,
            a::bondi_hoyle_lyttleton_rate_msun_yr(x[0], x[1], x[2], x[3]),
            a::bondi_hoyle_lyttleton_rate_msun_yr_propagate
        ),
        _ => panic!("unknown function {name}"),
    }
}

#[test]
fn fixtures_agree_with_the_oracle() {
    let mut count = 0;
    for line in DATA.lines().skip(1) {
        let c: Vec<&str> = line.split('\t').collect();
        let mut x = [0.0; 4];
        let mut want = [0.0; 4];
        let mut used = 0;
        for i in 0..4 {
            if !c[1 + i].is_empty() {
                x[i] = num(c[1 + i]);
                want[i] = num(c[6 + i]);
                used += 1;
            }
        }
        let value = num(c[5]);
        let (plain, exact_sd) = run(c[0], &x, &[0.0; 4]);
        validation::note(c[0], plain, value, 1e-11);
        assert!(
            close(plain, value, 1e-11),
            "{line}: value {plain} vs {value}"
        );
        let (pv, gradient) = exact_sd.unwrap();
        assert_eq!(pv, plain, "{line}: propagate value bits");
        for i in 0..used {
            if want[i].is_finite() {
                // A tiny derivative next to the others is a rounding zero of the reference.
                let ok = close(gradient[i], want[i], 1e-8)
                    || (gradient[i].abs() <= 1e-12 * plain.abs().max(1e-300)
                        && want[i].abs() <= 1e-12 * plain.abs().max(1e-300));
                assert!(ok, "{line}: d{i} {} vs {}", gradient[i], want[i]);
            } else {
                assert_eq!(
                    gradient[i], 0.0,
                    "{line}: infinite derivative is reported as 0"
                );
                let mut sd = [0.0; 4];
                sd[i] = 1e-6 * x[i].abs().max(1e-3);
                let (_, r) = run(c[0], &x, &sd);
                assert!(
                    matches!(r, Err(UncertainError::Unavailable(_))),
                    "{line}: d{i} must be unavailable"
                );
            }
        }
        count += 1;
    }
    assert!(count > 300);
}

fn gm_of(s: &Settings, m: f64) -> f64 {
    s.constants.solar_mass_parameter.value() * m
}

#[test]
fn eddington_luminosity_of_one_solar_mass() {
    let l = a::eddington_luminosity_erg_s(1.0).unwrap();
    assert!(l > 1.25e38 && l < 1.27e38, "{l}");
}

#[test]
fn rate_times_efficiency_times_c2_is_the_luminosity() {
    let s = Settings::DEFAULT;
    let k = &s.constants;
    for m in [1.0, 10.0, 1e8] {
        let rate = a::eddington_accretion_rate_msun_yr(m).unwrap();
        let watt = rate * k.solar_mass().value() / k.julian_year.value()
            * s.eddington_rate_efficiency.value()
            * k.speed_of_light.value().powi(2);
        let l = a::eddington_luminosity_erg_s(m).unwrap();
        assert!(close(watt * 1e7, l, 1e-12), "{m}");
    }
}

#[test]
fn flux_integral_is_gm_mdot_over_two_rin() {
    let s = Settings::DEFAULT;
    let k = &s.constants;
    let (m, mdot, rin) = (10.0, 1e-8, 6.0);
    let gm = gm_of(&s, m);
    let rg = gm / k.speed_of_light.value().powi(2);
    // r = rin / t^2 maps (rin, infinity) to t in (1, 0); the integrand is a polynomial in t.
    let f = |t: f64| {
        if t == 0.0 {
            return 0.0;
        }
        let r = rin / (t * t);
        let flux = a::thin_disc_flux(m, mdot, r, rin).unwrap();
        4.0 * core::f64::consts::PI * rg * rg * r * flux * 2.0 * rin / (t * t * t)
    };
    let n = 2000;
    let h = 1.0 / f64::from(n);
    let mut sum = f(0.0) + f(1.0);
    for i in 1..n {
        sum += f(f64::from(i) * h) * if i % 2 == 1 { 4.0 } else { 2.0 };
    }
    let integral = sum * h / 3.0;
    let mdot_kg = mdot * k.solar_mass().value() / k.julian_year.value();
    let want = gm * mdot_kg / (2.0 * rin * rg);
    assert!(close(integral, want, 1e-9), "{integral} {want}");
}

#[test]
fn temperature_peaks_at_49_36_of_the_inner_radius() {
    let s = Settings::DEFAULT;
    let k = &s.constants;
    let (m, mdot, rin) = (10.0, 1e-8, 6.0);
    let peak = exact::fraction(49, 36).unwrap() * rin;
    let t = a::thin_disc_temperature(m, mdot, peak, rin).unwrap();
    for d in [0.97, 0.99, 1.01, 1.03] {
        assert!(a::thin_disc_temperature(m, mdot, peak * d, rin).unwrap() < t);
    }
    let gm = gm_of(&s, m);
    let rg = gm / k.speed_of_light.value().powi(2);
    let mdot_kg = mdot * k.solar_mass().value() / k.julian_year.value();
    let base = 3.0 * gm * mdot_kg / (8.0 * core::f64::consts::PI * (rin * rg).powi(3));
    let want = 6.0_f64.powi(6) / 7.0_f64.powi(7) * base;
    assert!(close(
        t.powi(4) * k.stefan_boltzmann_constant.value(),
        want,
        1e-12
    ));
}

#[test]
fn flux_and_temperature_are_zero_at_the_inner_radius() {
    assert_eq!(a::thin_disc_flux(10.0, 1e-8, 6.0, 6.0).unwrap(), 0.0);
    assert_eq!(a::thin_disc_temperature(10.0, 1e-8, 6.0, 6.0).unwrap(), 0.0);
    assert_eq!(a::thin_disc_temperature(10.0, 0.0, 9.0, 6.0).unwrap(), 0.0);
}

#[test]
fn viscous_time_with_ones_is_the_kepler_period_over_two_pi() {
    let s = Settings::DEFAULT;
    let k = &s.constants;
    for (m, r) in [(1.0, 3.0), (10.0, 100.0), (1e7, 1e4)] {
        let t = a::disc_viscous_time_yr(m, r, 1.0, 1.0).unwrap();
        let gm = gm_of(&s, m);
        let big_r = r * gm / k.speed_of_light.value().powi(2);
        let period =
            2.0 * core::f64::consts::PI * (big_r.powi(3) / gm).sqrt() / k.julian_year.value();
        assert!(close(2.0 * core::f64::consts::PI * t, period, 1e-12));
        // aspect_ratio 1 is the thermal time 1 / (alpha Omega).
        let th = a::disc_viscous_time_yr(m, r, 0.1, 1.0).unwrap();
        assert!(close(th, 10.0 * t, 1e-12));
    }
}

#[test]
fn eigenvalue_known_values_and_continuity() {
    let e = a::bondi_eigenvalue;
    assert!(close(e(1.0).unwrap(), 1.5_f64.exp() / 4.0, 1e-14));
    assert!(close(
        e(exact::fraction(7, 5).unwrap()).unwrap(),
        5.0 / 8.0,
        1e-13
    ));
    assert!(close(e(1.5).unwrap(), 0.5, 1e-13));
    assert_eq!(e(exact::fraction(5, 3).unwrap()).unwrap(), 0.25);
    assert!(close(e(1.0 + 2.0 / 3.0 - 1e-9).unwrap(), 0.25, 1e-7));
    let step = e(1.0 + 1e-8).unwrap() / e(1.0).unwrap() - 1.0;
    assert!(step.abs() < 2e-8, "{step}");
    // the seam between the series and the closed form
    let lo = e(1.009_999_999_9).unwrap();
    let hi = e(1.010_000_000_1).unwrap();
    assert!((hi / lo - 1.0).abs() < 3e-10, "{}", hi / lo - 1.0);
    // the derivative at gamma = 1 is -(9/8) lambda
    let p = a::bondi_eigenvalue_propagate(&[1.0], &[0.0], None).unwrap();
    assert!(close(
        p.gradient[0],
        -9.0 / 8.0 * 1.5_f64.exp() / 4.0,
        1e-13
    ));
}

#[test]
fn bondi_over_hoyle_lyttleton_is_the_eigenvalue() {
    for g in [1.0, 1.2, 1.4, 1.5, 1.6] {
        let i = a::bondi_accretion_rate_msun_yr(1e6, 1e-20, 1e5, g).unwrap();
        let j = a::bondi_hoyle_lyttleton_rate_msun_yr(1e6, 1e-20, 1e5, 0.0).unwrap();
        assert!(close(i / j, a::bondi_eigenvalue(g).unwrap(), 1e-12), "{g}");
    }
}

#[test]
fn a_changed_setting_changes_only_its_results() {
    let d = Settings::DEFAULT;
    let l0 = a::eddington_luminosity_erg_s(5.0).unwrap();
    let b0 = a::eddington_accretion_rate_msun_yr(5.0).unwrap();
    let r0 = a::bondi_radius(5.0, 1e5).unwrap();
    let j0 = a::bondi_hoyle_lyttleton_rate_msun_yr(5.0, 1e-20, 1e5, 1e5).unwrap();
    let f0 = a::thin_disc_flux(5.0, 1e-8, 20.0, 6.0).unwrap();

    let mut s = d;
    s.set("electron_mean_molecular_weight", Measured::exact(2.0))
        .unwrap();
    assert!(close(
        a::eddington_luminosity_erg_s_with(&s, 5.0).unwrap(),
        2.0 * l0,
        1e-14
    ));
    assert!(close(
        a::eddington_accretion_rate_msun_yr_with(&s, 5.0).unwrap(),
        2.0 * b0,
        1e-14
    ));
    assert_eq!(a::bondi_radius_with(&s, 5.0, 1e5).unwrap(), r0);

    let mut s = d;
    s.set("eddington_rate_efficiency", Measured::exact(1.0))
        .unwrap();
    assert!(close(
        a::eddington_accretion_rate_msun_yr_with(&s, 5.0).unwrap(),
        b0 / 10.0,
        1e-14
    ));
    assert_eq!(a::eddington_luminosity_erg_s_with(&s, 5.0).unwrap(), l0);

    let mut s = d;
    s.set("bondi_radius_factor", Measured::exact(2.0)).unwrap();
    assert_eq!(a::bondi_radius_with(&s, 5.0, 1e5).unwrap(), 2.0 * r0);
    assert_eq!(
        a::eddington_accretion_rate_msun_yr_with(&s, 5.0).unwrap(),
        b0
    );

    let mut s = d;
    s.set("bondi_hoyle_factor", Measured::exact(2.0)).unwrap();
    assert!(close(
        a::bondi_hoyle_lyttleton_rate_msun_yr_with(&s, 5.0, 1e-20, 1e5, 1e5).unwrap(),
        j0 / 2.0,
        1e-14
    ));
    assert_eq!(
        a::thin_disc_flux_with(&s, 5.0, 1e-8, 20.0, 6.0).unwrap(),
        f0
    );
}

#[test]
fn settings_have_ranges_and_defaults() {
    let mut s = Settings::DEFAULT;
    assert_eq!(s.get("eddington_rate_efficiency").unwrap().value(), 0.1);
    assert_eq!(s.get("bondi_hoyle_factor").unwrap().value(), 4.0);
    assert!(
        s.set("electron_mean_molecular_weight", Measured::exact(0.9))
            .is_err()
    );
    assert!(
        s.set("electron_mean_molecular_weight", Measured::exact(2.6))
            .is_err()
    );
    assert!(
        s.set("eddington_rate_efficiency", Measured::exact(0.0))
            .is_err()
    );
    assert!(
        s.set("eddington_rate_efficiency", Measured::exact(1.1))
            .is_err()
    );
    assert!(s.set("bondi_radius_factor", Measured::exact(2.1)).is_err());
    assert!(s.set("bondi_hoyle_factor", Measured::exact(4.5)).is_err());
    // a bad value written into a public field is an error of the function
    s.bondi_hoyle_factor = Measured::exact(5.0);
    assert!(a::bondi_hoyle_lyttleton_rate_msun_yr_with(&s, 1.0, 1e-20, 1e5, 0.0).is_err());
}

fn bad(r: Result<f64, Error>, name: &'static str) {
    assert_eq!(r, Err(Error::OutOfRange { argument: name }), "{name}");
}

#[test]
fn invalid_inputs_are_errors() {
    bad(a::eddington_luminosity_erg_s(0.0), "mass_msun");
    bad(a::eddington_luminosity_erg_s(f64::NAN), "mass_msun");
    bad(a::eddington_accretion_rate_msun_yr(-1.0), "mass_msun");
    bad(a::thin_disc_flux(0.0, 1.0, 10.0, 6.0), "mass_msun");
    bad(
        a::thin_disc_flux(1.0, -1.0, 10.0, 6.0),
        "accretion_rate_msun_yr",
    );
    bad(a::thin_disc_flux(1.0, 1.0, 10.0, 0.5), "inner_radius_rg");
    bad(a::thin_disc_flux(1.0, 1.0, 5.0, 6.0), "radius_rg");
    bad(a::thin_disc_temperature(1.0, 1.0, 5.0, 6.0), "radius_rg");
    bad(
        a::thin_disc_temperature(1.0, 1.0, 10.0, 0.5),
        "inner_radius_rg",
    );
    bad(
        a::thin_disc_temperature(1.0, -1.0, 10.0, 6.0),
        "accretion_rate_msun_yr",
    );
    bad(a::disc_viscous_time_yr(0.0, 10.0, 0.1, 0.1), "mass_msun");
    bad(a::disc_viscous_time_yr(1.0, 0.0, 0.1, 0.1), "radius_rg");
    bad(
        a::disc_viscous_time_yr(1.0, 10.0, 0.0, 0.1),
        "viscosity_alpha",
    );
    bad(
        a::disc_viscous_time_yr(1.0, 10.0, 1.1, 0.1),
        "viscosity_alpha",
    );
    bad(a::disc_viscous_time_yr(1.0, 10.0, 0.1, 0.0), "aspect_ratio");
    bad(a::disc_viscous_time_yr(1.0, 10.0, 0.1, 1.5), "aspect_ratio");
    bad(a::toomre_q_gas(0.0, 1.0, 1.0), "sound_speed");
    bad(a::toomre_q_gas(1.0, 0.0, 1.0), "epicyclic_frequency");
    bad(a::toomre_q_gas(1.0, 1.0, -1.0), "surface_density");
    bad(a::bondi_radius(0.0, 1.0), "mass_msun");
    bad(a::bondi_radius(1.0, 0.0), "sound_speed");
    bad(a::bondi_eigenvalue(0.99), "adiabatic_index");
    bad(a::bondi_eigenvalue(1.67), "adiabatic_index");
    bad(a::bondi_eigenvalue(f64::NAN), "adiabatic_index");
    bad(
        a::bondi_accretion_rate_msun_yr(0.0, 1.0, 1.0, 1.4),
        "mass_msun",
    );
    bad(
        a::bondi_accretion_rate_msun_yr(1.0, 0.0, 1.0, 1.4),
        "density",
    );
    bad(
        a::bondi_accretion_rate_msun_yr(1.0, 1.0, 0.0, 1.4),
        "sound_speed",
    );
    bad(
        a::bondi_accretion_rate_msun_yr(1.0, 1.0, 1.0, 1.7),
        "adiabatic_index",
    );
    bad(
        a::bondi_hoyle_lyttleton_rate_msun_yr(0.0, 1.0, 1.0, 0.0),
        "mass_msun",
    );
    bad(
        a::bondi_hoyle_lyttleton_rate_msun_yr(1.0, 0.0, 1.0, 0.0),
        "density",
    );
    bad(
        a::bondi_hoyle_lyttleton_rate_msun_yr(1.0, 1.0, 0.0, 0.0),
        "sound_speed",
    );
    bad(
        a::bondi_hoyle_lyttleton_rate_msun_yr(1.0, 1.0, 1.0, -1.0),
        "relative_speed",
    );
}

#[test]
fn warnings_and_unavailable_cases() {
    let s = &Settings::DEFAULT;
    // near the limit of the index
    let u = a::bondi_eigenvalue_u(Measured::new(1.001, 0.01).unwrap()).unwrap();
    assert_eq!(u.warning.unwrap().kind, WarningKind::NearLimit);
    assert_eq!(u.warning.unwrap().input, "adiabatic_index");
    // no warning far from limits
    let u = a::bondi_radius_u(
        s,
        Measured::new(1e6, 1.0).unwrap(),
        Measured::new(1e5, 1.0).unwrap(),
    )
    .unwrap();
    assert!(u.warning.is_none() && u.std_dev > 0.0);
    // exact inputs: standard deviation 0 (the constants of this call have no spread in mu)
    let u = a::bondi_radius_u(s, Measured::exact(1e6), Measured::exact(1e5)).unwrap();
    assert_eq!(u.std_dev, 0.0);
    assert_eq!(u.value, a::bondi_radius(1e6, 1e5).unwrap());
    // no finite derivative
    let top = exact::fraction(5, 3).unwrap();
    assert!(matches!(
        a::bondi_eigenvalue_u(Measured::new(top, 0.01).unwrap()),
        Err(UncertainError::Unavailable(_))
    ));
    assert!(a::bondi_eigenvalue_u(Measured::exact(top)).is_ok());
    assert!(matches!(
        a::thin_disc_temperature_u(
            s,
            Measured::exact(10.0),
            Measured::exact(1e-8),
            Measured::new(6.0, 0.1).unwrap(),
            Measured::exact(6.0)
        ),
        Err(UncertainError::Unavailable(_))
    ));
    // a bad correlation matrix is refused
    let r = [[1.0, 0.5], [0.4, 1.0]];
    assert!(matches!(
        a::bondi_radius_propagate(s, &[1e6, 1e5], &[1.0, 1.0], Some(&r)),
        Err(UncertainError::BadCorrelation { .. })
    ));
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
        let (u, v) = (self.uniform(), self.uniform());
        (-2.0 * u.ln()).sqrt() * (2.0 * core::f64::consts::PI * v).cos()
    }
}

fn std_dev_of(values: &[f64]) -> f64 {
    let n = len_f64(values.len());
    let mean = values.iter().sum::<f64>() / n;
    (values.iter().map(|v| (v - mean).powi(2)).sum::<f64>() / (n - 1.0)).sqrt()
}

#[test]
fn monte_carlo_agrees_with_the_propagated_deviation() {
    let mut s = Settings::DEFAULT;
    s.constants.gravitational_constant =
        Measured::exact(s.constants.gravitational_constant.value());
    let mut rng = Lcg(20_261_224);
    let n = 20000;
    let rho = 0.6_f64;
    let (m0, mdot0, r0, rin) = (10.0, 1e-8, 20.0, 6.0);
    let (sm, smdot, sr) = (0.2, 2e-10, 0.4);
    let (mut flux, mut visc, mut bondi) = (vec![], vec![], vec![]);
    for _ in 0..n {
        let (z1, z2, z3) = (rng.normal(), rng.normal(), rng.normal());
        let m = m0 + sm * z1;
        let mdot = mdot0 + smdot * (rho * z1 + (1.0 - rho * rho).sqrt() * z2);
        let r = r0 + sr * z3;
        flux.push(a::thin_disc_flux(m, mdot, r, rin).unwrap());
        visc.push(a::disc_viscous_time_yr(m, r, 0.1, 0.1).unwrap());
        bondi.push(a::bondi_radius(m, 1e5 * (1.0 + 0.01 * z3)).unwrap());
    }
    let corr = [
        [1.0, rho, 0.0, 0.0],
        [rho, 1.0, 0.0, 0.0],
        [0.0, 0.0, 1.0, 0.0],
        [0.0, 0.0, 0.0, 1.0],
    ];
    let p = a::thin_disc_flux_propagate(
        &s,
        &[m0, mdot0, r0, rin],
        &[sm, smdot, sr, 0.0],
        Some(&corr),
    )
    .unwrap();
    let mc = std_dev_of(&flux);
    assert!(
        close(mc, p.output.std_dev, 0.03),
        "{mc} {}",
        p.output.std_dev
    );
    let p = a::disc_viscous_time_yr_propagate(&s, &[m0, r0, 0.1, 0.1], &[sm, sr, 0.0, 0.0], None)
        .unwrap();
    // m and r share no draw in the viscous sample except z1 and z3: independent
    let mc = std_dev_of(&visc);
    assert!(
        close(mc, p.output.std_dev, 0.03),
        "{mc} {}",
        p.output.std_dev
    );
    let _ = bondi;
}

/// A length as an exact `f64`.
fn len_f64(n: usize) -> f64 {
    f64::from(u32::try_from(n).unwrap_or(u32::MAX))
}
