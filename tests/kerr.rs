//! Tests of `kerr`: fixtures from tools/oracle/kerr.py, identities, invalid inputs, warnings and a
//! Monte Carlo check with a fixed seed.

use ricemath_blackhole::{Error, Measured, Settings, UncertainError, WarningKind, kerr};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/kerr.tsv");

fn num(text: &str) -> f64 {
    match text {
        "inf" => f64::INFINITY,
        "-inf" => f64::NEG_INFINITY,
        _ => text.parse().unwrap(),
    }
}

fn close(got: f64, want: f64, rel: f64) -> bool {
    got.partial_cmp(&want) == Some(core::cmp::Ordering::Equal)
        || (got - want).abs() <= rel * want.abs()
}

type Prop = Result<ricemath_blackhole::Propagated<f64, 3>, UncertainError>;

fn lift1(p: Result<ricemath_blackhole::Propagated<f64, 1>, UncertainError>) -> Prop {
    p.map(|p| ricemath_blackhole::Propagated {
        output: p.output,
        gradient: [p.gradient[0], 0.0, 0.0],
    })
}

fn lift2(p: Result<ricemath_blackhole::Propagated<f64, 2>, UncertainError>) -> Prop {
    p.map(|p| ricemath_blackhole::Propagated {
        output: p.output,
        gradient: [p.gradient[0], p.gradient[1], 0.0],
    })
}

fn run(name: &str, x: &[f64; 3], sd: f64) -> (f64, Prop) {
    let s = &Settings::DEFAULT;
    let z1 = [sd; 1];
    let z2 = [sd; 2];
    let z3 = [sd; 3];
    match name {
        "gravitational_radius" => (
            kerr::gravitational_radius(x[0]).unwrap(),
            lift1(kerr::gravitational_radius_propagate(s, &[x[0]], &z1, None)),
        ),
        "horizon_radius_rg" => (
            kerr::horizon_radius_rg(x[0]).unwrap(),
            lift1(kerr::horizon_radius_rg_propagate(&[x[0]], &z1, None)),
        ),
        "isco_radius_rg" => (
            kerr::isco_radius_rg(x[0]).unwrap(),
            lift1(kerr::isco_radius_rg_propagate(&[x[0]], &z1, None)),
        ),
        "photon_orbit_radius_rg" => (
            kerr::photon_orbit_radius_rg(x[0]).unwrap(),
            lift1(kerr::photon_orbit_radius_rg_propagate(&[x[0]], &z1, None)),
        ),
        "isco_efficiency" => (
            kerr::isco_efficiency(x[0]).unwrap(),
            lift1(kerr::isco_efficiency_propagate(&[x[0]], &z1, None)),
        ),
        "spin_from_isco_efficiency" => (
            kerr::spin_from_isco_efficiency(x[0]).unwrap(),
            lift1(kerr::spin_from_isco_efficiency_propagate(
                &[x[0]],
                &z1,
                None,
            )),
        ),
        "orbit_specific_energy" => (
            kerr::orbit_specific_energy(x[0], x[1]).unwrap(),
            lift2(kerr::orbit_specific_energy_propagate(
                &[x[0], x[1]],
                &z2,
                None,
            )),
        ),
        "orbital_frequency_hz" => (
            kerr::orbital_frequency_hz(x[0], x[1], x[2]).unwrap(),
            kerr::orbital_frequency_hz_propagate(s, x, &z3, None),
        ),
        "radial_epicyclic_frequency_hz" => (
            kerr::radial_epicyclic_frequency_hz(x[0], x[1], x[2]).unwrap(),
            kerr::radial_epicyclic_frequency_hz_propagate(s, x, &z3, None),
        ),
        "vertical_epicyclic_frequency_hz" => (
            kerr::vertical_epicyclic_frequency_hz(x[0], x[1], x[2]).unwrap(),
            kerr::vertical_epicyclic_frequency_hz_propagate(s, x, &z3, None),
        ),
        _ => panic!("unknown function {name}"),
    }
}

