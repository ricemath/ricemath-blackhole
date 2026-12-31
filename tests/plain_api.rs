//! The plain calls and their results do not change: `tests/data/plain_api.tsv` has each call and its result.
//! `{:?}` of a float is the shortest text that gives the same bits. The gate runs this test on x86-64 and on
//! ARM64, so the file also proves the same bits on both. After a wanted change run it with `WRITE_PINS=1`.

// not here: batch_kernel: a text that names the kernel of this machine, not a number.
// not here: force_scalar_kernel: a switch with no number to test; tests/batch_simd.rs compares the kernels bit for bit.
// not here: get, set_fraction, validate: settings calls with keys and whole numbers, tested in tests/settings_data.rs.
// not here: named_set_value, set, set_named, info, yaml, from_yaml, apply_yaml, apply_env_text, apply_env_var, fingerprint: text and settings calls, tested in tests/settings_data.rs and tests/config_text.rs.
// not here: settings_align, settings_apply_env_text, settings_apply_env_var, settings_apply_yaml, settings_default, settings_fingerprint, settings_get, settings_info, settings_info_count, settings_set, settings_set_fraction, settings_set_named, settings_size, settings_validate, settings_yaml: C names of the settings calls above.

use core::fmt::Debug;
use ricemath_blackhole::*;
use std::collections::BTreeMap;

/// The call as text, and its result. A buffer that the call fills is a part of the result.
macro_rules! pins {
    ($($call:expr;)+) => { [$((stringify!($call), text(&$call))),+] };
}

fn text(value: &impl Debug) -> String {
    format!("{value:?}")
}

fn mode() -> QuasinormalMode {
    QuasinormalMode::by_key(QuasinormalMode::KEYS[0]).unwrap()
}

/// Runs a call that fills `out`, and returns both.
fn with<T: Clone, R>(out: &[T], call: impl FnOnce(&mut [T]) -> R) -> (R, Vec<T>) {
    let mut out = out.to_vec();
    (call(&mut out), out)
}

fn table(text: &str) -> BTreeMap<String, String> {
    text.lines()
        .filter_map(|line| line.split_once('\t'))
        .map(|(call, result)| (call.to_string(), result.to_string()))
        .collect()
}

/// The calls of `old` that are absent or have another result in `new`. A new call is not a change.
fn changes(old: &str, new: &str) -> Vec<String> {
    let new = table(new);
    table(old)
        .into_iter()
        .filter(|(call, result)| new.get(call) != Some(result))
        .map(|(call, result)| format!("{call}: was {result}, is {:?}", new.get(&call)))
        .collect()
}

