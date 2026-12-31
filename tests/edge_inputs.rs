//! Edge inputs: NaN, infinity, -0.0, the smallest and the largest numbers in each argument of each plain function,
//! and wrong lengths. The result is an error or a value without NaN, never a panic. The message names the function.

// not here: solar_mass: a method with no argument; tests/plain_api.rs pins its result.
// not here: batch_kernel: a text that names the kernel of this machine, not a number.
// not here: force_scalar_kernel: a switch with no number to test; tests/batch_simd.rs compares the kernels bit for bit.
// not here: get, set_fraction, validate: settings calls with keys and whole numbers, tested in tests/settings_data.rs.
// not here: named_set_value, set, set_named, info, yaml, from_yaml, apply_yaml, apply_env_text, apply_env_var, fingerprint: text and settings calls, tested in tests/settings_data.rs and tests/config_text.rs.
// not here: settings_align, settings_apply_env_text, settings_apply_env_var, settings_apply_yaml, settings_default, settings_fingerprint, settings_get, settings_info, settings_info_count, settings_set, settings_set_fraction, settings_set_named, settings_size, settings_validate, settings_yaml: C names of the settings calls above.

use core::fmt::Debug;
use core::panic::AssertUnwindSafe;
use ricemath_blackhole::*;
use std::panic::catch_unwind;

const SPECIAL: [f64; 12] = [
    f64::NAN,
    f64::INFINITY,
    f64::NEG_INFINITY,
    0.0,
    -0.0,
    5.0e-324,
    -5.0e-324,
    f64::MIN_POSITIVE,
    f64::MAX,
    f64::MIN,
    1.0,
    -1.0,
];

/// Runs the call; a panic gives the name of the function.
fn run<R: Debug, E: Debug>(name: &str, a: &[f64], call: impl FnOnce() -> Result<R, E>) {
    let result = catch_unwind(AssertUnwindSafe(call));
    let result = result.unwrap_or_else(|_| panic!("panic in {name}{a:?}"));
    if let Ok(value) = result {
        assert!(
            !a.iter().any(|x| x.is_nan()),
            "{name}{a:?}: NaN was accepted"
        );
        let text = format!("{value:?}");
        assert!(!text.contains("NaN"), "{name}{a:?} gave {text}");
    }
}

/// Puts each special value in each argument, alone and in two arguments at the same time.
fn sweep<const N: usize, R: Debug, E: Debug>(
    name: &str,
    good: [f64; N],
    call: impl Fn([f64; N]) -> Result<R, E>,
) {
    assert!(call(good).is_ok(), "{name}: the good input fails");
    for i in 0..N {
        for j in i..N {
            for x in SPECIAL {
                for y in SPECIAL {
                    let mut a = good;
                    a[j] = y;
                    a[i] = x;
                    run(name, &a, || call(a));
                }
            }
        }
    }
}

macro_rules! sweeps {
    ($($name:ident($($a:ident = $good:expr),+) => $call:expr;)+) => {
        $(sweep(stringify!($name), [$($good),+], |[$($a),+]| $call);)+
    };
}

fn mode() -> QuasinormalMode {
    QuasinormalMode::by_key(QuasinormalMode::KEYS[0]).unwrap()
}