#[test]
fn fixtures_agree_with_the_oracle() {
    let mut count = 0;
    for line in DATA.lines().skip(1) {
        let c: Vec<&str> = line.split('\t').collect();
        let inputs: Vec<f64> = c[1..4]
            .iter()
            .filter(|t| !t.is_empty())
            .map(|t| num(t))
            .collect();
        let mut x = [0.0; 3];
        x[..inputs.len()].copy_from_slice(&inputs);
        let (value, prop) = run(c[0], &x, 0.0);
        let dtol = if c[0] == "radial_epicyclic_frequency_hz" && x[1] >= 0.99 {
            1e-5
        } else {
            1e-9
        };
        // Close to the ISCO the radial epicyclic frequency loses digits under the root.
        let tol: f64 = match c[0] {
            "isco_radius_rg" => 1e-14,
            "radial_epicyclic_frequency_hz" if x[1] >= 0.99 => 1e-6,
            "radial_epicyclic_frequency_hz" => 1e-9,
            _ => 1e-12,
        };
        // The spin from an efficiency near spin 0 has an absolute error of a few 1e-16 (cancellation).
        let slack = if c[0] == "spin_from_isco_efficiency" {
            1e-15
        } else {
            0.0
        };
        validation::note(
            c[0],
            value,
            num(c[4]),
            tol.max(slack / num(c[4]).abs().max(1e-300)),
        );
        assert!(
            close(value, num(c[4]), tol) || (value - num(c[4])).abs() < slack,
            "{line}: value {value}"
        );
        for k in 0..inputs.len() {
            let want = num(c[5 + k]);
            if want.is_finite() {
                let got = prop.as_ref().unwrap().gradient[k];
                // Near a stationary point (the energy at the ISCO) the derivative is a difference of terms
                // of the size of the value over the input; allow rounding of that size.
                let slack = 1e-13 * value.abs() / x[k].abs().max(1.0);
                assert!(
                    close(got, want, dtol) || (got - want).abs() < slack,
                    "{line}: derivative {k}: {got}"
                );
            } else {
                assert_eq!(prop.as_ref().unwrap().gradient[k], 0.0);
                assert!(
                    matches!(run(c[0], &x, 1e-6).1, Err(UncertainError::Unavailable(_))),
                    "{line}: infinite derivative must be unavailable"
                );
            }
        }
        count += 1;
    }
    assert!(count > 500);
}

#[test]
fn special_spins() {
    let near = |a: f64, b: f64| (a - b).abs() < 1e-14;
    assert!(near(kerr::horizon_radius_rg(0.0).unwrap(), 2.0));
    assert!(near(kerr::horizon_radius_rg(1.0).unwrap(), 1.0));
    assert!(near(kerr::horizon_radius_rg(-1.0).unwrap(), 1.0));
    assert!(near(kerr::isco_radius_rg(0.0).unwrap(), 6.0));
    assert!(near(kerr::isco_radius_rg(1.0).unwrap(), 1.0));
    assert!(near(kerr::isco_radius_rg(-1.0).unwrap(), 9.0));
    assert!(near(kerr::photon_orbit_radius_rg(0.0).unwrap(), 3.0));
    assert!(near(kerr::photon_orbit_radius_rg(1.0).unwrap(), 1.0));
    assert!(near(kerr::photon_orbit_radius_rg(-1.0).unwrap(), 4.0));
}

fn spins() -> Vec<f64> {
    let mut v = vec![0.0, 0.3, 0.5, 0.9, 0.99, 1.0, -0.3, -0.9, -1.0];
    for e in [1e-3, 1e-6, 1e-9] {
        v.push(e);
        v.push(-e);
    }
    v
}

#[test]
fn isco_is_a_root_and_photon_orbit_is_a_root() {
    for a in spins() {
        let r = kerr::isco_radius_rg(a).unwrap();
        let f = r * r - 6.0 * r + 8.0 * a * r.sqrt() - 3.0 * a * a;
        assert!(f.abs() < 1e-13, "spin {a}: F = {f}");
        let p = kerr::photon_orbit_radius_rg(a).unwrap();
        let g = p.powf(1.5) - 3.0 * p.sqrt() + 2.0 * a;
        assert!(g.abs() < 1e-13, "spin {a}: photon {g}");
    }
}