fn first_calls() -> Vec<(&'static str, String)> {
    pins! {
        accretion::eddington_luminosity_erg_s(4310000.0);
        accretion::eddington_luminosity_erg_s(4870300.0);
        accretion::eddington_accretion_rate_msun_yr(4310000.0);
        accretion::eddington_accretion_rate_msun_yr(4870300.0);
        accretion::thin_disc_flux(4310000.0, 0.013, 9.7, 6.1);
        accretion::thin_disc_flux(4870300.0, 0.01469, 10.961, 6.893);
        accretion::thin_disc_temperature(4310000.0, 0.013, 9.7, 6.1);
        accretion::thin_disc_temperature(4870300.0, 0.01469, 10.961, 6.893);
        accretion::disc_viscous_time_yr(4310000.0, 9.7, 0.1, 0.05);
        accretion::disc_viscous_time_yr(4870300.0, 10.961, 0.113, 0.0565);
        accretion::toomre_q_gas(370000.0, 0.0017, 41.0);
        accretion::toomre_q_gas(418100.0, 0.001921, 46.33);
        accretion::bondi_radius(4310000.0, 370000.0);
        accretion::bondi_radius(4870300.0, 418100.0);
        accretion::bondi_eigenvalue(1.4);
        accretion::bondi_eigenvalue(1.582);
        accretion::bondi_accretion_rate_msun_yr(4310000.0, 2.3e-17, 370000.0, 1.4);
        accretion::bondi_accretion_rate_msun_yr(4870300.0, 2.599e-17, 418100.0, 1.582);
        accretion::bondi_hoyle_lyttleton_rate_msun_yr(4310000.0, 2.3e-17, 370000.0, 110000.0);
        accretion::bondi_hoyle_lyttleton_rate_msun_yr(4870300.0, 2.599e-17, 418100.0, 124300.0);
        binary::chirp_mass_msun(310000000.0, 170000000.0);
        binary::chirp_mass_msun(350300000.0, 192100000.0);
        binary::eccentricity_enhancement(0.37);
        binary::eccentricity_enhancement(0.4181);
        binary::merger_time_yr(310000000.0, 170000000.0, 0.013, 0.37);
        binary::merger_time_yr(350300000.0, 192100000.0, 0.01469, 0.4181);
        binary::stellar_hardening_time_yr(0.013, 110000.0, 213.0, 15.3);
        binary::stellar_hardening_time_yr(0.01469, 124300.0, 240.69, 17.289);
        gw::gw_frequency_hz(1.7, 0.31);
        gw::gw_frequency_hz(1.921, 0.3503);
        gw::strain_amplitude_face_on(230000000.0, 3.7e-08, 213.0);
        gw::strain_amplitude_face_on(259900000.0, 4.181e-08, 240.69);
        gw::background_characteristic_strain(3.1e-09, 2.1e-15, 3.17e-08, -0.67);
        gw::background_characteristic_strain(3.503e-09, 2.373e-15, 3.5821e-08, -0.7571);
        gw::hellings_downs(0.83);
        gw::hellings_downs(0.9379);
        kerr::gravitational_radius(4310000.0);
        kerr::gravitational_radius(4870300.0);
        kerr::horizon_radius_rg(0.71);
        kerr::horizon_radius_rg(0.8023);
    }
    .to_vec()
}

fn second_calls() -> Vec<(&'static str, String)> {
    pins! {
        kerr::isco_radius_rg(0.71);
        kerr::isco_radius_rg(0.8023);
        kerr::photon_orbit_radius_rg(0.71);
        kerr::photon_orbit_radius_rg(0.8023);
        kerr::orbit_specific_energy(0.71, 9.7);
        kerr::orbit_specific_energy(0.8023, 10.961);
        kerr::isco_efficiency(0.71);
        kerr::isco_efficiency(0.8023);
        kerr::orbital_frequency_hz(4310000.0, 0.71, 9.7);
        kerr::orbital_frequency_hz(4870300.0, 0.8023, 10.961);
        kerr::radial_epicyclic_frequency_hz(4310000.0, 0.71, 9.7);
        kerr::radial_epicyclic_frequency_hz(4870300.0, 0.8023, 10.961);
        kerr::vertical_epicyclic_frequency_hz(4310000.0, 0.71, 9.7);
        kerr::vertical_epicyclic_frequency_hz(4870300.0, 0.8023, 10.961);
        kerr::spin_from_isco_efficiency(0.12);
        kerr::spin_from_isco_efficiency(0.1356);
        orbit::orbital_period_yr(4310000.0, 1020.0);
        orbit::orbital_period_yr(4870300.0, 1152.6);
        orbit::eccentric_anomaly_rad(1.3, 0.37);
        orbit::eccentric_anomaly_rad(1.469, 0.4181);
        orbit::true_anomaly_rad(1.1, 0.37);
        orbit::true_anomaly_rad(1.243, 0.4181);
        orbit::sky_offset_north_arcsec(0.12, 0.37, 1.1, 2.3, 0.7, 1.1);
        orbit::sky_offset_north_arcsec(0.1356, 0.4181, 1.243, 2.599, 0.791, 1.243);
        orbit::sky_offset_east_arcsec(0.12, 0.37, 1.1, 2.3, 0.7, 1.1);
        orbit::sky_offset_east_arcsec(0.1356, 0.4181, 1.243, 2.599, 0.791, 1.243);
        orbit::radial_velocity_km_s(4310000.0, 1020.0, 0.37, 1.1, 0.7, 1.1);
        orbit::radial_velocity_km_s(4870300.0, 1152.6, 0.4181, 1.243, 0.791, 1.243);
        orbit::schwarzschild_precession_rad(4310000.0, 1020.0, 0.37);
        orbit::schwarzschild_precession_rad(4870300.0, 1152.6, 0.4181);
        orbit::relativistic_redshift(4310000.0, 1020.0, 0.37, 1.1);
        orbit::relativistic_redshift(4870300.0, 1152.6, 0.4181, 1.243);
        orbit::roemer_delay_s(1020.0, 0.37, 1.1, 0.7, 1.1);
        orbit::roemer_delay_s(1152.6, 0.4181, 1.243, 0.791, 1.243);
        orbit::shapiro_delay_s(4310000.0, 0.37, 1.1, 0.7, 1.1);
        orbit::shapiro_delay_s(4870300.0, 0.4181, 1.243, 0.791, 1.243);
        remnant::final_spin_aligned(0.63, 0.31, -0.27);
        remnant::final_spin_aligned(0.7119, 0.3503, -0.3051);
        remnant::final_spin(0.63, 0.5, 0.4, 0.7, 0.9, 1.3);
        remnant::final_spin(0.7119, 0.565, 0.452, 0.791, 1.017, 1.469);
    }
    .to_vec()
}

