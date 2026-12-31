//! Property tests with a fixed seed: laws, symmetry and round trips. A failure gives the seed case.

use ricemath_blackhole::*;

const CASES: u32 = 2000;

/// The xorshift64 generator. Each test has its own fixed seed.
struct Random(u64);

impl Random {
    /// A number in `low..high`.
    fn number(&mut self, low: f64, high: f64) -> f64 {
        low + (high - low) * f64::from(self.top()) / 4_294_967_296.0
    }

    /// The upper 32 bits of the next state.
    fn top(&mut self) -> u32 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        u32::try_from(self.0 >> 32).unwrap()
    }
}

/// Runs a law with `N` random numbers in the given limits.
fn law<const N: usize>(seed: u64, limits: [(f64, f64); N], check: impl Fn([f64; N])) {
    let mut random = Random(seed);
    for _ in 0..CASES {
        check(limits.map(|(low, high)| random.number(low, high)));
    }
}

fn close(what: &str, got: f64, want: f64, tolerance: f64) {
    assert!(
        (got - want).abs() <= tolerance * want.abs(),
        "{what}: {got:e}, not {want:e}"
    );
}

/// Seed 11. The documented round trip of the spin and the efficiency is 1e-12 at one spin; the law allows 1e-9.
#[test]
fn kerr_spin_and_isco_efficiency_are_inverse_functions() {
    law(11, [(0.05, 0.95)], |[a]| {
        let eta = kerr::isco_efficiency(a).unwrap();
        close(
            "spin",
            kerr::spin_from_isco_efficiency(eta).unwrap(),
            a,
            1e-9,
        );
    });
}

/// Seed 12. The horizon is the same for a spin and its negative; the ISCO of a retrograde orbit is larger.
#[test]
fn kerr_horizon_symmetry_and_isco_order() {
    law(12, [(0.01, 1.0)], |[a]| {
        let (up, down) = (
            kerr::horizon_radius_rg(a).unwrap(),
            kerr::horizon_radius_rg(-a).unwrap(),
        );
        close("horizon", up, down, 1e-15);
        assert!(kerr::isco_radius_rg(-a).unwrap() > kerr::isco_radius_rg(a).unwrap());
    });
}

/// Seed 13. The Eddington luminosity is linear in the mass.
#[test]
fn accretion_eddington_luminosity_scales_with_mass() {
    law(13, [(1.0, 1.0e9), (2.0, 50.0)], |[m, k]| {
        let l = accretion::eddington_luminosity_erg_s(m).unwrap();
        close(
            "luminosity",
            accretion::eddington_luminosity_erg_s(k * m).unwrap(),
            k * l,
            1e-14,
        );
    });
}

/// Seed 14. The chirp mass is symmetric in the two masses and is a scale law of degree 1.
#[test]
fn binary_chirp_mass_is_symmetric_and_homogeneous() {
    law(
        14,
        [(1.0, 1.0e9), (1.0, 1.0e9), (2.0, 50.0)],
        |[a, b, k]| {
            let c = binary::chirp_mass_msun(a, b).unwrap();
            close("symmetry", binary::chirp_mass_msun(b, a).unwrap(), c, 1e-15);
            close(
                "scale",
                binary::chirp_mass_msun(k * a, k * b).unwrap(),
                k * c,
                1e-14,
            );
        },
    );
}

/// Seed 15. The strain is proportional to `M^(5/3)`, so a mass of 8 times gives 32 times, and to `1/d`.
#[test]
fn gw_strain_scale_laws() {
    law(
        15,
        [(1.0e6, 1.0e9), (1.0e-9, 1.0e-7), (10.0, 1000.0)],
        |[m, f, d]| {
            let s = Settings::default();
            let h = gw::strain_amplitude_face_on_with(&s, m, f, d).unwrap();
            close(
                "mass",
                gw::strain_amplitude_face_on_with(&s, 8.0 * m, f, d).unwrap(),
                32.0 * h,
                1e-12,
            );
            close(
                "distance",
                gw::strain_amplitude_face_on_with(&s, m, f, 2.0 * d).unwrap(),
                0.5 * h,
                1e-14,
            );
        },
    );
}