#[test]
fn energy_and_efficiency() {
    let e6 = kerr::orbit_specific_energy(0.0, 6.0).unwrap();
    assert!((e6 - (8.0_f64 / 9.0).sqrt()).abs() < 1e-14);
    assert!((kerr::orbit_specific_energy(0.0, 4.0).unwrap() - 1.0).abs() < 1e-14);
    // A value above 1 is an unbound orbit, not an error.
    assert!(kerr::orbit_specific_energy(0.0, 3.5).unwrap() > 1.0);
    for a in [-1.0, -0.5, 0.0, 0.5, 0.9, 0.99] {
        let r = kerr::isco_radius_rg(a).unwrap();
        let e = kerr::orbit_specific_energy(a, r).unwrap();
        assert!(
            (1.0 - e - kerr::isco_efficiency(a).unwrap()).abs() < 1e-13,
            "spin {a}"
        );
    }
    let eta = |a| kerr::isco_efficiency(a).unwrap();
    assert!((eta(0.0) - (1.0 - (8.0_f64 / 9.0).sqrt())).abs() < 1e-15);
    assert!((eta(1.0) - (1.0 - (1.0_f64 / 3.0).sqrt())).abs() < 1e-15);
    assert!((eta(-1.0) - (1.0 - (25.0_f64 / 27.0).sqrt())).abs() < 1e-15);
}

#[test]
fn spin_from_efficiency_is_the_inverse() {
    for a in spins() {
        let back = kerr::spin_from_isco_efficiency(kerr::isco_efficiency(a).unwrap()).unwrap();
        assert!(
            (back - a).abs() < 1e-7 * (1.0 + a.abs()) && back.abs() <= 1.0,
            "spin {a}: {back}"
        );
    }
    for a in [-1.0, -0.5, 0.0, 0.5, 0.9] {
        let back = kerr::spin_from_isco_efficiency(kerr::isco_efficiency(a).unwrap()).unwrap();
        assert!((back - a).abs() < 1e-9, "spin {a}: {back}");
    }
}

#[test]
fn frequencies() {
    for a in spins() {
        let r = kerr::isco_radius_rg(a).unwrap();
        assert_eq!(
            kerr::radial_epicyclic_frequency_hz(10.0, a, r).unwrap(),
            0.0
        );
    }
    for r in [4.5, 6.0, 20.0] {
        assert_eq!(
            kerr::orbital_frequency_hz(10.0, 0.0, r).unwrap(),
            kerr::vertical_epicyclic_frequency_hz(10.0, 0.0, r).unwrap()
        );
    }
    for a in [-0.9, 0.0, 0.9] {
        let (g, h, i) = (
            kerr::orbital_frequency_hz(10.0, a, 1e6).unwrap(),
            kerr::radial_epicyclic_frequency_hz(10.0, a, 1e6).unwrap(),
            kerr::vertical_epicyclic_frequency_hz(10.0, a, 1e6).unwrap(),
        );
        assert!((g - h).abs() / g < 1e-5 && (g - i).abs() / g < 1e-5);
    }
    let x = kerr::orbital_frequency_hz(1.0, 0.5, 8.0).unwrap();
    let y = kerr::orbital_frequency_hz(7.5, 0.5, 8.0).unwrap();
    assert!((x - 7.5 * y).abs() / x < 1e-14);
}

#[test]
fn invalid_inputs() {
    let spin = Err(Error::OutOfRange { argument: "spin" });
    let radius = Err(Error::OutOfRange {
        argument: "radius_rg",
    });
    let mass = Err(Error::OutOfRange {
        argument: "mass_msun",
    });
    assert_eq!(kerr::gravitational_radius(0.0), mass);
    assert_eq!(kerr::gravitational_radius(f64::NAN), mass);
    assert_eq!(kerr::horizon_radius_rg(1.01), spin);
    assert_eq!(kerr::isco_radius_rg(-1.01), spin);
    assert_eq!(kerr::photon_orbit_radius_rg(f64::NAN), spin);
    assert_eq!(kerr::isco_efficiency(2.0), spin);
    assert_eq!(kerr::orbit_specific_energy(2.0, 6.0), spin);
    assert_eq!(kerr::orbit_specific_energy(0.0, 3.0), radius);
    assert_eq!(kerr::orbital_frequency_hz(-1.0, 0.0, 6.0), mass);
    assert_eq!(kerr::orbital_frequency_hz(1.0, 0.0, 2.9), radius);
    assert_eq!(kerr::radial_epicyclic_frequency_hz(1.0, 0.0, 5.9), radius);
    assert_eq!(
        kerr::radial_epicyclic_frequency_hz(1.0, 0.0, f64::NAN),
        radius
    );
    assert_eq!(kerr::vertical_epicyclic_frequency_hz(1.0, 0.0, 3.0), radius);
    assert_eq!(
        kerr::spin_from_isco_efficiency(0.5),
        Err(Error::OutOfRange {
            argument: "efficiency"
        })
    );
    assert_eq!(
        kerr::spin_from_isco_efficiency(0.0),
        Err(Error::OutOfRange {
            argument: "efficiency"
        })
    );
}

