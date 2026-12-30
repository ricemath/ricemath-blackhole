/* Written by tools/gen_cobol.py from capi/include/ricemath_blackhole.h. Do not edit. */
#include "../../capi/include/ricemath_blackhole.h"

/* COBOL cannot pass a struct by value: these shims take the pairs (value, std_dev) as a table. */
int32_t rmcb_kerr_gravitational_radius_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_gravitational_radius_u(settings, in[0], out, detail); }
int32_t rmcb_kerr_horizon_radius_rg_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_horizon_radius_rg_u(in[0], out, detail); }
int32_t rmcb_kerr_isco_radius_rg_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_isco_radius_rg_u(in[0], out, detail); }
int32_t rmcb_kerr_photon_orbit_radius_rg_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_photon_orbit_radius_rg_u(in[0], out, detail); }
int32_t rmcb_kerr_orbit_specific_energy_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_orbit_specific_energy_u(in[0], in[1], out, detail); }
int32_t rmcb_kerr_isco_efficiency_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_isco_efficiency_u(in[0], out, detail); }
int32_t rmcb_kerr_orbital_frequency_hz_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_orbital_frequency_hz_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_kerr_radial_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_kerr_vertical_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_kerr_spin_from_isco_efficiency_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_kerr_spin_from_isco_efficiency_u(in[0], out, detail); }
int32_t rmcb_accretion_eddington_luminosity_erg_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_eddington_luminosity_erg_s_u(settings, in[0], out, detail); }
int32_t rmcb_accretion_eddington_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(settings, in[0], out, detail); }
int32_t rmcb_accretion_thin_disc_flux_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_thin_disc_flux_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_accretion_thin_disc_temperature_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_thin_disc_temperature_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_accretion_disc_viscous_time_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_disc_viscous_time_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_accretion_toomre_q_gas_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_toomre_q_gas_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_accretion_bondi_radius_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_bondi_radius_u(settings, in[0], in[1], out, detail); }
int32_t rmcb_accretion_bondi_eigenvalue_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_bondi_eigenvalue_u(in[0], out, detail); }
int32_t rmcb_accretion_bondi_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_winds_momentum_driven_critical_mass_msun_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_winds_momentum_driven_critical_mass_msun_u(settings, in[0], in[1], out, detail); }
int32_t rmcb_winds_energy_driven_shell_speed_km_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_winds_energy_driven_shell_speed_km_s_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_winds_energy_driven_outflow_speed_km_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_subgrid_capped_bondi_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(settings, in[0], in[1], in[2], in[3], in[4], out, detail); }
int32_t rmcb_subgrid_rotation_limited_accretion_factor_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_subgrid_rotation_limited_accretion_factor_u(in[0], in[1], in[2], out, detail); }
int32_t rmcb_subgrid_density_boost_factor_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_subgrid_density_boost_factor_u(settings, in[0], out, detail); }
int32_t rmcb_subgrid_thermal_feedback_power_erg_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(settings, in[0], out, detail); }
int32_t rmcb_subgrid_black_hole_growth_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(settings, in[0], out, detail); }
int32_t rmcb_tde_tidal_radius_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_tidal_radius_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_tidal_radius_rg_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_tidal_radius_rg_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_penetration_factor_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_penetration_factor_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_tde_hills_mass_msun_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_hills_mass_msun_u(settings, in[0], in[1], out, detail); }
int32_t rmcb_tde_debris_energy_spread_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_debris_energy_spread_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_fallback_time_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_fallback_time_yr_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_peak_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_peak_fallback_rate_msun_yr_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_fallback_rate_msun_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_tde_peak_fallback_eddington_ratio_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_peak_fallback_eddington_ratio_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_tde_super_eddington_end_time_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_tde_super_eddington_end_time_yr_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_binary_chirp_mass_msun_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_binary_chirp_mass_msun_u(in[0], in[1], out, detail); }
int32_t rmcb_binary_eccentricity_enhancement_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_binary_eccentricity_enhancement_u(in[0], out, detail); }
int32_t rmcb_binary_merger_time_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_binary_merger_time_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_binary_stellar_hardening_time_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_binary_stellar_hardening_time_yr_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_gw_gw_frequency_hz_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_gw_gw_frequency_hz_u(settings, in[0], in[1], out, detail); }
int32_t rmcb_gw_strain_amplitude_face_on_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_gw_strain_amplitude_face_on_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_gw_background_characteristic_strain_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_gw_background_characteristic_strain_u(in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_gw_hellings_downs_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_gw_hellings_downs_u(in[0], out, detail); }
int32_t rmcb_remnant_final_spin_aligned_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_final_spin_aligned_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_remnant_final_spin_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_final_spin_u(settings, in[0], in[1], in[2], in[3], in[4], in[5], out, detail); }
int32_t rmcb_remnant_final_mass_fraction_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_final_mass_fraction_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_remnant_recoil_speed_km_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_recoil_speed_km_s_u(settings, in[0], in[1], in[2], in[3], in[4], in[5], in[6], out, detail); }
int32_t rmcb_orbit_orbital_period_yr_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_orbital_period_yr_u(settings, in[0], in[1], out, detail); }
int32_t rmcb_orbit_eccentric_anomaly_rad_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_eccentric_anomaly_rad_u(in[0], in[1], out, detail); }
int32_t rmcb_orbit_true_anomaly_rad_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_true_anomaly_rad_u(in[0], in[1], out, detail); }
int32_t rmcb_orbit_sky_offset_north_arcsec_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_sky_offset_north_arcsec_u(in[0], in[1], in[2], in[3], in[4], in[5], out, detail); }
int32_t rmcb_orbit_sky_offset_east_arcsec_u(const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_sky_offset_east_arcsec_u(in[0], in[1], in[2], in[3], in[4], in[5], out, detail); }
int32_t rmcb_orbit_radial_velocity_km_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_radial_velocity_km_s_u(settings, in[0], in[1], in[2], in[3], in[4], in[5], out, detail); }
int32_t rmcb_orbit_schwarzschild_precession_rad_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_schwarzschild_precession_rad_u(settings, in[0], in[1], in[2], out, detail); }
int32_t rmcb_orbit_relativistic_redshift_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_relativistic_redshift_u(settings, in[0], in[1], in[2], in[3], out, detail); }
int32_t rmcb_orbit_roemer_delay_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_roemer_delay_s_u(settings, in[0], in[1], in[2], in[3], in[4], out, detail); }
int32_t rmcb_orbit_shapiro_delay_s_u(const rm_blackhole_settings* settings, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_orbit_shapiro_delay_s_u(settings, in[0], in[1], in[2], in[3], in[4], out, detail); }
int32_t rmcb_remnant_qnm_frequency_hz_u(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_qnm_frequency_hz_u(settings, mode_key, mode_key_len, in[0], in[1], out, detail); }
int32_t rmcb_remnant_qnm_quality_factor_u(const uint8_t* mode_key, size_t mode_key_len, const rm_blackhole_measured* in, rm_blackhole_uncertain* out, rm_blackhole_detail* detail)
{ return rm_blackhole_remnant_qnm_quality_factor_u(mode_key, mode_key_len, in[0], out, detail); }