#[test]
fn every_plain_function_gives_an_error_or_a_number() {
    sweeps! {
        // name(argument = good value, ...) => call;
        eddington_luminosity_erg_s(mass_msun = 4.31e6) => accretion::eddington_luminosity_erg_s(mass_msun);
        eddington_accretion_rate_msun_yr(mass_msun = 4.31e6) => accretion::eddington_accretion_rate_msun_yr(mass_msun);
        thin_disc_flux(mass_msun = 4.31e6, accretion_rate_msun_yr = 0.013, radius_rg = 9.7, inner_radius_rg = 6.1) => accretion::thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg);
        thin_disc_temperature(mass_msun = 4.31e6, accretion_rate_msun_yr = 0.013, radius_rg = 9.7, inner_radius_rg = 6.1) => accretion::thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg);
        disc_viscous_time_yr(mass_msun = 4.31e6, radius_rg = 9.7, viscosity_alpha = 0.1, aspect_ratio = 0.05) => accretion::disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio);
        toomre_q_gas(sound_speed = 3.7e5, epicyclic_frequency = 1.7e-3, surface_density = 41.0) => accretion::toomre_q_gas(sound_speed, epicyclic_frequency, surface_density);
        bondi_radius(mass_msun = 4.31e6, sound_speed = 3.7e5) => accretion::bondi_radius(mass_msun, sound_speed);
        bondi_eigenvalue(adiabatic_index = 1.4) => accretion::bondi_eigenvalue(adiabatic_index);
        bondi_accretion_rate_msun_yr(mass_msun = 4.31e6, density = 2.3e-17, sound_speed = 3.7e5, adiabatic_index = 1.4) => accretion::bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index);
        bondi_hoyle_lyttleton_rate_msun_yr(mass_msun = 4.31e6, density = 2.3e-17, sound_speed = 3.7e5, relative_speed = 1.1e5) => accretion::bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed);
        chirp_mass_msun(mass1_msun = 3.1e8, mass2_msun = 1.7e8) => binary::chirp_mass_msun(mass1_msun, mass2_msun);
        eccentricity_enhancement(eccentricity = 0.37) => binary::eccentricity_enhancement(eccentricity);
        merger_time_yr(mass1_msun = 3.1e8, mass2_msun = 1.7e8, semi_major_axis_pc = 0.013, eccentricity = 0.37) => binary::merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity);
        stellar_hardening_time_yr(semi_major_axis_pc = 0.013, stellar_density_msun_pc3 = 1.1e5, velocity_dispersion_km_s = 213.0, hardening_rate = 15.3) => binary::stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate);
        gw_frequency_hz(orbital_period_yr = 1.7, redshift = 0.31) => gw::gw_frequency_hz(orbital_period_yr, redshift);
        strain_amplitude_face_on(chirp_mass_msun = 2.3e8, gw_frequency_hz = 3.7e-8, distance_mpc = 213.0) => gw::strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc);
        background_characteristic_strain(frequency_hz = 3.1e-9, amplitude = 2.1e-15, reference_frequency_hz = 3.17e-8, spectral_exponent = -0.67) => gw::background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent);
        hellings_downs(separation_rad = 0.83) => gw::hellings_downs(separation_rad);
        gravitational_radius(mass_msun = 4.31e6) => kerr::gravitational_radius(mass_msun);
        horizon_radius_rg(spin = 0.71) => kerr::horizon_radius_rg(spin);
        isco_radius_rg(spin = 0.71) => kerr::isco_radius_rg(spin);
        photon_orbit_radius_rg(spin = 0.71) => kerr::photon_orbit_radius_rg(spin);
        orbit_specific_energy(spin = 0.71, radius_rg = 9.7) => kerr::orbit_specific_energy(spin, radius_rg);
        isco_efficiency(spin = 0.71) => kerr::isco_efficiency(spin);
        orbital_frequency_hz(mass_msun = 4.31e6, spin = 0.71, radius_rg = 9.7) => kerr::orbital_frequency_hz(mass_msun, spin, radius_rg);
        radial_epicyclic_frequency_hz(mass_msun = 4.31e6, spin = 0.71, radius_rg = 9.7) => kerr::radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg);
        vertical_epicyclic_frequency_hz(mass_msun = 4.31e6, spin = 0.71, radius_rg = 9.7) => kerr::vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg);
        spin_from_isco_efficiency(efficiency = 0.12) => kerr::spin_from_isco_efficiency(efficiency);
        orbital_period_yr(mass_msun = 4.31e6, semi_major_axis_au = 1020.0) => orbit::orbital_period_yr(mass_msun, semi_major_axis_au);
        eccentric_anomaly_rad(mean_anomaly_rad = 1.3, eccentricity = 0.37) => orbit::eccentric_anomaly_rad(mean_anomaly_rad, eccentricity);
        true_anomaly_rad(eccentric_anomaly_rad = 1.1, eccentricity = 0.37) => orbit::true_anomaly_rad(eccentric_anomaly_rad, eccentricity);
        sky_offset_north_arcsec(semi_major_axis_arcsec = 0.12, eccentricity = 0.37, inclination_rad = 1.1, node_rad = 2.3, pericentre_rad = 0.7, eccentric_anomaly_rad = 1.1) => orbit::sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad);
        sky_offset_east_arcsec(semi_major_axis_arcsec = 0.12, eccentricity = 0.37, inclination_rad = 1.1, node_rad = 2.3, pericentre_rad = 0.7, eccentric_anomaly_rad = 1.1) => orbit::sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad);
        radial_velocity_km_s(mass_msun = 4.31e6, semi_major_axis_au = 1020.0, eccentricity = 0.37, inclination_rad = 1.1, pericentre_rad = 0.7, eccentric_anomaly_rad = 1.1) => orbit::radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad);
        schwarzschild_precession_rad(mass_msun = 4.31e6, semi_major_axis_au = 1020.0, eccentricity = 0.37) => orbit::schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity);
        relativistic_redshift(mass_msun = 4.31e6, semi_major_axis_au = 1020.0, eccentricity = 0.37, eccentric_anomaly_rad = 1.1) => orbit::relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad);
        roemer_delay_s(semi_major_axis_au = 1020.0, eccentricity = 0.37, inclination_rad = 1.1, pericentre_rad = 0.7, eccentric_anomaly_rad = 1.1) => orbit::roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad);
        shapiro_delay_s(mass_msun = 4.31e6, eccentricity = 0.37, inclination_rad = 1.1, pericentre_rad = 0.7, eccentric_anomaly_rad = 1.1) => orbit::shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad);
        final_spin_aligned(mass_ratio = 0.63, spin1_parallel = 0.31, spin2_parallel = -0.27) => remnant::final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel);
        final_spin(mass_ratio = 0.63, spin1 = 0.5, spin2 = 0.4, tilt1_rad = 0.7, tilt2_rad = 0.9, delta_phi_rad = 1.3) => remnant::final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad);
        final_mass_fraction(mass_ratio = 0.63, spin1_parallel = 0.31, spin2_parallel = -0.27) => remnant::final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel);
        recoil_speed_km_s(mass_ratio = 0.63, spin1 = 0.5, spin2 = 0.4, tilt1_rad = 0.7, tilt2_rad = 0.9, delta_phi_rad = 1.3, phase_rad = 0.6) => remnant::recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad);
        qnm_frequency_hz(mass_final_msun = 61.0, spin_final = 0.68) => remnant::qnm_frequency_hz(&mode(), mass_final_msun, spin_final);
        qnm_quality_factor(spin_final = 0.68) => remnant::qnm_quality_factor(&mode(), spin_final);
        capped_bondi_rate_msun_yr(mass_msun = 4.31e6, density = 2.3e-17, sound_speed = 3.7e5, relative_speed = 1.1e5, boost_factor = 1.3) => subgrid::capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor);
        rotation_limited_accretion_factor(sound_speed = 3.7e5, rotation_speed = 1.7e5, viscosity_parameter = 0.1) => subgrid::rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter);
        density_boost_factor(hydrogen_density_cm3 = 1.0e5) => subgrid::density_boost_factor(hydrogen_density_cm3);
        thermal_feedback_power_erg_s(accretion_rate_msun_yr = 0.013) => subgrid::thermal_feedback_power_erg_s(accretion_rate_msun_yr);
        black_hole_growth_rate_msun_yr(accretion_rate_msun_yr = 0.013) => subgrid::black_hole_growth_rate_msun_yr(accretion_rate_msun_yr);
        tidal_radius(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::tidal_radius(mass_msun, star_mass_msun, star_radius_rsun);
        tidal_radius_rg(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun);
        penetration_factor(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93, pericentre_radius = 3.1) => tde::penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius);
        hills_mass_msun(star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::hills_mass_msun(star_mass_msun, star_radius_rsun);
        debris_energy_spread(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun);
        fallback_time_yr(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun);
        peak_fallback_rate_msun_yr(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun);
        fallback_rate_msun_yr(time_yr = 0.31, mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun);
        peak_fallback_eddington_ratio(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun);
        super_eddington_end_time_yr(mass_msun = 4.31e6, star_mass_msun = 1.1, star_radius_rsun = 0.93) => tde::super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun);
        momentum_driven_critical_mass_msun(velocity_dispersion_km_s = 213.0, gas_fraction = 0.16) => winds::momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction);
        energy_driven_shell_speed_km_s(velocity_dispersion_km_s = 213.0, eddington_ratio = 0.31, gas_fraction_ratio = 1.3) => winds::energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio);
        energy_driven_outflow_speed_km_s(velocity_dispersion_km_s = 213.0, eddington_ratio = 0.31, gas_fraction_ratio = 1.3, adiabatic_index = 1.4) => winds::energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index);
        linear_from_log10(a = 1.37, s = 0.21) => {
            // This function has no error result: its input is a finite measured number by its documentation.
            let m = Measured::new(a, s).map_err(|_| ())?;
            if a.is_finite() && s.is_finite() { Ok(linear_from_log10(m)) } else { Err(()) }
        };
        log10_from_linear(a = 23.7, s = 0.9) => Measured::new(a, s).map_err(|_| ()).and_then(|m| log10_from_linear(m).map_err(|_| ()));
    }
}

