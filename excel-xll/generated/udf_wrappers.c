/* Written by tools/gen_excel_xll.py from capi/include/ricemath_blackhole.h. Do not edit. */
#include "rmx.h"

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_gravitational_radius(LPXLOPER12 mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    return rmx_xl_plain(RMX_IDX_kerr_gravitational_radius, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_horizon_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_plain(RMX_IDX_kerr_horizon_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_efficiency(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_plain(RMX_IDX_kerr_isco_efficiency, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_plain(RMX_IDX_kerr_isco_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbit_specific_energy(LPXLOPER12 spin, LPXLOPER12 radius_rg)
{
    LPXLOPER12 a[] = {spin, radius_rg};
    return rmx_xl_plain(RMX_IDX_kerr_orbit_specific_energy, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbital_frequency_hz(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    return rmx_xl_plain(RMX_IDX_kerr_orbital_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_photon_orbit_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_plain(RMX_IDX_kerr_photon_orbit_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_radial_epicyclic_frequency_hz(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    return rmx_xl_plain(RMX_IDX_kerr_radial_epicyclic_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_spin_from_isco_efficiency(LPXLOPER12 efficiency)
{
    LPXLOPER12 a[] = {efficiency};
    return rmx_xl_plain(RMX_IDX_kerr_spin_from_isco_efficiency, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_vertical_epicyclic_frequency_hz(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    return rmx_xl_plain(RMX_IDX_kerr_vertical_epicyclic_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_accretion_rate_msun_yr(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 adiabatic_index, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, adiabatic_index};
    return rmx_xl_plain(RMX_IDX_accretion_bondi_accretion_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_eigenvalue(LPXLOPER12 adiabatic_index)
{
    LPXLOPER12 a[] = {adiabatic_index};
    return rmx_xl_plain(RMX_IDX_accretion_bondi_eigenvalue, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_hoyle_lyttleton_rate_msun_yr(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 relative_speed, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, relative_speed};
    return rmx_xl_plain(RMX_IDX_accretion_bondi_hoyle_lyttleton_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_radius(LPXLOPER12 mass_msun, LPXLOPER12 sound_speed, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, sound_speed};
    return rmx_xl_plain(RMX_IDX_accretion_bondi_radius, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_disc_viscous_time_yr(LPXLOPER12 mass_msun, LPXLOPER12 radius_rg, LPXLOPER12 viscosity_alpha, LPXLOPER12 aspect_ratio, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, radius_rg, viscosity_alpha, aspect_ratio};
    return rmx_xl_plain(RMX_IDX_accretion_disc_viscous_time_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_accretion_rate_msun_yr(LPXLOPER12 mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    return rmx_xl_plain(RMX_IDX_accretion_eddington_accretion_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_luminosity_erg_s(LPXLOPER12 mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    return rmx_xl_plain(RMX_IDX_accretion_eddington_luminosity_erg_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_flux(LPXLOPER12 mass_msun, LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 radius_rg, LPXLOPER12 inner_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg};
    return rmx_xl_plain(RMX_IDX_accretion_thin_disc_flux, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_temperature(LPXLOPER12 mass_msun, LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 radius_rg, LPXLOPER12 inner_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg};
    return rmx_xl_plain(RMX_IDX_accretion_thin_disc_temperature, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_toomre_q_gas(LPXLOPER12 sound_speed, LPXLOPER12 epicyclic_frequency, LPXLOPER12 surface_density, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {sound_speed, epicyclic_frequency, surface_density};
    return rmx_xl_plain(RMX_IDX_accretion_toomre_q_gas, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_outflow_speed_km_s(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 eddington_ratio, LPXLOPER12 gas_fraction_ratio, LPXLOPER12 adiabatic_index, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index};
    return rmx_xl_plain(RMX_IDX_winds_energy_driven_outflow_speed_km_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_shell_speed_km_s(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 eddington_ratio, LPXLOPER12 gas_fraction_ratio, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio};
    return rmx_xl_plain(RMX_IDX_winds_energy_driven_shell_speed_km_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_momentum_driven_critical_mass_msun(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 gas_fraction, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, gas_fraction};
    return rmx_xl_plain(RMX_IDX_winds_momentum_driven_critical_mass_msun, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_black_hole_growth_rate_msun_yr(LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {accretion_rate_msun_yr};
    return rmx_xl_plain(RMX_IDX_subgrid_black_hole_growth_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_capped_bondi_rate_msun_yr(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 relative_speed, LPXLOPER12 boost_factor, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, relative_speed, boost_factor};
    return rmx_xl_plain(RMX_IDX_subgrid_capped_bondi_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_density_boost_factor(LPXLOPER12 hydrogen_density_cm3, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {hydrogen_density_cm3};
    return rmx_xl_plain(RMX_IDX_subgrid_density_boost_factor, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_rotation_limited_accretion_factor(LPXLOPER12 sound_speed, LPXLOPER12 rotation_speed, LPXLOPER12 viscosity_parameter)
{
    LPXLOPER12 a[] = {sound_speed, rotation_speed, viscosity_parameter};
    return rmx_xl_plain(RMX_IDX_subgrid_rotation_limited_accretion_factor, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_thermal_feedback_power_erg_s(LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {accretion_rate_msun_yr};
    return rmx_xl_plain(RMX_IDX_subgrid_thermal_feedback_power_erg_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_debris_energy_spread(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_debris_energy_spread, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_rate_msun_yr(LPXLOPER12 time_yr, LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {time_yr, mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_fallback_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_time_yr(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_fallback_time_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_hills_mass_msun(LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_hills_mass_msun, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_eddington_ratio(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_peak_fallback_eddington_ratio, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_rate_msun_yr(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_peak_fallback_rate_msun_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_penetration_factor(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 pericentre_radius, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius};
    return rmx_xl_plain(RMX_IDX_tde_penetration_factor, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_super_eddington_end_time_yr(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_super_eddington_end_time_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_tidal_radius, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius_rg(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    return rmx_xl_plain(RMX_IDX_tde_tidal_radius_rg, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_chirp_mass_msun(LPXLOPER12 mass1_msun, LPXLOPER12 mass2_msun)
{
    LPXLOPER12 a[] = {mass1_msun, mass2_msun};
    return rmx_xl_plain(RMX_IDX_binary_chirp_mass_msun, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_eccentricity_enhancement(LPXLOPER12 eccentricity)
{
    LPXLOPER12 a[] = {eccentricity};
    return rmx_xl_plain(RMX_IDX_binary_eccentricity_enhancement, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_merger_time_yr(LPXLOPER12 mass1_msun, LPXLOPER12 mass2_msun, LPXLOPER12 semi_major_axis_pc, LPXLOPER12 eccentricity, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity};
    return rmx_xl_plain(RMX_IDX_binary_merger_time_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_stellar_hardening_time_yr(LPXLOPER12 semi_major_axis_pc, LPXLOPER12 stellar_density_msun_pc3, LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 hardening_rate, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate};
    return rmx_xl_plain(RMX_IDX_binary_stellar_hardening_time_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_background_characteristic_strain(LPXLOPER12 frequency_hz, LPXLOPER12 amplitude, LPXLOPER12 reference_frequency_hz, LPXLOPER12 spectral_exponent)
{
    LPXLOPER12 a[] = {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent};
    return rmx_xl_plain(RMX_IDX_gw_background_characteristic_strain, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_gw_frequency_hz(LPXLOPER12 orbital_period_yr, LPXLOPER12 redshift, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {orbital_period_yr, redshift};
    return rmx_xl_plain(RMX_IDX_gw_gw_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_hellings_downs(LPXLOPER12 separation_rad)
{
    LPXLOPER12 a[] = {separation_rad};
    return rmx_xl_plain(RMX_IDX_gw_hellings_downs, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_strain_amplitude_face_on(LPXLOPER12 chirp_mass_msun, LPXLOPER12 gw_frequency_hz, LPXLOPER12 distance_mpc, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {chirp_mass_msun, gw_frequency_hz, distance_mpc};
    return rmx_xl_plain(RMX_IDX_gw_strain_amplitude_face_on, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_mass_fraction(LPXLOPER12 mass_ratio, LPXLOPER12 spin1_parallel, LPXLOPER12 spin2_parallel, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1_parallel, spin2_parallel};
    return rmx_xl_plain(RMX_IDX_remnant_final_mass_fraction, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin(LPXLOPER12 mass_ratio, LPXLOPER12 spin1, LPXLOPER12 spin2, LPXLOPER12 tilt1_rad, LPXLOPER12 tilt2_rad, LPXLOPER12 delta_phi_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad};
    return rmx_xl_plain(RMX_IDX_remnant_final_spin, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin_aligned(LPXLOPER12 mass_ratio, LPXLOPER12 spin1_parallel, LPXLOPER12 spin2_parallel, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1_parallel, spin2_parallel};
    return rmx_xl_plain(RMX_IDX_remnant_final_spin_aligned, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_frequency_hz(LPXLOPER12 mode_key, LPXLOPER12 mass_final_msun, LPXLOPER12 spin_final, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mode_key, mass_final_msun, spin_final};
    return rmx_xl_plain(RMX_IDX_remnant_qnm_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_quality_factor(LPXLOPER12 mode_key, LPXLOPER12 spin_final)
{
    LPXLOPER12 a[] = {mode_key, spin_final};
    return rmx_xl_plain(RMX_IDX_remnant_qnm_quality_factor, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_recoil_speed_km_s(LPXLOPER12 mass_ratio, LPXLOPER12 spin1, LPXLOPER12 spin2, LPXLOPER12 tilt1_rad, LPXLOPER12 tilt2_rad, LPXLOPER12 delta_phi_rad, LPXLOPER12 phase_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad};
    return rmx_xl_plain(RMX_IDX_remnant_recoil_speed_km_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_eccentric_anomaly_rad(LPXLOPER12 mean_anomaly_rad, LPXLOPER12 eccentricity)
{
    LPXLOPER12 a[] = {mean_anomaly_rad, eccentricity};
    return rmx_xl_plain(RMX_IDX_orbit_eccentric_anomaly_rad, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_orbital_period_yr(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au};
    return rmx_xl_plain(RMX_IDX_orbit_orbital_period_yr, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_radial_velocity_km_s(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_radial_velocity_km_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_relativistic_redshift(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_relativistic_redshift, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_roemer_delay_s(LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_roemer_delay_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_schwarzschild_precession_rad(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity};
    return rmx_xl_plain(RMX_IDX_orbit_schwarzschild_precession_rad, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_shapiro_delay_s(LPXLOPER12 mass_msun, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_shapiro_delay_s, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_east_arcsec(LPXLOPER12 semi_major_axis_arcsec, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 node_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad)
{
    LPXLOPER12 a[] = {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_sky_offset_east_arcsec, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_north_arcsec(LPXLOPER12 semi_major_axis_arcsec, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 node_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad)
{
    LPXLOPER12 a[] = {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad};
    return rmx_xl_plain(RMX_IDX_orbit_sky_offset_north_arcsec, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_true_anomaly_rad(LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 eccentricity)
{
    LPXLOPER12 a[] = {eccentric_anomaly_rad, eccentricity};
    return rmx_xl_plain(RMX_IDX_orbit_true_anomaly_rad, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_gravitational_radius_u(LPXLOPER12 mass_msun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    LPXLOPER12 s[] = {std_dev_mass_msun};
    return rmx_xl_u(RMX_IDX_kerr_gravitational_radius, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_horizon_radius_rg_u(LPXLOPER12 spin, LPXLOPER12 std_dev_spin)
{
    LPXLOPER12 a[] = {spin};
    LPXLOPER12 s[] = {std_dev_spin};
    return rmx_xl_u(RMX_IDX_kerr_horizon_radius_rg, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_efficiency_u(LPXLOPER12 spin, LPXLOPER12 std_dev_spin)
{
    LPXLOPER12 a[] = {spin};
    LPXLOPER12 s[] = {std_dev_spin};
    return rmx_xl_u(RMX_IDX_kerr_isco_efficiency, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_radius_rg_u(LPXLOPER12 spin, LPXLOPER12 std_dev_spin)
{
    LPXLOPER12 a[] = {spin};
    LPXLOPER12 s[] = {std_dev_spin};
    return rmx_xl_u(RMX_IDX_kerr_isco_radius_rg, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbit_specific_energy_u(LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 std_dev_spin, LPXLOPER12 std_dev_radius_rg)
{
    LPXLOPER12 a[] = {spin, radius_rg};
    LPXLOPER12 s[] = {std_dev_spin, std_dev_radius_rg};
    return rmx_xl_u(RMX_IDX_kerr_orbit_specific_energy, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbital_frequency_hz_u(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_spin, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_spin, std_dev_radius_rg};
    return rmx_xl_u(RMX_IDX_kerr_orbital_frequency_hz, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_photon_orbit_radius_rg_u(LPXLOPER12 spin, LPXLOPER12 std_dev_spin)
{
    LPXLOPER12 a[] = {spin};
    LPXLOPER12 s[] = {std_dev_spin};
    return rmx_xl_u(RMX_IDX_kerr_photon_orbit_radius_rg, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_radial_epicyclic_frequency_hz_u(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_spin, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_spin, std_dev_radius_rg};
    return rmx_xl_u(RMX_IDX_kerr_radial_epicyclic_frequency_hz, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_spin_from_isco_efficiency_u(LPXLOPER12 efficiency, LPXLOPER12 std_dev_efficiency)
{
    LPXLOPER12 a[] = {efficiency};
    LPXLOPER12 s[] = {std_dev_efficiency};
    return rmx_xl_u(RMX_IDX_kerr_spin_from_isco_efficiency, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_vertical_epicyclic_frequency_hz_u(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_spin, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_spin, std_dev_radius_rg};
    return rmx_xl_u(RMX_IDX_kerr_vertical_epicyclic_frequency_hz, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_accretion_rate_msun_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 adiabatic_index, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_density, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 std_dev_adiabatic_index, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, adiabatic_index};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_density, std_dev_sound_speed, std_dev_adiabatic_index};
    return rmx_xl_u(RMX_IDX_accretion_bondi_accretion_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_eigenvalue_u(LPXLOPER12 adiabatic_index, LPXLOPER12 std_dev_adiabatic_index)
{
    LPXLOPER12 a[] = {adiabatic_index};
    LPXLOPER12 s[] = {std_dev_adiabatic_index};
    return rmx_xl_u(RMX_IDX_accretion_bondi_eigenvalue, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 relative_speed, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_density, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 std_dev_relative_speed, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, relative_speed};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_density, std_dev_sound_speed, std_dev_relative_speed};
    return rmx_xl_u(RMX_IDX_accretion_bondi_hoyle_lyttleton_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_radius_u(LPXLOPER12 mass_msun, LPXLOPER12 sound_speed, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, sound_speed};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_sound_speed};
    return rmx_xl_u(RMX_IDX_accretion_bondi_radius, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_disc_viscous_time_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 radius_rg, LPXLOPER12 viscosity_alpha, LPXLOPER12 aspect_ratio, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 std_dev_viscosity_alpha, LPXLOPER12 std_dev_aspect_ratio, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, radius_rg, viscosity_alpha, aspect_ratio};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_radius_rg, std_dev_viscosity_alpha, std_dev_aspect_ratio};
    return rmx_xl_u(RMX_IDX_accretion_disc_viscous_time_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_accretion_rate_msun_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    LPXLOPER12 s[] = {std_dev_mass_msun};
    return rmx_xl_u(RMX_IDX_accretion_eddington_accretion_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_luminosity_erg_s_u(LPXLOPER12 mass_msun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun};
    LPXLOPER12 s[] = {std_dev_mass_msun};
    return rmx_xl_u(RMX_IDX_accretion_eddington_luminosity_erg_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_flux_u(LPXLOPER12 mass_msun, LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 radius_rg, LPXLOPER12 inner_radius_rg, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_accretion_rate_msun_yr, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 std_dev_inner_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_accretion_rate_msun_yr, std_dev_radius_rg, std_dev_inner_radius_rg};
    return rmx_xl_u(RMX_IDX_accretion_thin_disc_flux, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_temperature_u(LPXLOPER12 mass_msun, LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 radius_rg, LPXLOPER12 inner_radius_rg, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_accretion_rate_msun_yr, LPXLOPER12 std_dev_radius_rg, LPXLOPER12 std_dev_inner_radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_accretion_rate_msun_yr, std_dev_radius_rg, std_dev_inner_radius_rg};
    return rmx_xl_u(RMX_IDX_accretion_thin_disc_temperature, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_toomre_q_gas_u(LPXLOPER12 sound_speed, LPXLOPER12 epicyclic_frequency, LPXLOPER12 surface_density, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 std_dev_epicyclic_frequency, LPXLOPER12 std_dev_surface_density, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {sound_speed, epicyclic_frequency, surface_density};
    LPXLOPER12 s[] = {std_dev_sound_speed, std_dev_epicyclic_frequency, std_dev_surface_density};
    return rmx_xl_u(RMX_IDX_accretion_toomre_q_gas, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_outflow_speed_km_s_u(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 eddington_ratio, LPXLOPER12 gas_fraction_ratio, LPXLOPER12 adiabatic_index, LPXLOPER12 std_dev_velocity_dispersion_km_s, LPXLOPER12 std_dev_eddington_ratio, LPXLOPER12 std_dev_gas_fraction_ratio, LPXLOPER12 std_dev_adiabatic_index, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index};
    LPXLOPER12 s[] = {std_dev_velocity_dispersion_km_s, std_dev_eddington_ratio, std_dev_gas_fraction_ratio, std_dev_adiabatic_index};
    return rmx_xl_u(RMX_IDX_winds_energy_driven_outflow_speed_km_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_shell_speed_km_s_u(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 eddington_ratio, LPXLOPER12 gas_fraction_ratio, LPXLOPER12 std_dev_velocity_dispersion_km_s, LPXLOPER12 std_dev_eddington_ratio, LPXLOPER12 std_dev_gas_fraction_ratio, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio};
    LPXLOPER12 s[] = {std_dev_velocity_dispersion_km_s, std_dev_eddington_ratio, std_dev_gas_fraction_ratio};
    return rmx_xl_u(RMX_IDX_winds_energy_driven_shell_speed_km_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_momentum_driven_critical_mass_msun_u(LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 gas_fraction, LPXLOPER12 std_dev_velocity_dispersion_km_s, LPXLOPER12 std_dev_gas_fraction, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {velocity_dispersion_km_s, gas_fraction};
    LPXLOPER12 s[] = {std_dev_velocity_dispersion_km_s, std_dev_gas_fraction};
    return rmx_xl_u(RMX_IDX_winds_momentum_driven_critical_mass_msun, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_black_hole_growth_rate_msun_yr_u(LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 std_dev_accretion_rate_msun_yr, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {accretion_rate_msun_yr};
    LPXLOPER12 s[] = {std_dev_accretion_rate_msun_yr};
    return rmx_xl_u(RMX_IDX_subgrid_black_hole_growth_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_capped_bondi_rate_msun_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 density, LPXLOPER12 sound_speed, LPXLOPER12 relative_speed, LPXLOPER12 boost_factor, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_density, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 std_dev_relative_speed, LPXLOPER12 std_dev_boost_factor, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, density, sound_speed, relative_speed, boost_factor};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_density, std_dev_sound_speed, std_dev_relative_speed, std_dev_boost_factor};
    return rmx_xl_u(RMX_IDX_subgrid_capped_bondi_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_density_boost_factor_u(LPXLOPER12 hydrogen_density_cm3, LPXLOPER12 std_dev_hydrogen_density_cm3, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {hydrogen_density_cm3};
    LPXLOPER12 s[] = {std_dev_hydrogen_density_cm3};
    return rmx_xl_u(RMX_IDX_subgrid_density_boost_factor, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_rotation_limited_accretion_factor_u(LPXLOPER12 sound_speed, LPXLOPER12 rotation_speed, LPXLOPER12 viscosity_parameter, LPXLOPER12 std_dev_sound_speed, LPXLOPER12 std_dev_rotation_speed, LPXLOPER12 std_dev_viscosity_parameter)
{
    LPXLOPER12 a[] = {sound_speed, rotation_speed, viscosity_parameter};
    LPXLOPER12 s[] = {std_dev_sound_speed, std_dev_rotation_speed, std_dev_viscosity_parameter};
    return rmx_xl_u(RMX_IDX_subgrid_rotation_limited_accretion_factor, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_thermal_feedback_power_erg_s_u(LPXLOPER12 accretion_rate_msun_yr, LPXLOPER12 std_dev_accretion_rate_msun_yr, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {accretion_rate_msun_yr};
    LPXLOPER12 s[] = {std_dev_accretion_rate_msun_yr};
    return rmx_xl_u(RMX_IDX_subgrid_thermal_feedback_power_erg_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_debris_energy_spread_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_debris_energy_spread, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_rate_msun_yr_u(LPXLOPER12 time_yr, LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_time_yr, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {time_yr, mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_time_yr, std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_fallback_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_time_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_fallback_time_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_hills_mass_msun_u(LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_hills_mass_msun, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_eddington_ratio_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_peak_fallback_eddington_ratio, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_rate_msun_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_peak_fallback_rate_msun_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_penetration_factor_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 pericentre_radius, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 std_dev_pericentre_radius, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun, std_dev_pericentre_radius};
    return rmx_xl_u(RMX_IDX_tde_penetration_factor, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_super_eddington_end_time_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_super_eddington_end_time_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_tidal_radius, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius_rg_u(LPXLOPER12 mass_msun, LPXLOPER12 star_mass_msun, LPXLOPER12 star_radius_rsun, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_star_mass_msun, LPXLOPER12 std_dev_star_radius_rsun, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, star_mass_msun, star_radius_rsun};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_star_mass_msun, std_dev_star_radius_rsun};
    return rmx_xl_u(RMX_IDX_tde_tidal_radius_rg, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_chirp_mass_msun_u(LPXLOPER12 mass1_msun, LPXLOPER12 mass2_msun, LPXLOPER12 std_dev_mass1_msun, LPXLOPER12 std_dev_mass2_msun)
{
    LPXLOPER12 a[] = {mass1_msun, mass2_msun};
    LPXLOPER12 s[] = {std_dev_mass1_msun, std_dev_mass2_msun};
    return rmx_xl_u(RMX_IDX_binary_chirp_mass_msun, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_eccentricity_enhancement_u(LPXLOPER12 eccentricity, LPXLOPER12 std_dev_eccentricity)
{
    LPXLOPER12 a[] = {eccentricity};
    LPXLOPER12 s[] = {std_dev_eccentricity};
    return rmx_xl_u(RMX_IDX_binary_eccentricity_enhancement, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_merger_time_yr_u(LPXLOPER12 mass1_msun, LPXLOPER12 mass2_msun, LPXLOPER12 semi_major_axis_pc, LPXLOPER12 eccentricity, LPXLOPER12 std_dev_mass1_msun, LPXLOPER12 std_dev_mass2_msun, LPXLOPER12 std_dev_semi_major_axis_pc, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity};
    LPXLOPER12 s[] = {std_dev_mass1_msun, std_dev_mass2_msun, std_dev_semi_major_axis_pc, std_dev_eccentricity};
    return rmx_xl_u(RMX_IDX_binary_merger_time_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_stellar_hardening_time_yr_u(LPXLOPER12 semi_major_axis_pc, LPXLOPER12 stellar_density_msun_pc3, LPXLOPER12 velocity_dispersion_km_s, LPXLOPER12 hardening_rate, LPXLOPER12 std_dev_semi_major_axis_pc, LPXLOPER12 std_dev_stellar_density_msun_pc3, LPXLOPER12 std_dev_velocity_dispersion_km_s, LPXLOPER12 std_dev_hardening_rate, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate};
    LPXLOPER12 s[] = {std_dev_semi_major_axis_pc, std_dev_stellar_density_msun_pc3, std_dev_velocity_dispersion_km_s, std_dev_hardening_rate};
    return rmx_xl_u(RMX_IDX_binary_stellar_hardening_time_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_background_characteristic_strain_u(LPXLOPER12 frequency_hz, LPXLOPER12 amplitude, LPXLOPER12 reference_frequency_hz, LPXLOPER12 spectral_exponent, LPXLOPER12 std_dev_frequency_hz, LPXLOPER12 std_dev_amplitude, LPXLOPER12 std_dev_reference_frequency_hz, LPXLOPER12 std_dev_spectral_exponent)
{
    LPXLOPER12 a[] = {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent};
    LPXLOPER12 s[] = {std_dev_frequency_hz, std_dev_amplitude, std_dev_reference_frequency_hz, std_dev_spectral_exponent};
    return rmx_xl_u(RMX_IDX_gw_background_characteristic_strain, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_gw_frequency_hz_u(LPXLOPER12 orbital_period_yr, LPXLOPER12 redshift, LPXLOPER12 std_dev_orbital_period_yr, LPXLOPER12 std_dev_redshift, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {orbital_period_yr, redshift};
    LPXLOPER12 s[] = {std_dev_orbital_period_yr, std_dev_redshift};
    return rmx_xl_u(RMX_IDX_gw_gw_frequency_hz, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_hellings_downs_u(LPXLOPER12 separation_rad, LPXLOPER12 std_dev_separation_rad)
{
    LPXLOPER12 a[] = {separation_rad};
    LPXLOPER12 s[] = {std_dev_separation_rad};
    return rmx_xl_u(RMX_IDX_gw_hellings_downs, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_strain_amplitude_face_on_u(LPXLOPER12 chirp_mass_msun, LPXLOPER12 gw_frequency_hz, LPXLOPER12 distance_mpc, LPXLOPER12 std_dev_chirp_mass_msun, LPXLOPER12 std_dev_gw_frequency_hz, LPXLOPER12 std_dev_distance_mpc, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {chirp_mass_msun, gw_frequency_hz, distance_mpc};
    LPXLOPER12 s[] = {std_dev_chirp_mass_msun, std_dev_gw_frequency_hz, std_dev_distance_mpc};
    return rmx_xl_u(RMX_IDX_gw_strain_amplitude_face_on, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_mass_fraction_u(LPXLOPER12 mass_ratio, LPXLOPER12 spin1_parallel, LPXLOPER12 spin2_parallel, LPXLOPER12 std_dev_mass_ratio, LPXLOPER12 std_dev_spin1_parallel, LPXLOPER12 std_dev_spin2_parallel, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1_parallel, spin2_parallel};
    LPXLOPER12 s[] = {std_dev_mass_ratio, std_dev_spin1_parallel, std_dev_spin2_parallel};
    return rmx_xl_u(RMX_IDX_remnant_final_mass_fraction, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin_u(LPXLOPER12 mass_ratio, LPXLOPER12 spin1, LPXLOPER12 spin2, LPXLOPER12 tilt1_rad, LPXLOPER12 tilt2_rad, LPXLOPER12 delta_phi_rad, LPXLOPER12 std_dev_mass_ratio, LPXLOPER12 std_dev_spin1, LPXLOPER12 std_dev_spin2, LPXLOPER12 std_dev_tilt1_rad, LPXLOPER12 std_dev_tilt2_rad, LPXLOPER12 std_dev_delta_phi_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad};
    LPXLOPER12 s[] = {std_dev_mass_ratio, std_dev_spin1, std_dev_spin2, std_dev_tilt1_rad, std_dev_tilt2_rad, std_dev_delta_phi_rad};
    return rmx_xl_u(RMX_IDX_remnant_final_spin, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin_aligned_u(LPXLOPER12 mass_ratio, LPXLOPER12 spin1_parallel, LPXLOPER12 spin2_parallel, LPXLOPER12 std_dev_mass_ratio, LPXLOPER12 std_dev_spin1_parallel, LPXLOPER12 std_dev_spin2_parallel, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1_parallel, spin2_parallel};
    LPXLOPER12 s[] = {std_dev_mass_ratio, std_dev_spin1_parallel, std_dev_spin2_parallel};
    return rmx_xl_u(RMX_IDX_remnant_final_spin_aligned, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_frequency_hz_u(LPXLOPER12 mode_key, LPXLOPER12 mass_final_msun, LPXLOPER12 spin_final, LPXLOPER12 std_dev_mass_final_msun, LPXLOPER12 std_dev_spin_final, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mode_key, mass_final_msun, spin_final};
    LPXLOPER12 s[] = {std_dev_mass_final_msun, std_dev_spin_final};
    return rmx_xl_u(RMX_IDX_remnant_qnm_frequency_hz, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_quality_factor_u(LPXLOPER12 mode_key, LPXLOPER12 spin_final, LPXLOPER12 std_dev_spin_final)
{
    LPXLOPER12 a[] = {mode_key, spin_final};
    LPXLOPER12 s[] = {std_dev_spin_final};
    return rmx_xl_u(RMX_IDX_remnant_qnm_quality_factor, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_recoil_speed_km_s_u(LPXLOPER12 mass_ratio, LPXLOPER12 spin1, LPXLOPER12 spin2, LPXLOPER12 tilt1_rad, LPXLOPER12 tilt2_rad, LPXLOPER12 delta_phi_rad, LPXLOPER12 phase_rad, LPXLOPER12 std_dev_mass_ratio, LPXLOPER12 std_dev_spin1, LPXLOPER12 std_dev_spin2, LPXLOPER12 std_dev_tilt1_rad, LPXLOPER12 std_dev_tilt2_rad, LPXLOPER12 std_dev_delta_phi_rad, LPXLOPER12 std_dev_phase_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad};
    LPXLOPER12 s[] = {std_dev_mass_ratio, std_dev_spin1, std_dev_spin2, std_dev_tilt1_rad, std_dev_tilt2_rad, std_dev_delta_phi_rad, std_dev_phase_rad};
    return rmx_xl_u(RMX_IDX_remnant_recoil_speed_km_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_eccentric_anomaly_rad_u(LPXLOPER12 mean_anomaly_rad, LPXLOPER12 eccentricity, LPXLOPER12 std_dev_mean_anomaly_rad, LPXLOPER12 std_dev_eccentricity)
{
    LPXLOPER12 a[] = {mean_anomaly_rad, eccentricity};
    LPXLOPER12 s[] = {std_dev_mean_anomaly_rad, std_dev_eccentricity};
    return rmx_xl_u(RMX_IDX_orbit_eccentric_anomaly_rad, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_orbital_period_yr_u(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_semi_major_axis_au, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_semi_major_axis_au};
    return rmx_xl_u(RMX_IDX_orbit_orbital_period_yr, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_radial_velocity_km_s_u(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_semi_major_axis_au, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_inclination_rad, LPXLOPER12 std_dev_pericentre_rad, LPXLOPER12 std_dev_eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_semi_major_axis_au, std_dev_eccentricity, std_dev_inclination_rad, std_dev_pericentre_rad, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_radial_velocity_km_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_relativistic_redshift_u(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_semi_major_axis_au, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_semi_major_axis_au, std_dev_eccentricity, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_relativistic_redshift, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_roemer_delay_s_u(LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_semi_major_axis_au, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_inclination_rad, LPXLOPER12 std_dev_pericentre_rad, LPXLOPER12 std_dev_eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_semi_major_axis_au, std_dev_eccentricity, std_dev_inclination_rad, std_dev_pericentre_rad, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_roemer_delay_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_schwarzschild_precession_rad_u(LPXLOPER12 mass_msun, LPXLOPER12 semi_major_axis_au, LPXLOPER12 eccentricity, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_semi_major_axis_au, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, semi_major_axis_au, eccentricity};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_semi_major_axis_au, std_dev_eccentricity};
    return rmx_xl_u(RMX_IDX_orbit_schwarzschild_precession_rad, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_shapiro_delay_s_u(LPXLOPER12 mass_msun, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_mass_msun, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_inclination_rad, LPXLOPER12 std_dev_pericentre_rad, LPXLOPER12 std_dev_eccentric_anomaly_rad, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_mass_msun, std_dev_eccentricity, std_dev_inclination_rad, std_dev_pericentre_rad, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_shapiro_delay_s, a, s, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_east_arcsec_u(LPXLOPER12 semi_major_axis_arcsec, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 node_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_semi_major_axis_arcsec, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_inclination_rad, LPXLOPER12 std_dev_node_rad, LPXLOPER12 std_dev_pericentre_rad, LPXLOPER12 std_dev_eccentric_anomaly_rad)
{
    LPXLOPER12 a[] = {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_semi_major_axis_arcsec, std_dev_eccentricity, std_dev_inclination_rad, std_dev_node_rad, std_dev_pericentre_rad, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_sky_offset_east_arcsec, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_north_arcsec_u(LPXLOPER12 semi_major_axis_arcsec, LPXLOPER12 eccentricity, LPXLOPER12 inclination_rad, LPXLOPER12 node_rad, LPXLOPER12 pericentre_rad, LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 std_dev_semi_major_axis_arcsec, LPXLOPER12 std_dev_eccentricity, LPXLOPER12 std_dev_inclination_rad, LPXLOPER12 std_dev_node_rad, LPXLOPER12 std_dev_pericentre_rad, LPXLOPER12 std_dev_eccentric_anomaly_rad)
{
    LPXLOPER12 a[] = {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad};
    LPXLOPER12 s[] = {std_dev_semi_major_axis_arcsec, std_dev_eccentricity, std_dev_inclination_rad, std_dev_node_rad, std_dev_pericentre_rad, std_dev_eccentric_anomaly_rad};
    return rmx_xl_u(RMX_IDX_orbit_sky_offset_north_arcsec, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_true_anomaly_rad_u(LPXLOPER12 eccentric_anomaly_rad, LPXLOPER12 eccentricity, LPXLOPER12 std_dev_eccentric_anomaly_rad, LPXLOPER12 std_dev_eccentricity)
{
    LPXLOPER12 a[] = {eccentric_anomaly_rad, eccentricity};
    LPXLOPER12 s[] = {std_dev_eccentric_anomaly_rad, std_dev_eccentricity};
    return rmx_xl_u(RMX_IDX_orbit_true_anomaly_rad, a, s, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_gravitational_radius_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_kerr_gravitational_radius, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_horizon_radius_rg_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_horizon_radius_rg, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_efficiency_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_isco_efficiency, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_isco_radius_rg_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_isco_radius_rg, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbit_specific_energy_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_orbit_specific_energy, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_orbital_frequency_hz_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_kerr_orbital_frequency_hz, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_photon_orbit_radius_rg_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_photon_orbit_radius_rg, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_radial_epicyclic_frequency_hz_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_kerr_radial_epicyclic_frequency_hz, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_spin_from_isco_efficiency_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_kerr_spin_from_isco_efficiency, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_kerr_vertical_epicyclic_frequency_hz_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_kerr_vertical_epicyclic_frequency_hz, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_accretion_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_bondi_accretion_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_eigenvalue_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_accretion_bondi_eigenvalue, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_hoyle_lyttleton_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_bondi_hoyle_lyttleton_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_bondi_radius_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_bondi_radius, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_disc_viscous_time_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_disc_viscous_time_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_accretion_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_eddington_accretion_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_eddington_luminosity_erg_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_eddington_luminosity_erg_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_flux_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_thin_disc_flux, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_thin_disc_temperature_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_thin_disc_temperature, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_accretion_toomre_q_gas_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_accretion_toomre_q_gas, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_outflow_speed_km_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_winds_energy_driven_outflow_speed_km_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_energy_driven_shell_speed_km_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_winds_energy_driven_shell_speed_km_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_winds_momentum_driven_critical_mass_msun_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_winds_momentum_driven_critical_mass_msun, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_black_hole_growth_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_subgrid_black_hole_growth_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_capped_bondi_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_subgrid_capped_bondi_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_density_boost_factor_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_subgrid_density_boost_factor, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_rotation_limited_accretion_factor_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_subgrid_rotation_limited_accretion_factor, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_subgrid_thermal_feedback_power_erg_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_subgrid_thermal_feedback_power_erg_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_debris_energy_spread_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_debris_energy_spread, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_fallback_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_fallback_time_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_fallback_time_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_hills_mass_msun_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_hills_mass_msun, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_eddington_ratio_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_peak_fallback_eddington_ratio, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_peak_fallback_rate_msun_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_peak_fallback_rate_msun_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_penetration_factor_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_penetration_factor, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_super_eddington_end_time_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_super_eddington_end_time_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_tidal_radius, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_tde_tidal_radius_rg_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_tde_tidal_radius_rg, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_chirp_mass_msun_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_binary_chirp_mass_msun, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_eccentricity_enhancement_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_binary_eccentricity_enhancement, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_merger_time_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_binary_merger_time_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_binary_stellar_hardening_time_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_binary_stellar_hardening_time_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_background_characteristic_strain_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_gw_background_characteristic_strain, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_gw_frequency_hz_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_gw_gw_frequency_hz, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_hellings_downs_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_gw_hellings_downs, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_gw_strain_amplitude_face_on_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_gw_strain_amplitude_face_on, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_mass_fraction_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_remnant_final_mass_fraction, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_remnant_final_spin, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_final_spin_aligned_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_remnant_final_spin_aligned, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_frequency_hz_p(LPXLOPER12 mode_key, LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_remnant_qnm_frequency_hz, mode_key, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_qnm_quality_factor_p(LPXLOPER12 mode_key, LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_remnant_qnm_quality_factor, mode_key, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_remnant_recoil_speed_km_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_remnant_recoil_speed_km_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_eccentric_anomaly_rad_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_orbit_eccentric_anomaly_rad, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_orbital_period_yr_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_orbital_period_yr, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_radial_velocity_km_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_radial_velocity_km_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_relativistic_redshift_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_relativistic_redshift, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_roemer_delay_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_roemer_delay_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_schwarzschild_precession_rad_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_schwarzschild_precession_rad, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_shapiro_delay_s_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation, LPXLOPER12 settings)
{
    return rmx_xl_propagate(RMX_IDX_orbit_shapiro_delay_s, NULL, values, std_devs, correlation, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_east_arcsec_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_orbit_sky_offset_east_arcsec, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_sky_offset_north_arcsec_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_orbit_sky_offset_north_arcsec, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_orbit_true_anomaly_rad_p(LPXLOPER12 values, LPXLOPER12 std_devs, LPXLOPER12 correlation)
{
    return rmx_xl_propagate(RMX_IDX_orbit_true_anomaly_rad, NULL, values, std_devs, correlation, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_horizon_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_batch(RMX_IDX_kerr_horizon_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_isco_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_batch(RMX_IDX_kerr_isco_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_photon_orbit_radius_rg(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_batch(RMX_IDX_kerr_photon_orbit_radius_rg, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_isco_efficiency(LPXLOPER12 spin)
{
    LPXLOPER12 a[] = {spin};
    return rmx_xl_batch(RMX_IDX_kerr_isco_efficiency, a, NULL);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_orbital_frequency_hz_with(LPXLOPER12 mass_msun, LPXLOPER12 spin, LPXLOPER12 radius_rg, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {mass_msun, spin, radius_rg};
    return rmx_xl_batch(RMX_IDX_kerr_orbital_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_gw_frequency_hz_with(LPXLOPER12 orbital_period_yr, LPXLOPER12 redshift, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {orbital_period_yr, redshift};
    return rmx_xl_batch(RMX_IDX_gw_gw_frequency_hz, a, settings);
}

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_batch_strain_amplitude_face_on_with(LPXLOPER12 chirp_mass_msun, LPXLOPER12 gw_frequency_hz, LPXLOPER12 distance_mpc, LPXLOPER12 settings)
{
    LPXLOPER12 a[] = {chirp_mass_msun, gw_frequency_hz, distance_mpc};
    return rmx_xl_batch(RMX_IDX_gw_strain_amplitude_face_on, a, settings);
}