/// Seed 16. Kepler's equation `M = E - e sin E` holds for the solution, and the true anomaly starts at 0.
#[test]
fn orbit_kepler_equation_and_period_scale() {
    law(
        16,
        [(0.1, 6.0), (0.0, 0.9), (1.0, 1000.0), (1.0e5, 1.0e7)],
        |[mean, e, a, m]| {
            let big_e = orbit::eccentric_anomaly_rad(mean, e).unwrap();
            close("kepler", big_e - e * big_e.sin(), mean, 1e-11);
            assert_eq!(orbit::true_anomaly_rad(0.0, e).unwrap(), 0.0);
            let t = orbit::orbital_period_yr(m, a).unwrap();
            close(
                "period",
                orbit::orbital_period_yr(m, 4.0 * a).unwrap(),
                8.0 * t,
                1e-12,
            );
        },
    );
}

/// Seed 17. A quasinormal frequency is proportional to `1/M`.
#[test]
fn remnant_qnm_frequency_scales_with_inverse_mass() {
    let mode = QuasinormalMode::by_key(QuasinormalMode::KEYS[0]).unwrap();
    law(17, [(5.0, 500.0), (0.1, 0.9), (2.0, 20.0)], |[m, a, k]| {
        let f = remnant::qnm_frequency_hz(&mode, m, a).unwrap();
        close(
            "frequency",
            remnant::qnm_frequency_hz(&mode, k * m, a).unwrap(),
            f / k,
            1e-14,
        );
    });
}

/// Seed 18. The feedback power is linear in the accretion rate and the growth rate is below it.
#[test]
fn subgrid_feedback_is_linear_and_growth_is_below_accretion() {
    law(18, [(1.0e-6, 10.0), (2.0, 50.0)], |[rate, k]| {
        let p = subgrid::thermal_feedback_power_erg_s(rate).unwrap();
        close(
            "power",
            subgrid::thermal_feedback_power_erg_s(k * rate).unwrap(),
            k * p,
            1e-14,
        );
        let growth = subgrid::black_hole_growth_rate_msun_yr(rate).unwrap();
        assert!(growth > 0.0 && growth < rate);
    });
}

/// Seed 19. The tidal radius is proportional to `M^(1/3)`: eight times the mass gives twice the radius.
#[test]
fn tde_tidal_radius_scales_with_cube_root_of_mass() {
    law(
        19,
        [(1.0e5, 1.0e9), (0.2, 5.0), (0.2, 5.0)],
        |[m, ms, rs]| {
            let r = tde::tidal_radius(m, ms, rs).unwrap();
            close(
                "radius",
                tde::tidal_radius(8.0 * m, ms, rs).unwrap(),
                2.0 * r,
                1e-12,
            );
        },
    );
}

/// Seed 20. The critical mass of a momentum-driven wind is proportional to `sigma^4`.
#[test]
fn winds_critical_mass_scales_with_fourth_power_of_dispersion() {
    law(20, [(50.0, 400.0), (0.05, 0.5)], |[sigma, fg]| {
        let m = winds::momentum_driven_critical_mass_msun(sigma, fg).unwrap();
        close(
            "mass",
            winds::momentum_driven_critical_mass_msun(2.0 * sigma, fg).unwrap(),
            16.0 * m,
            1e-12,
        );
    });
}

/// Seed 21. An exact fraction of a whole number and one is the number, and the fraction times the denominator is the numerator.
#[test]
fn exact_fraction_identity_and_product() {
    let mut random = Random(21);
    for _ in 0..CASES {
        let (n, d) = (random.top() >> 4, 1 + (random.top() >> 12));
        assert_eq!(exact::fraction(i64::from(n), 1), Some(f64::from(n)));
        let product = exact::fraction(i64::from(n), i64::from(d)).unwrap() * f64::from(d);
        close("product", product, f64::from(n), 4.0 * f64::EPSILON);
    }
}