fn third_calls() -> Vec<(&'static str, String)> {
    pins! {
        remnant::final_mass_fraction(0.63, 0.31, -0.27);
        remnant::final_mass_fraction(0.7119, 0.3503, -0.3051);
        remnant::recoil_speed_km_s(0.63, 0.5, 0.4, 0.7, 0.9, 1.3, 0.6);
        remnant::recoil_speed_km_s(0.7119, 0.565, 0.452, 0.791, 1.017, 1.469, 0.678);
        remnant::qnm_frequency_hz(&mode(), 61.0, 0.68);
        remnant::qnm_frequency_hz(&mode(), 68.93, 0.7684);
        remnant::qnm_quality_factor(&mode(), 0.68);
        remnant::qnm_quality_factor(&mode(), 0.7684);
        subgrid::capped_bondi_rate_msun_yr(4310000.0, 2.3e-17, 370000.0, 110000.0, 1.3);
        subgrid::capped_bondi_rate_msun_yr(4870300.0, 2.599e-17, 418100.0, 124300.0, 1.469);
        subgrid::rotation_limited_accretion_factor(370000.0, 170000.0, 0.1);
        subgrid::rotation_limited_accretion_factor(418100.0, 192100.0, 0.113);
        subgrid::density_boost_factor(100000.0);
        subgrid::density_boost_factor(113000.0);
        subgrid::thermal_feedback_power_erg_s(0.013);
        subgrid::thermal_feedback_power_erg_s(0.01469);
        subgrid::black_hole_growth_rate_msun_yr(0.013);
        subgrid::black_hole_growth_rate_msun_yr(0.01469);
        tde::tidal_radius(4310000.0, 1.1, 0.93);
        tde::tidal_radius(4870300.0, 1.243, 1.0509);
        tde::tidal_radius_rg(4310000.0, 1.1, 0.93);
        tde::tidal_radius_rg(4870300.0, 1.243, 1.0509);
        tde::penetration_factor(4310000.0, 1.1, 0.93, 3.1);
        tde::penetration_factor(4870300.0, 1.243, 1.0509, 3.503);
        tde::hills_mass_msun(1.1, 0.93);
        tde::hills_mass_msun(1.243, 1.0509);
        tde::debris_energy_spread(4310000.0, 1.1, 0.93);
        tde::debris_energy_spread(4870300.0, 1.243, 1.0509);
        tde::fallback_time_yr(4310000.0, 1.1, 0.93);
        tde::fallback_time_yr(4870300.0, 1.243, 1.0509);
        tde::peak_fallback_rate_msun_yr(4310000.0, 1.1, 0.93);
        tde::peak_fallback_rate_msun_yr(4870300.0, 1.243, 1.0509);
        tde::fallback_rate_msun_yr(0.31, 4310000.0, 1.1, 0.93);
        tde::fallback_rate_msun_yr(0.3503, 4870300.0, 1.243, 1.0509);
        tde::peak_fallback_eddington_ratio(4310000.0, 1.1, 0.93);
        tde::peak_fallback_eddington_ratio(4870300.0, 1.243, 1.0509);
        tde::super_eddington_end_time_yr(4310000.0, 1.1, 0.93);
        tde::super_eddington_end_time_yr(4870300.0, 1.243, 1.0509);
        winds::momentum_driven_critical_mass_msun(213.0, 0.16);
        winds::momentum_driven_critical_mass_msun(240.69, 0.1808);
    }
    .to_vec()
}