#[test]
fn warnings_and_unavailable() {
    // Near the limit of the spin: full result with a warning.
    let u = kerr::isco_radius_rg_u(Measured::new(0.99, 0.01).unwrap()).unwrap();
    let w = u.warning.unwrap();
    assert_eq!((w.kind, w.input), (WarningKind::NearLimit, "spin"));
    assert!(
        kerr::isco_radius_rg_u(Measured::new(0.5, 0.01).unwrap())
            .unwrap()
            .warning
            .is_none()
    );
    // Radius near the ISCO.
    let (m, a) = (Measured::exact(10.0), Measured::exact(0.0));
    let u = kerr::radial_epicyclic_frequency_hz_u(
        &Settings::DEFAULT,
        m,
        a,
        Measured::new(6.1, 0.1).unwrap(),
    )
    .unwrap();
    assert_eq!(u.warning.unwrap().input, "radius_rg");
    // Infinite derivative: unavailable when the input has a standard deviation, else a result.
    for f in [
        kerr::isco_radius_rg_u,
        kerr::photon_orbit_radius_rg_u,
        kerr::isco_efficiency_u,
    ] {
        assert!(matches!(
            f(Measured::new(1.0, 0.01).unwrap()),
            Err(UncertainError::Unavailable(_))
        ));
        assert_eq!(f(Measured::exact(1.0)).unwrap().std_dev, 0.0);
    }
    assert!(matches!(
        kerr::horizon_radius_rg_u(Measured::new(-1.0, 0.01).unwrap()),
        Err(UncertainError::Unavailable(_))
    ));
    // At the ISCO the radial epicyclic frequency has an infinite derivative.
    let r = Measured::new(kerr::isco_radius_rg(0.0).unwrap(), 0.01).unwrap();
    assert!(matches!(
        kerr::radial_epicyclic_frequency_hz_u(&Settings::DEFAULT, m, a, r),
        Err(UncertainError::Unavailable(_))
    ));
}

#[test]
fn bad_standard_deviation_and_correlation() {
    let s = &Settings::DEFAULT;
    assert!(matches!(
        kerr::isco_radius_rg_propagate(&[0.5], &[-1.0], None),
        Err(UncertainError::BadStdDev { input: "spin" })
    ));
    let v = [10.0, 0.5, 8.0];
    let sd = [1.0, 0.01, 0.1];
    let bad_diag = [[2.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]];
    let asym = [[1.0, 0.5, 0.0], [0.1, 1.0, 0.0], [0.0, 0.0, 1.0]];
    let not_psd = [[1.0, 0.9, -0.9], [0.9, 1.0, 0.9], [-0.9, 0.9, 1.0]];
    for m in [bad_diag, asym, not_psd] {
        assert!(matches!(
            kerr::orbital_frequency_hz_propagate(s, &v, &sd, Some(&m)),
            Err(UncertainError::BadCorrelation { .. })
        ));
    }
}

/// A small fixed-seed generator (xorshift64*) and a normal deviate (Box-Muller).
struct Rng(u64);

impl Rng {
    fn uniform(&mut self) -> f64 {
        self.0 ^= self.0 >> 12;
        self.0 ^= self.0 << 25;
        self.0 ^= self.0 >> 27;
        let x = self.0.wrapping_mul(0x2545_F491_4F6C_DD1D) >> 11;
        (exact_f64(x) + 0.5) / 9_007_199_254_740_992.0
    }
    fn normal(&mut self) -> f64 {
        (-2.0 * self.uniform().ln()).sqrt() * (2.0 * core::f64::consts::PI * self.uniform()).cos()
    }
}

