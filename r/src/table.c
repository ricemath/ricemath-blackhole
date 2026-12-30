/* Written by tools/gen_rwrap.py from capi/include/ricemath_blackhole.h. Do not edit. */
#include "rmb.h"


const rmb_fn rmb_table[] = {
    {"kerr_gravitational_radius", 1, 0, 101, 101, (rmb_any)rm_blackhole_kerr_gravitational_radius_with, (rmb_any)rm_blackhole_kerr_gravitational_radius_u},
    {"kerr_horizon_radius_rg", 1, 0, 1, 1, (rmb_any)rm_blackhole_kerr_horizon_radius_rg, (rmb_any)rm_blackhole_kerr_horizon_radius_rg_u},
    {"kerr_isco_efficiency", 1, 0, 1, 1, (rmb_any)rm_blackhole_kerr_isco_efficiency, (rmb_any)rm_blackhole_kerr_isco_efficiency_u},
    {"kerr_isco_radius_rg", 1, 0, 1, 1, (rmb_any)rm_blackhole_kerr_isco_radius_rg, (rmb_any)rm_blackhole_kerr_isco_radius_rg_u},
    {"kerr_orbit_specific_energy", 2, 0, 2, 2, (rmb_any)rm_blackhole_kerr_orbit_specific_energy, (rmb_any)rm_blackhole_kerr_orbit_specific_energy_u},
    {"kerr_orbital_frequency_hz", 3, 0, 103, 103, (rmb_any)rm_blackhole_kerr_orbital_frequency_hz_with, (rmb_any)rm_blackhole_kerr_orbital_frequency_hz_u},
    {"kerr_photon_orbit_radius_rg", 1, 0, 1, 1, (rmb_any)rm_blackhole_kerr_photon_orbit_radius_rg, (rmb_any)rm_blackhole_kerr_photon_orbit_radius_rg_u},
    {"kerr_radial_epicyclic_frequency_hz", 3, 0, 103, 103, (rmb_any)rm_blackhole_kerr_radial_epicyclic_frequency_hz_with, (rmb_any)rm_blackhole_kerr_radial_epicyclic_frequency_hz_u},
    {"kerr_spin_from_isco_efficiency", 1, 0, 1, 1, (rmb_any)rm_blackhole_kerr_spin_from_isco_efficiency, (rmb_any)rm_blackhole_kerr_spin_from_isco_efficiency_u},
    {"kerr_vertical_epicyclic_frequency_hz", 3, 0, 103, 103, (rmb_any)rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with, (rmb_any)rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u},
    {"accretion_bondi_accretion_rate_msun_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with, (rmb_any)rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u},
    {"accretion_bondi_eigenvalue", 1, 0, 1, 1, (rmb_any)rm_blackhole_accretion_bondi_eigenvalue, (rmb_any)rm_blackhole_accretion_bondi_eigenvalue_u},
    {"accretion_bondi_hoyle_lyttleton_rate_msun_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with, (rmb_any)rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u},
    {"accretion_bondi_radius", 2, 0, 102, 102, (rmb_any)rm_blackhole_accretion_bondi_radius_with, (rmb_any)rm_blackhole_accretion_bondi_radius_u},
    {"accretion_disc_viscous_time_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_accretion_disc_viscous_time_yr_with, (rmb_any)rm_blackhole_accretion_disc_viscous_time_yr_u},
    {"accretion_eddington_accretion_rate_msun_yr", 1, 0, 101, 101, (rmb_any)rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with, (rmb_any)rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u},
    {"accretion_eddington_luminosity_erg_s", 1, 0, 101, 101, (rmb_any)rm_blackhole_accretion_eddington_luminosity_erg_s_with, (rmb_any)rm_blackhole_accretion_eddington_luminosity_erg_s_u},
    {"accretion_thin_disc_flux", 4, 0, 104, 104, (rmb_any)rm_blackhole_accretion_thin_disc_flux_with, (rmb_any)rm_blackhole_accretion_thin_disc_flux_u},
    {"accretion_thin_disc_temperature", 4, 0, 104, 104, (rmb_any)rm_blackhole_accretion_thin_disc_temperature_with, (rmb_any)rm_blackhole_accretion_thin_disc_temperature_u},
    {"accretion_toomre_q_gas", 3, 0, 103, 103, (rmb_any)rm_blackhole_accretion_toomre_q_gas_with, (rmb_any)rm_blackhole_accretion_toomre_q_gas_u},
    {"winds_energy_driven_outflow_speed_km_s", 4, 0, 104, 104, (rmb_any)rm_blackhole_winds_energy_driven_outflow_speed_km_s_with, (rmb_any)rm_blackhole_winds_energy_driven_outflow_speed_km_s_u},
    {"winds_energy_driven_shell_speed_km_s", 3, 0, 103, 103, (rmb_any)rm_blackhole_winds_energy_driven_shell_speed_km_s_with, (rmb_any)rm_blackhole_winds_energy_driven_shell_speed_km_s_u},
    {"winds_momentum_driven_critical_mass_msun", 2, 0, 102, 102, (rmb_any)rm_blackhole_winds_momentum_driven_critical_mass_msun_with, (rmb_any)rm_blackhole_winds_momentum_driven_critical_mass_msun_u},
    {"subgrid_black_hole_growth_rate_msun_yr", 1, 0, 101, 101, (rmb_any)rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with, (rmb_any)rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u},
    {"subgrid_capped_bondi_rate_msun_yr", 5, 0, 105, 105, (rmb_any)rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with, (rmb_any)rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u},
    {"subgrid_density_boost_factor", 1, 0, 101, 101, (rmb_any)rm_blackhole_subgrid_density_boost_factor_with, (rmb_any)rm_blackhole_subgrid_density_boost_factor_u},
    {"subgrid_rotation_limited_accretion_factor", 3, 0, 3, 3, (rmb_any)rm_blackhole_subgrid_rotation_limited_accretion_factor, (rmb_any)rm_blackhole_subgrid_rotation_limited_accretion_factor_u},
    {"subgrid_thermal_feedback_power_erg_s", 1, 0, 101, 101, (rmb_any)rm_blackhole_subgrid_thermal_feedback_power_erg_s_with, (rmb_any)rm_blackhole_subgrid_thermal_feedback_power_erg_s_u},
    {"tde_debris_energy_spread", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_debris_energy_spread_with, (rmb_any)rm_blackhole_tde_debris_energy_spread_u},
    {"tde_fallback_rate_msun_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_tde_fallback_rate_msun_yr_with, (rmb_any)rm_blackhole_tde_fallback_rate_msun_yr_u},
    {"tde_fallback_time_yr", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_fallback_time_yr_with, (rmb_any)rm_blackhole_tde_fallback_time_yr_u},
    {"tde_hills_mass_msun", 2, 0, 102, 102, (rmb_any)rm_blackhole_tde_hills_mass_msun_with, (rmb_any)rm_blackhole_tde_hills_mass_msun_u},
    {"tde_peak_fallback_eddington_ratio", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_peak_fallback_eddington_ratio_with, (rmb_any)rm_blackhole_tde_peak_fallback_eddington_ratio_u},
    {"tde_peak_fallback_rate_msun_yr", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_peak_fallback_rate_msun_yr_with, (rmb_any)rm_blackhole_tde_peak_fallback_rate_msun_yr_u},
    {"tde_penetration_factor", 4, 0, 104, 104, (rmb_any)rm_blackhole_tde_penetration_factor_with, (rmb_any)rm_blackhole_tde_penetration_factor_u},
    {"tde_super_eddington_end_time_yr", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_super_eddington_end_time_yr_with, (rmb_any)rm_blackhole_tde_super_eddington_end_time_yr_u},
    {"tde_tidal_radius", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_tidal_radius_with, (rmb_any)rm_blackhole_tde_tidal_radius_u},
    {"tde_tidal_radius_rg", 3, 0, 103, 103, (rmb_any)rm_blackhole_tde_tidal_radius_rg_with, (rmb_any)rm_blackhole_tde_tidal_radius_rg_u},
    {"binary_chirp_mass_msun", 2, 0, 2, 2, (rmb_any)rm_blackhole_binary_chirp_mass_msun, (rmb_any)rm_blackhole_binary_chirp_mass_msun_u},
    {"binary_eccentricity_enhancement", 1, 0, 1, 1, (rmb_any)rm_blackhole_binary_eccentricity_enhancement, (rmb_any)rm_blackhole_binary_eccentricity_enhancement_u},
    {"binary_merger_time_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_binary_merger_time_yr_with, (rmb_any)rm_blackhole_binary_merger_time_yr_u},
    {"binary_stellar_hardening_time_yr", 4, 0, 104, 104, (rmb_any)rm_blackhole_binary_stellar_hardening_time_yr_with, (rmb_any)rm_blackhole_binary_stellar_hardening_time_yr_u},
    {"gw_background_characteristic_strain", 4, 0, 4, 4, (rmb_any)rm_blackhole_gw_background_characteristic_strain, (rmb_any)rm_blackhole_gw_background_characteristic_strain_u},
    {"gw_gw_frequency_hz", 2, 0, 102, 102, (rmb_any)rm_blackhole_gw_gw_frequency_hz_with, (rmb_any)rm_blackhole_gw_gw_frequency_hz_u},
    {"gw_hellings_downs", 1, 0, 1, 1, (rmb_any)rm_blackhole_gw_hellings_downs, (rmb_any)rm_blackhole_gw_hellings_downs_u},
    {"gw_strain_amplitude_face_on", 3, 0, 103, 103, (rmb_any)rm_blackhole_gw_strain_amplitude_face_on_with, (rmb_any)rm_blackhole_gw_strain_amplitude_face_on_u},
    {"remnant_final_mass_fraction", 3, 0, 103, 103, (rmb_any)rm_blackhole_remnant_final_mass_fraction_with, (rmb_any)rm_blackhole_remnant_final_mass_fraction_u},
    {"remnant_final_spin", 6, 0, 106, 106, (rmb_any)rm_blackhole_remnant_final_spin_with, (rmb_any)rm_blackhole_remnant_final_spin_u},
    {"remnant_final_spin_aligned", 3, 0, 103, 103, (rmb_any)rm_blackhole_remnant_final_spin_aligned_with, (rmb_any)rm_blackhole_remnant_final_spin_aligned_u},
    {"remnant_qnm_frequency_hz", 2, 1, 112, 112, (rmb_any)rm_blackhole_remnant_qnm_frequency_hz_with, (rmb_any)rm_blackhole_remnant_qnm_frequency_hz_u},
    {"remnant_qnm_quality_factor", 1, 1, 11, 11, (rmb_any)rm_blackhole_remnant_qnm_quality_factor, (rmb_any)rm_blackhole_remnant_qnm_quality_factor_u},
    {"remnant_recoil_speed_km_s", 7, 0, 107, 107, (rmb_any)rm_blackhole_remnant_recoil_speed_km_s_with, (rmb_any)rm_blackhole_remnant_recoil_speed_km_s_u},
    {"orbit_eccentric_anomaly_rad", 2, 0, 2, 2, (rmb_any)rm_blackhole_orbit_eccentric_anomaly_rad, (rmb_any)rm_blackhole_orbit_eccentric_anomaly_rad_u},
    {"orbit_orbital_period_yr", 2, 0, 102, 102, (rmb_any)rm_blackhole_orbit_orbital_period_yr_with, (rmb_any)rm_blackhole_orbit_orbital_period_yr_u},
    {"orbit_radial_velocity_km_s", 6, 0, 106, 106, (rmb_any)rm_blackhole_orbit_radial_velocity_km_s_with, (rmb_any)rm_blackhole_orbit_radial_velocity_km_s_u},
    {"orbit_relativistic_redshift", 4, 0, 104, 104, (rmb_any)rm_blackhole_orbit_relativistic_redshift_with, (rmb_any)rm_blackhole_orbit_relativistic_redshift_u},
    {"orbit_roemer_delay_s", 5, 0, 105, 105, (rmb_any)rm_blackhole_orbit_roemer_delay_s_with, (rmb_any)rm_blackhole_orbit_roemer_delay_s_u},
    {"orbit_schwarzschild_precession_rad", 3, 0, 103, 103, (rmb_any)rm_blackhole_orbit_schwarzschild_precession_rad_with, (rmb_any)rm_blackhole_orbit_schwarzschild_precession_rad_u},
    {"orbit_shapiro_delay_s", 5, 0, 105, 105, (rmb_any)rm_blackhole_orbit_shapiro_delay_s_with, (rmb_any)rm_blackhole_orbit_shapiro_delay_s_u},
    {"orbit_sky_offset_east_arcsec", 6, 0, 6, 6, (rmb_any)rm_blackhole_orbit_sky_offset_east_arcsec, (rmb_any)rm_blackhole_orbit_sky_offset_east_arcsec_u},
    {"orbit_sky_offset_north_arcsec", 6, 0, 6, 6, (rmb_any)rm_blackhole_orbit_sky_offset_north_arcsec, (rmb_any)rm_blackhole_orbit_sky_offset_north_arcsec_u},
    {"orbit_true_anomaly_rad", 2, 0, 2, 2, (rmb_any)rm_blackhole_orbit_true_anomaly_rad, (rmb_any)rm_blackhole_orbit_true_anomaly_rad_u},
};
const int rmb_table_len = 62;

int rmb_plain(const rmb_fn *f, const void *s, const uint8_t *m, size_t ml, const double * v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    switch (f->plain_kind) {
    case 1: return ((int32_t (*)(double, double *, rm_blackhole_detail *))f->plain)(v[0], out, d);
    case 2: return ((int32_t (*)(double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], out, d);
    case 3: return ((int32_t (*)(double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], out, d);
    case 4: return ((int32_t (*)(double, double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], v[3], out, d);
    case 6: return ((int32_t (*)(double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 11: return ((int32_t (*)(const uint8_t *, size_t, double, double *, rm_blackhole_detail *))f->plain)(m, ml, v[0], out, d);
    case 101: return ((int32_t (*)(const void *, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], out, d);
    case 102: return ((int32_t (*)(const void *, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], out, d);
    case 103: return ((int32_t (*)(const void *, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], out, d);
    case 104: return ((int32_t (*)(const void *, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], out, d);
    case 105: return ((int32_t (*)(const void *, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], out, d);
    case 106: return ((int32_t (*)(const void *, double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 107: return ((int32_t (*)(const void *, double, double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], v[5], v[6], out, d);
    case 112: return ((int32_t (*)(const void *, const uint8_t *, size_t, double, double, double *, rm_blackhole_detail *))f->plain)(s, m, ml, v[0], v[1], out, d);
    default: return RM_BLACKHOLE_INTERNAL;
    }
}

int rmb_u(const rmb_fn *f, const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured * v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    switch (f->u_kind) {
    case 1: return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(v[0], out, d);
    case 2: return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(v[0], v[1], out, d);
    case 3: return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(v[0], v[1], v[2], out, d);
    case 4: return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(v[0], v[1], v[2], v[3], out, d);
    case 6: return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 11: return ((int32_t (*)(const uint8_t *, size_t, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(m, ml, v[0], out, d);
    case 101: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], out, d);
    case 102: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], out, d);
    case 103: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], v[2], out, d);
    case 104: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], v[2], v[3], out, d);
    case 105: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], v[2], v[3], v[4], out, d);
    case 106: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 107: return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, v[0], v[1], v[2], v[3], v[4], v[5], v[6], out, d);
    case 112: return ((int32_t (*)(const void *, const uint8_t *, size_t, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, m, ml, v[0], v[1], out, d);
    default: return RM_BLACKHOLE_INTERNAL;
    }
}