/// A batch call with one element: the special value goes in each slice.
#[test]
fn batch_calls_give_an_error_or_a_number() {
    let settings = Settings::default();
    sweeps! {
        horizon_radius_rg_batch(a = 0.5) => {
            let mut out = [0.0; 1];
            batch::horizon_radius_rg_batch(&[a], &mut out).map(|()| out)
        };
        isco_radius_rg_batch(a = 0.5) => {
            let mut out = [0.0; 1];
            batch::isco_radius_rg_batch(&[a], &mut out).map(|()| out)
        };
        photon_orbit_radius_rg_batch(a = 0.5) => {
            let mut out = [0.0; 1];
            batch::photon_orbit_radius_rg_batch(&[a], &mut out).map(|()| out)
        };
        isco_efficiency_batch(a = 0.5) => {
            let mut out = [0.0; 1];
            batch::isco_efficiency_batch(&[a], &mut out).map(|()| out)
        };
        orbital_frequency_hz_batch(m = 4.3e6, s = 0.5, r = 9.0) => {
            let mut out = [0.0; 1];
            batch::orbital_frequency_hz_batch(&settings, &[m], &[s], &[r], &mut out).map(|()| out)
        };
        gw_frequency_hz_batch(p = 1.7, z = 0.3) => {
            let mut out = [0.0; 1];
            batch::gw_frequency_hz_batch(&settings, &[p], &[z], &mut out).map(|()| out)
        };
        strain_amplitude_face_on_batch(m = 2.3e8, f = 3.7e-8, d = 213.0) => {
            let mut out = [0.0; 1];
            batch::strain_amplitude_face_on_batch(&settings, &[m], &[f], &[d], &mut out).map(|()| out)
        };
    }
}

