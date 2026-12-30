// Written by tools/gen_wasm.py from capi/src/lib.rs and capi/src/uncertain_table.rs. Do not edit.
// Each row is one export; the tables at the end are the Rust calls for the host tests.
#![cfg_attr(not(test), expect(clippy::wildcard_imports, reason = "the module is a part of the crate root"))]
#![expect(clippy::indexing_slicing, reason = "the host tests index their own tables")]
use super::*;

plain_fn!(rmw_kerr_gravitational_radius, ricemath_blackhole::kerr::gravitational_radius, (mass_msun));
with_fn!(rmw_kerr_gravitational_radius_with, ricemath_blackhole::kerr::gravitational_radius_with, (mass_msun));
plain_fn!(rmw_kerr_horizon_radius_rg, ricemath_blackhole::kerr::horizon_radius_rg, (spin));
plain_fn!(rmw_kerr_isco_radius_rg, ricemath_blackhole::kerr::isco_radius_rg, (spin));
plain_fn!(rmw_kerr_photon_orbit_radius_rg, ricemath_blackhole::kerr::photon_orbit_radius_rg, (spin));
plain_fn!(rmw_kerr_orbit_specific_energy, ricemath_blackhole::kerr::orbit_specific_energy, (spin, radius_rg));
plain_fn!(rmw_kerr_isco_efficiency, ricemath_blackhole::kerr::isco_efficiency, (spin));
plain_fn!(rmw_kerr_orbital_frequency_hz, ricemath_blackhole::kerr::orbital_frequency_hz, (mass_msun, spin, radius_rg));
with_fn!(rmw_kerr_orbital_frequency_hz_with, ricemath_blackhole::kerr::orbital_frequency_hz_with, (mass_msun, spin, radius_rg));
plain_fn!(rmw_kerr_radial_epicyclic_frequency_hz, ricemath_blackhole::kerr::radial_epicyclic_frequency_hz, (mass_msun, spin, radius_rg));
with_fn!(rmw_kerr_radial_epicyclic_frequency_hz_with, ricemath_blackhole::kerr::radial_epicyclic_frequency_hz_with, (mass_msun, spin, radius_rg));
plain_fn!(rmw_kerr_vertical_epicyclic_frequency_hz, ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz, (mass_msun, spin, radius_rg));
with_fn!(rmw_kerr_vertical_epicyclic_frequency_hz_with, ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz_with, (mass_msun, spin, radius_rg));
plain_fn!(rmw_kerr_spin_from_isco_efficiency, ricemath_blackhole::kerr::spin_from_isco_efficiency, (efficiency));
plain_fn!(rmw_accretion_eddington_luminosity_erg_s, ricemath_blackhole::accretion::eddington_luminosity_erg_s, (mass_msun));
with_fn!(rmw_accretion_eddington_luminosity_erg_s_with, ricemath_blackhole::accretion::eddington_luminosity_erg_s_with, (mass_msun));
plain_fn!(rmw_accretion_eddington_accretion_rate_msun_yr, ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr, (mass_msun));
with_fn!(rmw_accretion_eddington_accretion_rate_msun_yr_with, ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr_with, (mass_msun));
plain_fn!(rmw_accretion_thin_disc_flux, ricemath_blackhole::accretion::thin_disc_flux, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
with_fn!(rmw_accretion_thin_disc_flux_with, ricemath_blackhole::accretion::thin_disc_flux_with, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
plain_fn!(rmw_accretion_thin_disc_temperature, ricemath_blackhole::accretion::thin_disc_temperature, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
with_fn!(rmw_accretion_thin_disc_temperature_with, ricemath_blackhole::accretion::thin_disc_temperature_with, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
plain_fn!(rmw_accretion_disc_viscous_time_yr, ricemath_blackhole::accretion::disc_viscous_time_yr, (mass_msun, radius_rg, viscosity_alpha, aspect_ratio));
with_fn!(rmw_accretion_disc_viscous_time_yr_with, ricemath_blackhole::accretion::disc_viscous_time_yr_with, (mass_msun, radius_rg, viscosity_alpha, aspect_ratio));
plain_fn!(rmw_accretion_toomre_q_gas, ricemath_blackhole::accretion::toomre_q_gas, (sound_speed, epicyclic_frequency, surface_density));
with_fn!(rmw_accretion_toomre_q_gas_with, ricemath_blackhole::accretion::toomre_q_gas_with, (sound_speed, epicyclic_frequency, surface_density));
plain_fn!(rmw_accretion_bondi_radius, ricemath_blackhole::accretion::bondi_radius, (mass_msun, sound_speed));
with_fn!(rmw_accretion_bondi_radius_with, ricemath_blackhole::accretion::bondi_radius_with, (mass_msun, sound_speed));
plain_fn!(rmw_accretion_bondi_eigenvalue, ricemath_blackhole::accretion::bondi_eigenvalue, (adiabatic_index));
plain_fn!(rmw_accretion_bondi_accretion_rate_msun_yr, ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr, (mass_msun, density, sound_speed, adiabatic_index));
with_fn!(rmw_accretion_bondi_accretion_rate_msun_yr_with, ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr_with, (mass_msun, density, sound_speed, adiabatic_index));
plain_fn!(rmw_accretion_bondi_hoyle_lyttleton_rate_msun_yr, ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr, (mass_msun, density, sound_speed, relative_speed));
with_fn!(rmw_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with, ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr_with, (mass_msun, density, sound_speed, relative_speed));
plain_fn!(rmw_winds_momentum_driven_critical_mass_msun, ricemath_blackhole::winds::momentum_driven_critical_mass_msun, (velocity_dispersion_km_s, gas_fraction));
with_fn!(rmw_winds_momentum_driven_critical_mass_msun_with, ricemath_blackhole::winds::momentum_driven_critical_mass_msun_with, (velocity_dispersion_km_s, gas_fraction));
plain_fn!(rmw_winds_energy_driven_shell_speed_km_s, ricemath_blackhole::winds::energy_driven_shell_speed_km_s, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio));
with_fn!(rmw_winds_energy_driven_shell_speed_km_s_with, ricemath_blackhole::winds::energy_driven_shell_speed_km_s_with, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio));
plain_fn!(rmw_winds_energy_driven_outflow_speed_km_s, ricemath_blackhole::winds::energy_driven_outflow_speed_km_s, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index));
with_fn!(rmw_winds_energy_driven_outflow_speed_km_s_with, ricemath_blackhole::winds::energy_driven_outflow_speed_km_s_with, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index));
plain_fn!(rmw_subgrid_capped_bondi_rate_msun_yr, ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr, (mass_msun, density, sound_speed, relative_speed, boost_factor));
with_fn!(rmw_subgrid_capped_bondi_rate_msun_yr_with, ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr_with, (mass_msun, density, sound_speed, relative_speed, boost_factor));
plain_fn!(rmw_subgrid_rotation_limited_accretion_factor, ricemath_blackhole::subgrid::rotation_limited_accretion_factor, (sound_speed, rotation_speed, viscosity_parameter));
plain_fn!(rmw_subgrid_density_boost_factor, ricemath_blackhole::subgrid::density_boost_factor, (hydrogen_density_cm3));
with_fn!(rmw_subgrid_density_boost_factor_with, ricemath_blackhole::subgrid::density_boost_factor_with, (hydrogen_density_cm3));
plain_fn!(rmw_subgrid_thermal_feedback_power_erg_s, ricemath_blackhole::subgrid::thermal_feedback_power_erg_s, (accretion_rate_msun_yr));
with_fn!(rmw_subgrid_thermal_feedback_power_erg_s_with, ricemath_blackhole::subgrid::thermal_feedback_power_erg_s_with, (accretion_rate_msun_yr));
plain_fn!(rmw_subgrid_black_hole_growth_rate_msun_yr, ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr, (accretion_rate_msun_yr));
with_fn!(rmw_subgrid_black_hole_growth_rate_msun_yr_with, ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr_with, (accretion_rate_msun_yr));
plain_fn!(rmw_tde_tidal_radius, ricemath_blackhole::tde::tidal_radius, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_tidal_radius_with, ricemath_blackhole::tde::tidal_radius_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_tidal_radius_rg, ricemath_blackhole::tde::tidal_radius_rg, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_tidal_radius_rg_with, ricemath_blackhole::tde::tidal_radius_rg_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_penetration_factor, ricemath_blackhole::tde::penetration_factor, (mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius));
with_fn!(rmw_tde_penetration_factor_with, ricemath_blackhole::tde::penetration_factor_with, (mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius));
plain_fn!(rmw_tde_hills_mass_msun, ricemath_blackhole::tde::hills_mass_msun, (star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_hills_mass_msun_with, ricemath_blackhole::tde::hills_mass_msun_with, (star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_debris_energy_spread, ricemath_blackhole::tde::debris_energy_spread, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_debris_energy_spread_with, ricemath_blackhole::tde::debris_energy_spread_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_fallback_time_yr, ricemath_blackhole::tde::fallback_time_yr, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_fallback_time_yr_with, ricemath_blackhole::tde::fallback_time_yr_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_peak_fallback_rate_msun_yr, ricemath_blackhole::tde::peak_fallback_rate_msun_yr, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_peak_fallback_rate_msun_yr_with, ricemath_blackhole::tde::peak_fallback_rate_msun_yr_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_fallback_rate_msun_yr, ricemath_blackhole::tde::fallback_rate_msun_yr, (time_yr, mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_fallback_rate_msun_yr_with, ricemath_blackhole::tde::fallback_rate_msun_yr_with, (time_yr, mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_peak_fallback_eddington_ratio, ricemath_blackhole::tde::peak_fallback_eddington_ratio, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_peak_fallback_eddington_ratio_with, ricemath_blackhole::tde::peak_fallback_eddington_ratio_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_tde_super_eddington_end_time_yr, ricemath_blackhole::tde::super_eddington_end_time_yr, (mass_msun, star_mass_msun, star_radius_rsun));
with_fn!(rmw_tde_super_eddington_end_time_yr_with, ricemath_blackhole::tde::super_eddington_end_time_yr_with, (mass_msun, star_mass_msun, star_radius_rsun));
plain_fn!(rmw_binary_chirp_mass_msun, ricemath_blackhole::binary::chirp_mass_msun, (mass1_msun, mass2_msun));
plain_fn!(rmw_binary_eccentricity_enhancement, ricemath_blackhole::binary::eccentricity_enhancement, (eccentricity));
plain_fn!(rmw_binary_merger_time_yr, ricemath_blackhole::binary::merger_time_yr, (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity));
with_fn!(rmw_binary_merger_time_yr_with, ricemath_blackhole::binary::merger_time_yr_with, (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity));
plain_fn!(rmw_binary_stellar_hardening_time_yr, ricemath_blackhole::binary::stellar_hardening_time_yr, (semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate));
with_fn!(rmw_binary_stellar_hardening_time_yr_with, ricemath_blackhole::binary::stellar_hardening_time_yr_with, (semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate));
plain_fn!(rmw_gw_gw_frequency_hz, ricemath_blackhole::gw::gw_frequency_hz, (orbital_period_yr, redshift));
with_fn!(rmw_gw_gw_frequency_hz_with, ricemath_blackhole::gw::gw_frequency_hz_with, (orbital_period_yr, redshift));
plain_fn!(rmw_gw_strain_amplitude_face_on, ricemath_blackhole::gw::strain_amplitude_face_on, (chirp_mass_msun, gw_frequency_hz, distance_mpc));
with_fn!(rmw_gw_strain_amplitude_face_on_with, ricemath_blackhole::gw::strain_amplitude_face_on_with, (chirp_mass_msun, gw_frequency_hz, distance_mpc));
plain_fn!(rmw_gw_background_characteristic_strain, ricemath_blackhole::gw::background_characteristic_strain, (frequency_hz, amplitude, reference_frequency_hz, spectral_exponent));
plain_fn!(rmw_gw_hellings_downs, ricemath_blackhole::gw::hellings_downs, (separation_rad));
plain_fn!(rmw_remnant_final_spin_aligned, ricemath_blackhole::remnant::final_spin_aligned, (mass_ratio, spin1_parallel, spin2_parallel));
with_fn!(rmw_remnant_final_spin_aligned_with, ricemath_blackhole::remnant::final_spin_aligned_with, (mass_ratio, spin1_parallel, spin2_parallel));
plain_fn!(rmw_remnant_final_spin, ricemath_blackhole::remnant::final_spin, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad));
with_fn!(rmw_remnant_final_spin_with, ricemath_blackhole::remnant::final_spin_with, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad));
plain_fn!(rmw_remnant_final_mass_fraction, ricemath_blackhole::remnant::final_mass_fraction, (mass_ratio, spin1_parallel, spin2_parallel));
with_fn!(rmw_remnant_final_mass_fraction_with, ricemath_blackhole::remnant::final_mass_fraction_with, (mass_ratio, spin1_parallel, spin2_parallel));
plain_fn!(rmw_remnant_recoil_speed_km_s, ricemath_blackhole::remnant::recoil_speed_km_s, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad));
with_fn!(rmw_remnant_recoil_speed_km_s_with, ricemath_blackhole::remnant::recoil_speed_km_s_with, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad));
plain_fn!(rmw_orbit_orbital_period_yr, ricemath_blackhole::orbit::orbital_period_yr, (mass_msun, semi_major_axis_au));
with_fn!(rmw_orbit_orbital_period_yr_with, ricemath_blackhole::orbit::orbital_period_yr_with, (mass_msun, semi_major_axis_au));
plain_fn!(rmw_orbit_eccentric_anomaly_rad, ricemath_blackhole::orbit::eccentric_anomaly_rad, (mean_anomaly_rad, eccentricity));
plain_fn!(rmw_orbit_true_anomaly_rad, ricemath_blackhole::orbit::true_anomaly_rad, (eccentric_anomaly_rad, eccentricity));
plain_fn!(rmw_orbit_sky_offset_north_arcsec, ricemath_blackhole::orbit::sky_offset_north_arcsec, (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad));
plain_fn!(rmw_orbit_sky_offset_east_arcsec, ricemath_blackhole::orbit::sky_offset_east_arcsec, (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad));
plain_fn!(rmw_orbit_radial_velocity_km_s, ricemath_blackhole::orbit::radial_velocity_km_s, (mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
with_fn!(rmw_orbit_radial_velocity_km_s_with, ricemath_blackhole::orbit::radial_velocity_km_s_with, (mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
plain_fn!(rmw_orbit_schwarzschild_precession_rad, ricemath_blackhole::orbit::schwarzschild_precession_rad, (mass_msun, semi_major_axis_au, eccentricity));
with_fn!(rmw_orbit_schwarzschild_precession_rad_with, ricemath_blackhole::orbit::schwarzschild_precession_rad_with, (mass_msun, semi_major_axis_au, eccentricity));
plain_fn!(rmw_orbit_relativistic_redshift, ricemath_blackhole::orbit::relativistic_redshift, (mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad));
with_fn!(rmw_orbit_relativistic_redshift_with, ricemath_blackhole::orbit::relativistic_redshift_with, (mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad));
plain_fn!(rmw_orbit_roemer_delay_s, ricemath_blackhole::orbit::roemer_delay_s, (semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
with_fn!(rmw_orbit_roemer_delay_s_with, ricemath_blackhole::orbit::roemer_delay_s_with, (semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
plain_fn!(rmw_orbit_shapiro_delay_s, ricemath_blackhole::orbit::shapiro_delay_s, (mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
with_fn!(rmw_orbit_shapiro_delay_s_with, ricemath_blackhole::orbit::shapiro_delay_s_with, (mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));

u_fn!(settings, 4, accretion, bondi_accretion_rate_msun_yr_u, rmw_accretion_bondi_accretion_rate_msun_yr_u, (mass_msun, density, sound_speed, adiabatic_index));
propagate_fn!(settings, 4, accretion, bondi_accretion_rate_msun_yr_propagate, rmw_accretion_bondi_accretion_rate_msun_yr_propagate);
u_fn!(nosettings, 1, accretion, bondi_eigenvalue_u, rmw_accretion_bondi_eigenvalue_u, (adiabatic_index));
propagate_fn!(nosettings, 1, accretion, bondi_eigenvalue_propagate, rmw_accretion_bondi_eigenvalue_propagate);
u_fn!(settings, 4, accretion, bondi_hoyle_lyttleton_rate_msun_yr_u, rmw_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u, (mass_msun, density, sound_speed, relative_speed));
propagate_fn!(settings, 4, accretion, bondi_hoyle_lyttleton_rate_msun_yr_propagate, rmw_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate);
u_fn!(settings, 2, accretion, bondi_radius_u, rmw_accretion_bondi_radius_u, (mass_msun, sound_speed));
propagate_fn!(settings, 2, accretion, bondi_radius_propagate, rmw_accretion_bondi_radius_propagate);
u_fn!(settings, 4, accretion, disc_viscous_time_yr_u, rmw_accretion_disc_viscous_time_yr_u, (mass_msun, radius_rg, viscosity_alpha, aspect_ratio));
propagate_fn!(settings, 4, accretion, disc_viscous_time_yr_propagate, rmw_accretion_disc_viscous_time_yr_propagate);
u_fn!(settings, 1, accretion, eddington_accretion_rate_msun_yr_u, rmw_accretion_eddington_accretion_rate_msun_yr_u, (mass_msun));
propagate_fn!(settings, 1, accretion, eddington_accretion_rate_msun_yr_propagate, rmw_accretion_eddington_accretion_rate_msun_yr_propagate);
u_fn!(settings, 1, accretion, eddington_luminosity_erg_s_u, rmw_accretion_eddington_luminosity_erg_s_u, (mass_msun));
propagate_fn!(settings, 1, accretion, eddington_luminosity_erg_s_propagate, rmw_accretion_eddington_luminosity_erg_s_propagate);
u_fn!(settings, 4, accretion, thin_disc_flux_u, rmw_accretion_thin_disc_flux_u, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
propagate_fn!(settings, 4, accretion, thin_disc_flux_propagate, rmw_accretion_thin_disc_flux_propagate);
u_fn!(settings, 4, accretion, thin_disc_temperature_u, rmw_accretion_thin_disc_temperature_u, (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg));
propagate_fn!(settings, 4, accretion, thin_disc_temperature_propagate, rmw_accretion_thin_disc_temperature_propagate);
u_fn!(settings, 3, accretion, toomre_q_gas_u, rmw_accretion_toomre_q_gas_u, (sound_speed, epicyclic_frequency, surface_density));
propagate_fn!(settings, 3, accretion, toomre_q_gas_propagate, rmw_accretion_toomre_q_gas_propagate);
u_fn!(nosettings, 2, binary, chirp_mass_msun_u, rmw_binary_chirp_mass_msun_u, (mass1_msun, mass2_msun));
propagate_fn!(nosettings, 2, binary, chirp_mass_msun_propagate, rmw_binary_chirp_mass_msun_propagate);
u_fn!(nosettings, 1, binary, eccentricity_enhancement_u, rmw_binary_eccentricity_enhancement_u, (eccentricity));
propagate_fn!(nosettings, 1, binary, eccentricity_enhancement_propagate, rmw_binary_eccentricity_enhancement_propagate);
u_fn!(settings, 4, binary, merger_time_yr_u, rmw_binary_merger_time_yr_u, (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity));
propagate_fn!(settings, 4, binary, merger_time_yr_propagate, rmw_binary_merger_time_yr_propagate);
u_fn!(settings, 4, binary, stellar_hardening_time_yr_u, rmw_binary_stellar_hardening_time_yr_u, (semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate));
propagate_fn!(settings, 4, binary, stellar_hardening_time_yr_propagate, rmw_binary_stellar_hardening_time_yr_propagate);
u_fn!(nosettings, 4, gw, background_characteristic_strain_u, rmw_gw_background_characteristic_strain_u, (frequency_hz, amplitude, reference_frequency_hz, spectral_exponent));
propagate_fn!(nosettings, 4, gw, background_characteristic_strain_propagate, rmw_gw_background_characteristic_strain_propagate);
u_fn!(settings, 2, gw, gw_frequency_hz_u, rmw_gw_gw_frequency_hz_u, (orbital_period_yr, redshift));
propagate_fn!(settings, 2, gw, gw_frequency_hz_propagate, rmw_gw_gw_frequency_hz_propagate);
u_fn!(nosettings, 1, gw, hellings_downs_u, rmw_gw_hellings_downs_u, (separation_rad));
propagate_fn!(nosettings, 1, gw, hellings_downs_propagate, rmw_gw_hellings_downs_propagate);
u_fn!(settings, 3, gw, strain_amplitude_face_on_u, rmw_gw_strain_amplitude_face_on_u, (chirp_mass_msun, gw_frequency_hz, distance_mpc));
propagate_fn!(settings, 3, gw, strain_amplitude_face_on_propagate, rmw_gw_strain_amplitude_face_on_propagate);
u_fn!(settings, 1, kerr, gravitational_radius_u, rmw_kerr_gravitational_radius_u, (mass_msun));
propagate_fn!(settings, 1, kerr, gravitational_radius_propagate, rmw_kerr_gravitational_radius_propagate);
u_fn!(nosettings, 1, kerr, horizon_radius_rg_u, rmw_kerr_horizon_radius_rg_u, (spin));
propagate_fn!(nosettings, 1, kerr, horizon_radius_rg_propagate, rmw_kerr_horizon_radius_rg_propagate);
u_fn!(nosettings, 1, kerr, isco_efficiency_u, rmw_kerr_isco_efficiency_u, (spin));
propagate_fn!(nosettings, 1, kerr, isco_efficiency_propagate, rmw_kerr_isco_efficiency_propagate);
u_fn!(nosettings, 1, kerr, isco_radius_rg_u, rmw_kerr_isco_radius_rg_u, (spin));
propagate_fn!(nosettings, 1, kerr, isco_radius_rg_propagate, rmw_kerr_isco_radius_rg_propagate);
u_fn!(nosettings, 2, kerr, orbit_specific_energy_u, rmw_kerr_orbit_specific_energy_u, (spin, radius_rg));
propagate_fn!(nosettings, 2, kerr, orbit_specific_energy_propagate, rmw_kerr_orbit_specific_energy_propagate);
u_fn!(settings, 3, kerr, orbital_frequency_hz_u, rmw_kerr_orbital_frequency_hz_u, (mass_msun, spin, radius_rg));
propagate_fn!(settings, 3, kerr, orbital_frequency_hz_propagate, rmw_kerr_orbital_frequency_hz_propagate);
u_fn!(nosettings, 1, kerr, photon_orbit_radius_rg_u, rmw_kerr_photon_orbit_radius_rg_u, (spin));
propagate_fn!(nosettings, 1, kerr, photon_orbit_radius_rg_propagate, rmw_kerr_photon_orbit_radius_rg_propagate);
u_fn!(settings, 3, kerr, radial_epicyclic_frequency_hz_u, rmw_kerr_radial_epicyclic_frequency_hz_u, (mass_msun, spin, radius_rg));
propagate_fn!(settings, 3, kerr, radial_epicyclic_frequency_hz_propagate, rmw_kerr_radial_epicyclic_frequency_hz_propagate);
u_fn!(nosettings, 1, kerr, spin_from_isco_efficiency_u, rmw_kerr_spin_from_isco_efficiency_u, (efficiency));
propagate_fn!(nosettings, 1, kerr, spin_from_isco_efficiency_propagate, rmw_kerr_spin_from_isco_efficiency_propagate);
u_fn!(settings, 3, kerr, vertical_epicyclic_frequency_hz_u, rmw_kerr_vertical_epicyclic_frequency_hz_u, (mass_msun, spin, radius_rg));
propagate_fn!(settings, 3, kerr, vertical_epicyclic_frequency_hz_propagate, rmw_kerr_vertical_epicyclic_frequency_hz_propagate);
u_fn!(nosettings, 2, orbit, eccentric_anomaly_rad_u, rmw_orbit_eccentric_anomaly_rad_u, (mean_anomaly_rad, eccentricity));
propagate_fn!(nosettings, 2, orbit, eccentric_anomaly_rad_propagate, rmw_orbit_eccentric_anomaly_rad_propagate);
u_fn!(settings, 2, orbit, orbital_period_yr_u, rmw_orbit_orbital_period_yr_u, (mass_msun, semi_major_axis_au));
propagate_fn!(settings, 2, orbit, orbital_period_yr_propagate, rmw_orbit_orbital_period_yr_propagate);
u_fn!(settings, 6, orbit, radial_velocity_km_s_u, rmw_orbit_radial_velocity_km_s_u, (mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
propagate_fn!(settings, 6, orbit, radial_velocity_km_s_propagate, rmw_orbit_radial_velocity_km_s_propagate);
u_fn!(settings, 4, orbit, relativistic_redshift_u, rmw_orbit_relativistic_redshift_u, (mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad));
propagate_fn!(settings, 4, orbit, relativistic_redshift_propagate, rmw_orbit_relativistic_redshift_propagate);
u_fn!(settings, 5, orbit, roemer_delay_s_u, rmw_orbit_roemer_delay_s_u, (semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
propagate_fn!(settings, 5, orbit, roemer_delay_s_propagate, rmw_orbit_roemer_delay_s_propagate);
u_fn!(settings, 3, orbit, schwarzschild_precession_rad_u, rmw_orbit_schwarzschild_precession_rad_u, (mass_msun, semi_major_axis_au, eccentricity));
propagate_fn!(settings, 3, orbit, schwarzschild_precession_rad_propagate, rmw_orbit_schwarzschild_precession_rad_propagate);
u_fn!(settings, 5, orbit, shapiro_delay_s_u, rmw_orbit_shapiro_delay_s_u, (mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad));
propagate_fn!(settings, 5, orbit, shapiro_delay_s_propagate, rmw_orbit_shapiro_delay_s_propagate);
u_fn!(nosettings, 6, orbit, sky_offset_east_arcsec_u, rmw_orbit_sky_offset_east_arcsec_u, (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad));
propagate_fn!(nosettings, 6, orbit, sky_offset_east_arcsec_propagate, rmw_orbit_sky_offset_east_arcsec_propagate);
u_fn!(nosettings, 6, orbit, sky_offset_north_arcsec_u, rmw_orbit_sky_offset_north_arcsec_u, (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad));
propagate_fn!(nosettings, 6, orbit, sky_offset_north_arcsec_propagate, rmw_orbit_sky_offset_north_arcsec_propagate);
u_fn!(nosettings, 2, orbit, true_anomaly_rad_u, rmw_orbit_true_anomaly_rad_u, (eccentric_anomaly_rad, eccentricity));
propagate_fn!(nosettings, 2, orbit, true_anomaly_rad_propagate, rmw_orbit_true_anomaly_rad_propagate);
u_fn!(settings, 3, remnant, final_mass_fraction_u, rmw_remnant_final_mass_fraction_u, (mass_ratio, spin1_parallel, spin2_parallel));
propagate_fn!(settings, 3, remnant, final_mass_fraction_propagate, rmw_remnant_final_mass_fraction_propagate);
u_fn!(settings, 6, remnant, final_spin_u, rmw_remnant_final_spin_u, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad));
propagate_fn!(settings, 6, remnant, final_spin_propagate, rmw_remnant_final_spin_propagate);
u_fn!(settings, 3, remnant, final_spin_aligned_u, rmw_remnant_final_spin_aligned_u, (mass_ratio, spin1_parallel, spin2_parallel));
propagate_fn!(settings, 3, remnant, final_spin_aligned_propagate, rmw_remnant_final_spin_aligned_propagate);
u_fn!(settings, 7, remnant, recoil_speed_km_s_u, rmw_remnant_recoil_speed_km_s_u, (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad));
propagate_fn!(settings, 7, remnant, recoil_speed_km_s_propagate, rmw_remnant_recoil_speed_km_s_propagate);
u_fn!(settings, 1, subgrid, black_hole_growth_rate_msun_yr_u, rmw_subgrid_black_hole_growth_rate_msun_yr_u, (accretion_rate_msun_yr));
propagate_fn!(settings, 1, subgrid, black_hole_growth_rate_msun_yr_propagate, rmw_subgrid_black_hole_growth_rate_msun_yr_propagate);
u_fn!(settings, 5, subgrid, capped_bondi_rate_msun_yr_u, rmw_subgrid_capped_bondi_rate_msun_yr_u, (mass_msun, density, sound_speed, relative_speed, boost_factor));
propagate_fn!(settings, 5, subgrid, capped_bondi_rate_msun_yr_propagate, rmw_subgrid_capped_bondi_rate_msun_yr_propagate);
u_fn!(settings, 1, subgrid, density_boost_factor_u, rmw_subgrid_density_boost_factor_u, (hydrogen_density_cm3));
propagate_fn!(settings, 1, subgrid, density_boost_factor_propagate, rmw_subgrid_density_boost_factor_propagate);
u_fn!(nosettings, 3, subgrid, rotation_limited_accretion_factor_u, rmw_subgrid_rotation_limited_accretion_factor_u, (sound_speed, rotation_speed, viscosity_parameter));
propagate_fn!(nosettings, 3, subgrid, rotation_limited_accretion_factor_propagate, rmw_subgrid_rotation_limited_accretion_factor_propagate);
u_fn!(settings, 1, subgrid, thermal_feedback_power_erg_s_u, rmw_subgrid_thermal_feedback_power_erg_s_u, (accretion_rate_msun_yr));
propagate_fn!(settings, 1, subgrid, thermal_feedback_power_erg_s_propagate, rmw_subgrid_thermal_feedback_power_erg_s_propagate);
u_fn!(settings, 3, tde, debris_energy_spread_u, rmw_tde_debris_energy_spread_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, debris_energy_spread_propagate, rmw_tde_debris_energy_spread_propagate);
u_fn!(settings, 4, tde, fallback_rate_msun_yr_u, rmw_tde_fallback_rate_msun_yr_u, (time_yr, mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 4, tde, fallback_rate_msun_yr_propagate, rmw_tde_fallback_rate_msun_yr_propagate);
u_fn!(settings, 3, tde, fallback_time_yr_u, rmw_tde_fallback_time_yr_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, fallback_time_yr_propagate, rmw_tde_fallback_time_yr_propagate);
u_fn!(settings, 2, tde, hills_mass_msun_u, rmw_tde_hills_mass_msun_u, (star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 2, tde, hills_mass_msun_propagate, rmw_tde_hills_mass_msun_propagate);
u_fn!(settings, 3, tde, peak_fallback_eddington_ratio_u, rmw_tde_peak_fallback_eddington_ratio_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, peak_fallback_eddington_ratio_propagate, rmw_tde_peak_fallback_eddington_ratio_propagate);
u_fn!(settings, 3, tde, peak_fallback_rate_msun_yr_u, rmw_tde_peak_fallback_rate_msun_yr_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, peak_fallback_rate_msun_yr_propagate, rmw_tde_peak_fallback_rate_msun_yr_propagate);
u_fn!(settings, 4, tde, penetration_factor_u, rmw_tde_penetration_factor_u, (mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius));
propagate_fn!(settings, 4, tde, penetration_factor_propagate, rmw_tde_penetration_factor_propagate);
u_fn!(settings, 3, tde, super_eddington_end_time_yr_u, rmw_tde_super_eddington_end_time_yr_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, super_eddington_end_time_yr_propagate, rmw_tde_super_eddington_end_time_yr_propagate);
u_fn!(settings, 3, tde, tidal_radius_u, rmw_tde_tidal_radius_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, tidal_radius_propagate, rmw_tde_tidal_radius_propagate);
u_fn!(settings, 3, tde, tidal_radius_rg_u, rmw_tde_tidal_radius_rg_u, (mass_msun, star_mass_msun, star_radius_rsun));
propagate_fn!(settings, 3, tde, tidal_radius_rg_propagate, rmw_tde_tidal_radius_rg_propagate);
u_fn!(settings, 4, winds, energy_driven_outflow_speed_km_s_u, rmw_winds_energy_driven_outflow_speed_km_s_u, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index));
propagate_fn!(settings, 4, winds, energy_driven_outflow_speed_km_s_propagate, rmw_winds_energy_driven_outflow_speed_km_s_propagate);
u_fn!(settings, 3, winds, energy_driven_shell_speed_km_s_u, rmw_winds_energy_driven_shell_speed_km_s_u, (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio));
propagate_fn!(settings, 3, winds, energy_driven_shell_speed_km_s_propagate, rmw_winds_energy_driven_shell_speed_km_s_propagate);
u_fn!(settings, 2, winds, momentum_driven_critical_mass_msun_u, rmw_winds_momentum_driven_critical_mass_msun_u, (velocity_dispersion_km_s, gas_fraction));
propagate_fn!(settings, 2, winds, momentum_driven_critical_mass_msun_propagate, rmw_winds_momentum_driven_critical_mass_msun_propagate);

/// The Rust plain calls by `<module>_<function>`, with the default settings.
pub type PlainCall = fn(&[f64]) -> Result<f64, Error>;
/// The Rust `_u` calls by `<module>_<function>`: values and standard deviations in; value and sd out.
pub type UCall = fn(&[f64], &[f64]) -> Result<(f64, f64), UncertainError>;
/// The table of the plain calls.
pub static NATIVE_PLAIN: &[(&str, usize, PlainCall)] = &[
    ("kerr_gravitational_radius", 1, |x| ricemath_blackhole::kerr::gravitational_radius(x[0])),
    ("kerr_horizon_radius_rg", 1, |x| ricemath_blackhole::kerr::horizon_radius_rg(x[0])),
    ("kerr_isco_radius_rg", 1, |x| ricemath_blackhole::kerr::isco_radius_rg(x[0])),
    ("kerr_photon_orbit_radius_rg", 1, |x| ricemath_blackhole::kerr::photon_orbit_radius_rg(x[0])),
    ("kerr_orbit_specific_energy", 2, |x| ricemath_blackhole::kerr::orbit_specific_energy(x[0], x[1])),
    ("kerr_isco_efficiency", 1, |x| ricemath_blackhole::kerr::isco_efficiency(x[0])),
    ("kerr_orbital_frequency_hz", 3, |x| ricemath_blackhole::kerr::orbital_frequency_hz(x[0], x[1], x[2])),
    ("kerr_radial_epicyclic_frequency_hz", 3, |x| ricemath_blackhole::kerr::radial_epicyclic_frequency_hz(x[0], x[1], x[2])),
    ("kerr_vertical_epicyclic_frequency_hz", 3, |x| ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz(x[0], x[1], x[2])),
    ("kerr_spin_from_isco_efficiency", 1, |x| ricemath_blackhole::kerr::spin_from_isco_efficiency(x[0])),
    ("accretion_eddington_luminosity_erg_s", 1, |x| ricemath_blackhole::accretion::eddington_luminosity_erg_s(x[0])),
    ("accretion_eddington_accretion_rate_msun_yr", 1, |x| ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr(x[0])),
    ("accretion_thin_disc_flux", 4, |x| ricemath_blackhole::accretion::thin_disc_flux(x[0], x[1], x[2], x[3])),
    ("accretion_thin_disc_temperature", 4, |x| ricemath_blackhole::accretion::thin_disc_temperature(x[0], x[1], x[2], x[3])),
    ("accretion_disc_viscous_time_yr", 4, |x| ricemath_blackhole::accretion::disc_viscous_time_yr(x[0], x[1], x[2], x[3])),
    ("accretion_toomre_q_gas", 3, |x| ricemath_blackhole::accretion::toomre_q_gas(x[0], x[1], x[2])),
    ("accretion_bondi_radius", 2, |x| ricemath_blackhole::accretion::bondi_radius(x[0], x[1])),
    ("accretion_bondi_eigenvalue", 1, |x| ricemath_blackhole::accretion::bondi_eigenvalue(x[0])),
    ("accretion_bondi_accretion_rate_msun_yr", 4, |x| ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr(x[0], x[1], x[2], x[3])),
    ("accretion_bondi_hoyle_lyttleton_rate_msun_yr", 4, |x| ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr(x[0], x[1], x[2], x[3])),
    ("winds_momentum_driven_critical_mass_msun", 2, |x| ricemath_blackhole::winds::momentum_driven_critical_mass_msun(x[0], x[1])),
    ("winds_energy_driven_shell_speed_km_s", 3, |x| ricemath_blackhole::winds::energy_driven_shell_speed_km_s(x[0], x[1], x[2])),
    ("winds_energy_driven_outflow_speed_km_s", 4, |x| ricemath_blackhole::winds::energy_driven_outflow_speed_km_s(x[0], x[1], x[2], x[3])),
    ("subgrid_capped_bondi_rate_msun_yr", 5, |x| ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr(x[0], x[1], x[2], x[3], x[4])),
    ("subgrid_rotation_limited_accretion_factor", 3, |x| ricemath_blackhole::subgrid::rotation_limited_accretion_factor(x[0], x[1], x[2])),
    ("subgrid_density_boost_factor", 1, |x| ricemath_blackhole::subgrid::density_boost_factor(x[0])),
    ("subgrid_thermal_feedback_power_erg_s", 1, |x| ricemath_blackhole::subgrid::thermal_feedback_power_erg_s(x[0])),
    ("subgrid_black_hole_growth_rate_msun_yr", 1, |x| ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr(x[0])),
    ("tde_tidal_radius", 3, |x| ricemath_blackhole::tde::tidal_radius(x[0], x[1], x[2])),
    ("tde_tidal_radius_rg", 3, |x| ricemath_blackhole::tde::tidal_radius_rg(x[0], x[1], x[2])),
    ("tde_penetration_factor", 4, |x| ricemath_blackhole::tde::penetration_factor(x[0], x[1], x[2], x[3])),
    ("tde_hills_mass_msun", 2, |x| ricemath_blackhole::tde::hills_mass_msun(x[0], x[1])),
    ("tde_debris_energy_spread", 3, |x| ricemath_blackhole::tde::debris_energy_spread(x[0], x[1], x[2])),
    ("tde_fallback_time_yr", 3, |x| ricemath_blackhole::tde::fallback_time_yr(x[0], x[1], x[2])),
    ("tde_peak_fallback_rate_msun_yr", 3, |x| ricemath_blackhole::tde::peak_fallback_rate_msun_yr(x[0], x[1], x[2])),
    ("tde_fallback_rate_msun_yr", 4, |x| ricemath_blackhole::tde::fallback_rate_msun_yr(x[0], x[1], x[2], x[3])),
    ("tde_peak_fallback_eddington_ratio", 3, |x| ricemath_blackhole::tde::peak_fallback_eddington_ratio(x[0], x[1], x[2])),
    ("tde_super_eddington_end_time_yr", 3, |x| ricemath_blackhole::tde::super_eddington_end_time_yr(x[0], x[1], x[2])),
    ("binary_chirp_mass_msun", 2, |x| ricemath_blackhole::binary::chirp_mass_msun(x[0], x[1])),
    ("binary_eccentricity_enhancement", 1, |x| ricemath_blackhole::binary::eccentricity_enhancement(x[0])),
    ("binary_merger_time_yr", 4, |x| ricemath_blackhole::binary::merger_time_yr(x[0], x[1], x[2], x[3])),
    ("binary_stellar_hardening_time_yr", 4, |x| ricemath_blackhole::binary::stellar_hardening_time_yr(x[0], x[1], x[2], x[3])),
    ("gw_gw_frequency_hz", 2, |x| ricemath_blackhole::gw::gw_frequency_hz(x[0], x[1])),
    ("gw_strain_amplitude_face_on", 3, |x| ricemath_blackhole::gw::strain_amplitude_face_on(x[0], x[1], x[2])),
    ("gw_background_characteristic_strain", 4, |x| ricemath_blackhole::gw::background_characteristic_strain(x[0], x[1], x[2], x[3])),
    ("gw_hellings_downs", 1, |x| ricemath_blackhole::gw::hellings_downs(x[0])),
    ("remnant_final_spin_aligned", 3, |x| ricemath_blackhole::remnant::final_spin_aligned(x[0], x[1], x[2])),
    ("remnant_final_spin", 6, |x| ricemath_blackhole::remnant::final_spin(x[0], x[1], x[2], x[3], x[4], x[5])),
    ("remnant_final_mass_fraction", 3, |x| ricemath_blackhole::remnant::final_mass_fraction(x[0], x[1], x[2])),
    ("remnant_recoil_speed_km_s", 7, |x| ricemath_blackhole::remnant::recoil_speed_km_s(x[0], x[1], x[2], x[3], x[4], x[5], x[6])),
    ("orbit_orbital_period_yr", 2, |x| ricemath_blackhole::orbit::orbital_period_yr(x[0], x[1])),
    ("orbit_eccentric_anomaly_rad", 2, |x| ricemath_blackhole::orbit::eccentric_anomaly_rad(x[0], x[1])),
    ("orbit_true_anomaly_rad", 2, |x| ricemath_blackhole::orbit::true_anomaly_rad(x[0], x[1])),
    ("orbit_sky_offset_north_arcsec", 6, |x| ricemath_blackhole::orbit::sky_offset_north_arcsec(x[0], x[1], x[2], x[3], x[4], x[5])),
    ("orbit_sky_offset_east_arcsec", 6, |x| ricemath_blackhole::orbit::sky_offset_east_arcsec(x[0], x[1], x[2], x[3], x[4], x[5])),
    ("orbit_radial_velocity_km_s", 6, |x| ricemath_blackhole::orbit::radial_velocity_km_s(x[0], x[1], x[2], x[3], x[4], x[5])),
    ("orbit_schwarzschild_precession_rad", 3, |x| ricemath_blackhole::orbit::schwarzschild_precession_rad(x[0], x[1], x[2])),
    ("orbit_relativistic_redshift", 4, |x| ricemath_blackhole::orbit::relativistic_redshift(x[0], x[1], x[2], x[3])),
    ("orbit_roemer_delay_s", 5, |x| ricemath_blackhole::orbit::roemer_delay_s(x[0], x[1], x[2], x[3], x[4])),
    ("orbit_shapiro_delay_s", 5, |x| ricemath_blackhole::orbit::shapiro_delay_s(x[0], x[1], x[2], x[3], x[4])),
];
/// The table of the `_u` calls.
pub static NATIVE_U: &[(&str, usize, UCall)] = &[
    ("accretion_bondi_accretion_rate_msun_yr", 4, |x, sd| ricemath_blackhole::accretion::bondi_accretion_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("accretion_bondi_eigenvalue", 1, |x, sd| ricemath_blackhole::accretion::bondi_eigenvalue_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("accretion_bondi_hoyle_lyttleton_rate_msun_yr", 4, |x, sd| ricemath_blackhole::accretion::bondi_hoyle_lyttleton_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("accretion_bondi_radius", 2, |x, sd| ricemath_blackhole::accretion::bondi_radius_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("accretion_disc_viscous_time_yr", 4, |x, sd| ricemath_blackhole::accretion::disc_viscous_time_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("accretion_eddington_accretion_rate_msun_yr", 1, |x, sd| ricemath_blackhole::accretion::eddington_accretion_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("accretion_eddington_luminosity_erg_s", 1, |x, sd| ricemath_blackhole::accretion::eddington_luminosity_erg_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("accretion_thin_disc_flux", 4, |x, sd| ricemath_blackhole::accretion::thin_disc_flux_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("accretion_thin_disc_temperature", 4, |x, sd| ricemath_blackhole::accretion::thin_disc_temperature_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("accretion_toomre_q_gas", 3, |x, sd| ricemath_blackhole::accretion::toomre_q_gas_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("binary_chirp_mass_msun", 2, |x, sd| ricemath_blackhole::binary::chirp_mass_msun_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("binary_eccentricity_enhancement", 1, |x, sd| ricemath_blackhole::binary::eccentricity_enhancement_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("binary_merger_time_yr", 4, |x, sd| ricemath_blackhole::binary::merger_time_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("binary_stellar_hardening_time_yr", 4, |x, sd| ricemath_blackhole::binary::stellar_hardening_time_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("gw_background_characteristic_strain", 4, |x, sd| ricemath_blackhole::gw::background_characteristic_strain_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("gw_gw_frequency_hz", 2, |x, sd| ricemath_blackhole::gw::gw_frequency_hz_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("gw_hellings_downs", 1, |x, sd| ricemath_blackhole::gw::hellings_downs_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("gw_strain_amplitude_face_on", 3, |x, sd| ricemath_blackhole::gw::strain_amplitude_face_on_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("kerr_gravitational_radius", 1, |x, sd| ricemath_blackhole::kerr::gravitational_radius_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_horizon_radius_rg", 1, |x, sd| ricemath_blackhole::kerr::horizon_radius_rg_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_isco_efficiency", 1, |x, sd| ricemath_blackhole::kerr::isco_efficiency_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_isco_radius_rg", 1, |x, sd| ricemath_blackhole::kerr::isco_radius_rg_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_orbit_specific_energy", 2, |x, sd| ricemath_blackhole::kerr::orbit_specific_energy_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("kerr_orbital_frequency_hz", 3, |x, sd| ricemath_blackhole::kerr::orbital_frequency_hz_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("kerr_photon_orbit_radius_rg", 1, |x, sd| ricemath_blackhole::kerr::photon_orbit_radius_rg_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_radial_epicyclic_frequency_hz", 3, |x, sd| ricemath_blackhole::kerr::radial_epicyclic_frequency_hz_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("kerr_spin_from_isco_efficiency", 1, |x, sd| ricemath_blackhole::kerr::spin_from_isco_efficiency_u(meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("kerr_vertical_epicyclic_frequency_hz", 3, |x, sd| ricemath_blackhole::kerr::vertical_epicyclic_frequency_hz_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("orbit_eccentric_anomaly_rad", 2, |x, sd| ricemath_blackhole::orbit::eccentric_anomaly_rad_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("orbit_orbital_period_yr", 2, |x, sd| ricemath_blackhole::orbit::orbital_period_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("orbit_radial_velocity_km_s", 6, |x, sd| ricemath_blackhole::orbit::radial_velocity_km_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?, meas(x[5], sd[5])?).map(|r| (r.value, r.std_dev))),
    ("orbit_relativistic_redshift", 4, |x, sd| ricemath_blackhole::orbit::relativistic_redshift_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("orbit_roemer_delay_s", 5, |x, sd| ricemath_blackhole::orbit::roemer_delay_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?).map(|r| (r.value, r.std_dev))),
    ("orbit_schwarzschild_precession_rad", 3, |x, sd| ricemath_blackhole::orbit::schwarzschild_precession_rad_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("orbit_shapiro_delay_s", 5, |x, sd| ricemath_blackhole::orbit::shapiro_delay_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?).map(|r| (r.value, r.std_dev))),
    ("orbit_sky_offset_east_arcsec", 6, |x, sd| ricemath_blackhole::orbit::sky_offset_east_arcsec_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?, meas(x[5], sd[5])?).map(|r| (r.value, r.std_dev))),
    ("orbit_sky_offset_north_arcsec", 6, |x, sd| ricemath_blackhole::orbit::sky_offset_north_arcsec_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?, meas(x[5], sd[5])?).map(|r| (r.value, r.std_dev))),
    ("orbit_true_anomaly_rad", 2, |x, sd| ricemath_blackhole::orbit::true_anomaly_rad_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("remnant_final_mass_fraction", 3, |x, sd| ricemath_blackhole::remnant::final_mass_fraction_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("remnant_final_spin", 6, |x, sd| ricemath_blackhole::remnant::final_spin_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?, meas(x[5], sd[5])?).map(|r| (r.value, r.std_dev))),
    ("remnant_final_spin_aligned", 3, |x, sd| ricemath_blackhole::remnant::final_spin_aligned_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("remnant_recoil_speed_km_s", 7, |x, sd| ricemath_blackhole::remnant::recoil_speed_km_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?, meas(x[5], sd[5])?, meas(x[6], sd[6])?).map(|r| (r.value, r.std_dev))),
    ("subgrid_black_hole_growth_rate_msun_yr", 1, |x, sd| ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("subgrid_capped_bondi_rate_msun_yr", 5, |x, sd| ricemath_blackhole::subgrid::capped_bondi_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?, meas(x[4], sd[4])?).map(|r| (r.value, r.std_dev))),
    ("subgrid_density_boost_factor", 1, |x, sd| ricemath_blackhole::subgrid::density_boost_factor_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("subgrid_rotation_limited_accretion_factor", 3, |x, sd| ricemath_blackhole::subgrid::rotation_limited_accretion_factor_u(meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("subgrid_thermal_feedback_power_erg_s", 1, |x, sd| ricemath_blackhole::subgrid::thermal_feedback_power_erg_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?).map(|r| (r.value, r.std_dev))),
    ("tde_debris_energy_spread", 3, |x, sd| ricemath_blackhole::tde::debris_energy_spread_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_fallback_rate_msun_yr", 4, |x, sd| ricemath_blackhole::tde::fallback_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("tde_fallback_time_yr", 3, |x, sd| ricemath_blackhole::tde::fallback_time_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_hills_mass_msun", 2, |x, sd| ricemath_blackhole::tde::hills_mass_msun_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
    ("tde_peak_fallback_eddington_ratio", 3, |x, sd| ricemath_blackhole::tde::peak_fallback_eddington_ratio_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_peak_fallback_rate_msun_yr", 3, |x, sd| ricemath_blackhole::tde::peak_fallback_rate_msun_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_penetration_factor", 4, |x, sd| ricemath_blackhole::tde::penetration_factor_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("tde_super_eddington_end_time_yr", 3, |x, sd| ricemath_blackhole::tde::super_eddington_end_time_yr_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_tidal_radius", 3, |x, sd| ricemath_blackhole::tde::tidal_radius_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("tde_tidal_radius_rg", 3, |x, sd| ricemath_blackhole::tde::tidal_radius_rg_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("winds_energy_driven_outflow_speed_km_s", 4, |x, sd| ricemath_blackhole::winds::energy_driven_outflow_speed_km_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?, meas(x[3], sd[3])?).map(|r| (r.value, r.std_dev))),
    ("winds_energy_driven_shell_speed_km_s", 3, |x, sd| ricemath_blackhole::winds::energy_driven_shell_speed_km_s_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?, meas(x[2], sd[2])?).map(|r| (r.value, r.std_dev))),
    ("winds_momentum_driven_critical_mass_msun", 2, |x, sd| ricemath_blackhole::winds::momentum_driven_critical_mass_msun_u(&Settings::DEFAULT, meas(x[0], sd[0])?, meas(x[1], sd[1])?).map(|r| (r.value, r.std_dev))),
];