/// A `u64` below 2^53 as an exact `f64`.
fn exact_f64(x: u64) -> f64 {
    let hi = u32::try_from(x >> 32).unwrap_or(u32::MAX);
    let lo = u32::try_from(x & 0xFFFF_FFFF).unwrap_or(u32::MAX);
    f64::from(hi) * 4_294_967_296.0 + f64::from(lo)
}

/// A length as an exact `f64`.
fn len_f64(n: usize) -> f64 {
    exact_f64(u64::try_from(n).unwrap_or(u64::MAX))
}

#[test]
fn monte_carlo_agrees_with_propagation() {
    let mut rng = Rng(0x9E37_79B9_7F4A_7C15);
    let n = 20_000;
    let sd = |xs: &[f64]| {
        let mean = xs.iter().sum::<f64>() / len_f64(xs.len());
        (xs.iter().map(|x| (x - mean) * (x - mean)).sum::<f64>() / len_f64(xs.len() - 1)).sqrt()
    };
    // ISCO radius: spin 0.5 +/- 0.02.
    let xs: Vec<f64> = (0..n)
        .map(|_| kerr::isco_radius_rg(0.5 + 0.02 * rng.normal()).unwrap())
        .collect();
    let u = kerr::isco_radius_rg_u(Measured::new(0.5, 0.02).unwrap()).unwrap();
    assert!((sd(&xs) / u.std_dev - 1.0).abs() < 0.03);
    // Efficiency of the same spin.
    let xs: Vec<f64> = (0..n)
        .map(|_| kerr::isco_efficiency(0.5 + 0.02 * rng.normal()).unwrap())
        .collect();
    let u = kerr::isco_efficiency_u(Measured::new(0.5, 0.02).unwrap()).unwrap();
    assert!((sd(&xs) / u.std_dev - 1.0).abs() < 0.03);
    // Orbital frequency with correlated mass and radius (correlation 0.8), spin exact.
    let rho = 0.8_f64;
    let xs: Vec<f64> = (0..n)
        .map(|_| {
            let (z1, z2) = (rng.normal(), rng.normal());
            let m = 10.0 + 0.5 * z1;
            let r = 10.0 + 0.3 * (rho * z1 + (1.0 - rho * rho).sqrt() * z2);
            kerr::orbital_frequency_hz(m, 0.5, r).unwrap()
        })
        .collect();
    let c = [[1.0, 0.0, rho], [0.0, 1.0, 0.0], [rho, 0.0, 1.0]];
    let p = kerr::orbital_frequency_hz_propagate(
        &Settings::DEFAULT,
        &[10.0, 0.5, 10.0],
        &[0.5, 0.0, 0.3],
        Some(&c),
    )
    .unwrap();
    assert!((sd(&xs) / p.output.std_dev - 1.0).abs() < 0.03);
}

#[test]
fn settings_enter_the_standard_deviation() {
    let mut s = Settings::DEFAULT;
    s.constants.solar_mass_parameter = Measured::new(1.327_124_4e20, 1.0e10).unwrap();
    let u = kerr::gravitational_radius_u(&s, Measured::exact(10.0)).unwrap();
    assert!(u.std_dev > 0.0);
    let plain = kerr::gravitational_radius_with(&s, 10.0).unwrap();
    assert_eq!(u.value.to_bits(), plain.to_bits());
}

#[test]
fn uncertainty_variance_overflow_keeps_finite_scaled_result() {
    let settings = &Settings::DEFAULT;
    let gradient = kerr::gravitational_radius_propagate(settings, &[1.0], &[0.0], None)
        .unwrap()
        .gradient[0];
    let zero_deviation = kerr::gravitational_radius_propagate(
        settings,
        &[1.0],
        &[0.0],
        None,
    )
    .unwrap();
    assert_eq!(zero_deviation.output.std_dev, 0.0);

    // The large first derivative is paired with an exact input; its term must not overflow.
    let slopes = [1.0e200, 1.0];
    let deviations = [0.0, 1.0];
    let expected = 1.0;
    let result = crate::kerr::combine_test_variance(&slopes, &deviations, None);
    assert_eq!(result, expected);

    let correlated = crate::kerr::combine_test_variance(
        &[1.0e200, 1.0e200],
        &[1.0, 1.0],
        Some(-0.5),
    );
    assert!((correlated / 1.0e200 - 1.0).abs() < 1e-14);
    assert!(gradient.is_finite());
}