#[test]
fn empty_lists_and_lists_of_a_wrong_length() {
    let mut empty: [f64; 0] = [];
    assert!(batch::horizon_radius_rg_batch(&[], &mut empty).is_ok());
    let mut out = [7.0; 2];
    assert!(batch::isco_radius_rg_batch(&[0.5], &mut out).is_err());
    assert_eq!(out, [7.0; 2]);
    assert!(batch::isco_efficiency_batch(&[0.1, 0.2, 0.3], &mut out).is_err());
    assert_eq!(out, [7.0; 2]);
    let settings = Settings::default();
    let r = batch::orbital_frequency_hz_batch(
        &settings,
        &[1.0e6, 2.0e6],
        &[0.5],
        &[9.0, 9.0],
        &mut out,
    );
    assert!(r.is_err());
    assert_eq!(out, [7.0; 2]);
    let r = batch::gw_frequency_hz_batch(&settings, &[1.0], &[0.1, 0.2], &mut out);
    assert!(r.is_err());
    let r = batch::strain_amplitude_face_on_batch(&settings, &[1.0e8], &[1.0e-8], &[], &mut out);
    assert!(r.is_err());
}

#[test]
fn whole_numbers_at_their_limits() {
    for (num, den) in [
        (0, 1),
        (-1, 1),
        (1, 0),
        (0, 0),
        (i64::MIN, -1),
        (i64::MAX, i64::MIN),
        (i64::MIN, i64::MIN),
        (i64::MAX, 1),
        (1, i64::MAX),
    ] {
        if let Some(x) = exact::fraction(num, den) {
            assert!(!x.is_nan(), "fraction({num}, {den}) is NaN");
        }
    }
}