fn fourth_calls() -> Vec<(&'static str, String)> {
    pins! {
        winds::energy_driven_shell_speed_km_s(213.0, 0.31, 1.3);
        winds::energy_driven_shell_speed_km_s(240.69, 0.3503, 1.469);
        winds::energy_driven_outflow_speed_km_s(213.0, 0.31, 1.3, 1.4);
        winds::energy_driven_outflow_speed_km_s(240.69, 0.3503, 1.469, 1.582);
        exact::fraction(1, 3);
        exact::fraction(-22, 7);
        exact::fraction(7, 0);
        linear_from_log10(Measured::new(1.37, 0.21).unwrap());
        log10_from_linear(Measured::new(23.7, 0.9).unwrap());
        Settings::default().constants.solar_mass();
        Settings::default().validate();
        { let mut s = Settings::default(); (s.set_fraction("solar_mass_parameter", 1, 3), s.validate()) };
        with(&[0.0; 3], |out| batch::horizon_radius_rg_batch(&[0.13, 0.71, 0.97], out));
        with(&[0.0; 3], |out| batch::isco_radius_rg_batch(&[0.13, 0.71, 0.97], out));
        with(&[0.0; 3], |out| batch::photon_orbit_radius_rg_batch(&[0.13, 0.71, 0.97], out));
        with(&[0.0; 3], |out| batch::isco_efficiency_batch(&[0.13, 0.71, 0.97], out));
        with(&[0.0; 2], |out| batch::orbital_frequency_hz_batch(&Settings::default(), &[4.31e6, 1.7e7], &[0.71, 0.33], &[9.7, 12.9], out));
        with(&[0.0; 2], |out| batch::gw_frequency_hz_batch(&Settings::default(), &[1.7, 0.31], &[0.31, 1.7], out));
        with(&[0.0; 2], |out| batch::strain_amplitude_face_on_batch(&Settings::default(), &[2.3e8, 1.1e9], &[3.7e-8, 1.3e-7], &[213.0, 97.3], out));
    }
    .to_vec()
}

fn calls() -> String {
    let mut out = String::new();
    for (call, result) in [first_calls(), second_calls(), third_calls(), fourth_calls()].concat() {
        let call: Vec<&str> = call.split_whitespace().collect();
        out += &(call.join(" ") + "\t" + &result + "\n");
    }
    out
}

#[test]
fn the_plain_calls_and_their_bits_are_unchanged() {
    let path = concat!(env!("CARGO_MANIFEST_DIR"), "/tests/data/plain_api.tsv");
    if std::env::var_os("WRITE_PINS").is_some() {
        std::fs::write(path, calls()).unwrap();
    }
    let changed = changes(&std::fs::read_to_string(path).unwrap(), &calls());
    assert!(changed.is_empty(), "{}", changed.join("\n"));
}

#[test]
fn a_changed_or_absent_call_is_named() {
    assert_eq!(
        changes("f(1.0)\t2.0\n", "f(1.0)\t2.0\ng(1.0)\t3.0\n"),
        [""; 0]
    );
    for new in ["f(1.0)\t2.0000000000000004\n", ""] {
        assert!(changes("f(1.0)\t2.0\n", new)[0].starts_with("f(1.0): was 2.0"));
    }
}

#[test]
fn the_version_of_libm_is_exact() {
    let cargo = include_str!("../Cargo.toml");
    assert!(
        cargo.contains("\"=0.2.16\""),
        "libm needs `=0.2.16` in Cargo.toml"
    );
}
