/* Written by tools/gen_matlab.py from capi/include/ricemath_blackhole.h. Do not edit. */
#include "rmb.h"

static int p_kerr_gravitational_radius(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_gravitational_radius_with(s, v[0], out, d);
}
static int u_kerr_gravitational_radius(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_gravitational_radius_u(s, v[0], out, d);
}
static int g_kerr_gravitational_radius(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_gravitational_radius_propagate(s, v, sd, corr, grad, out, d);
}
static int p_kerr_horizon_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_horizon_radius_rg(v[0], out, d);
}
static int u_kerr_horizon_radius_rg(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_horizon_radius_rg_u(v[0], out, d);
}
static int g_kerr_horizon_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_horizon_radius_rg_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_efficiency(v[0], out, d);
}
static int u_kerr_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_efficiency_u(v[0], out, d);
}
static int g_kerr_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_efficiency_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_isco_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_radius_rg(v[0], out, d);
}
static int u_kerr_isco_radius_rg(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_radius_rg_u(v[0], out, d);
}
static int g_kerr_isco_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_isco_radius_rg_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_orbit_specific_energy(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbit_specific_energy(v[0], v[1], out, d);
}
static int u_kerr_orbit_specific_energy(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbit_specific_energy_u(v[0], v[1], out, d);
}
static int g_kerr_orbit_specific_energy(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbit_specific_energy_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_orbital_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbital_frequency_hz_with(s, v[0], v[1], v[2], out, d);
}
static int u_kerr_orbital_frequency_hz(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbital_frequency_hz_u(s, v[0], v[1], v[2], out, d);
}
static int g_kerr_orbital_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_orbital_frequency_hz_propagate(s, v, sd, corr, grad, out, d);
}
static int p_kerr_photon_orbit_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_photon_orbit_radius_rg(v[0], out, d);
}
static int u_kerr_photon_orbit_radius_rg(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_photon_orbit_radius_rg_u(v[0], out, d);
}
static int g_kerr_photon_orbit_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_photon_orbit_radius_rg_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_radial_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_radial_epicyclic_frequency_hz_with(s, v[0], v[1], v[2], out, d);
}
static int u_kerr_radial_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(s, v[0], v[1], v[2], out, d);
}
static int g_kerr_radial_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate(s, v, sd, corr, grad, out, d);
}
static int p_kerr_spin_from_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_spin_from_isco_efficiency(v[0], out, d);
}
static int u_kerr_spin_from_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_spin_from_isco_efficiency_u(v[0], out, d);
}
static int g_kerr_spin_from_isco_efficiency(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_spin_from_isco_efficiency_propagate(v, sd, corr, grad, out, d);
}
static int p_kerr_vertical_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with(s, v[0], v[1], v[2], out, d);
}
static int u_kerr_vertical_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(s, v[0], v[1], v[2], out, d);
}
static int g_kerr_vertical_epicyclic_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_bondi_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_accretion_bondi_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_accretion_bondi_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_bondi_eigenvalue(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_eigenvalue(v[0], out, d);
}
static int u_accretion_bondi_eigenvalue(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_eigenvalue_u(v[0], out, d);
}
static int g_accretion_bondi_eigenvalue(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_eigenvalue_propagate(v, sd, corr, grad, out, d);
}
static int p_accretion_bondi_hoyle_lyttleton_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_accretion_bondi_hoyle_lyttleton_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_accretion_bondi_hoyle_lyttleton_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_bondi_radius(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_radius_with(s, v[0], v[1], out, d);
}
static int u_accretion_bondi_radius(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_radius_u(s, v[0], v[1], out, d);
}
static int g_accretion_bondi_radius(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_bondi_radius_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_disc_viscous_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_disc_viscous_time_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_accretion_disc_viscous_time_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_disc_viscous_time_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_accretion_disc_viscous_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_disc_viscous_time_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_eddington_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with(s, v[0], out, d);
}
static int u_accretion_eddington_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(s, v[0], out, d);
}
static int g_accretion_eddington_accretion_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_eddington_luminosity_erg_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_luminosity_erg_s_with(s, v[0], out, d);
}
static int u_accretion_eddington_luminosity_erg_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_luminosity_erg_s_u(s, v[0], out, d);
}
static int g_accretion_eddington_luminosity_erg_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_eddington_luminosity_erg_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_thin_disc_flux(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_flux_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_accretion_thin_disc_flux(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_flux_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_accretion_thin_disc_flux(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_flux_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_thin_disc_temperature(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_temperature_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_accretion_thin_disc_temperature(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_temperature_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_accretion_thin_disc_temperature(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_thin_disc_temperature_propagate(s, v, sd, corr, grad, out, d);
}
static int p_accretion_toomre_q_gas(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_toomre_q_gas_with(s, v[0], v[1], v[2], out, d);
}
static int u_accretion_toomre_q_gas(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_toomre_q_gas_u(s, v[0], v[1], v[2], out, d);
}
static int g_accretion_toomre_q_gas(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_accretion_toomre_q_gas_propagate(s, v, sd, corr, grad, out, d);
}
static int p_winds_energy_driven_outflow_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_outflow_speed_km_s_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_winds_energy_driven_outflow_speed_km_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_winds_energy_driven_outflow_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_winds_energy_driven_shell_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_shell_speed_km_s_with(s, v[0], v[1], v[2], out, d);
}
static int u_winds_energy_driven_shell_speed_km_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_shell_speed_km_s_u(s, v[0], v[1], v[2], out, d);
}
static int g_winds_energy_driven_shell_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_winds_momentum_driven_critical_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_momentum_driven_critical_mass_msun_with(s, v[0], v[1], out, d);
}
static int u_winds_momentum_driven_critical_mass_msun(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_momentum_driven_critical_mass_msun_u(s, v[0], v[1], out, d);
}
static int g_winds_momentum_driven_critical_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate(s, v, sd, corr, grad, out, d);
}
static int p_subgrid_black_hole_growth_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with(s, v[0], out, d);
}
static int u_subgrid_black_hole_growth_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(s, v[0], out, d);
}
static int g_subgrid_black_hole_growth_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_subgrid_capped_bondi_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int u_subgrid_capped_bondi_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int g_subgrid_capped_bondi_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_subgrid_density_boost_factor(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_density_boost_factor_with(s, v[0], out, d);
}
static int u_subgrid_density_boost_factor(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_density_boost_factor_u(s, v[0], out, d);
}
static int g_subgrid_density_boost_factor(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_density_boost_factor_propagate(s, v, sd, corr, grad, out, d);
}
static int p_subgrid_rotation_limited_accretion_factor(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_rotation_limited_accretion_factor(v[0], v[1], v[2], out, d);
}
static int u_subgrid_rotation_limited_accretion_factor(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_rotation_limited_accretion_factor_u(v[0], v[1], v[2], out, d);
}
static int g_subgrid_rotation_limited_accretion_factor(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate(v, sd, corr, grad, out, d);
}
static int p_subgrid_thermal_feedback_power_erg_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_thermal_feedback_power_erg_s_with(s, v[0], out, d);
}
static int u_subgrid_thermal_feedback_power_erg_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(s, v[0], out, d);
}
static int g_subgrid_thermal_feedback_power_erg_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_debris_energy_spread(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_debris_energy_spread_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_debris_energy_spread(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_debris_energy_spread_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_debris_energy_spread(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_debris_energy_spread_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_rate_msun_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_tde_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_rate_msun_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_tde_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_fallback_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_time_yr_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_fallback_time_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_time_yr_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_fallback_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_fallback_time_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_hills_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_hills_mass_msun_with(s, v[0], v[1], out, d);
}
static int u_tde_hills_mass_msun(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_hills_mass_msun_u(s, v[0], v[1], out, d);
}
static int g_tde_hills_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_hills_mass_msun_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_peak_fallback_eddington_ratio(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_eddington_ratio_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_peak_fallback_eddington_ratio(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_eddington_ratio_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_peak_fallback_eddington_ratio(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_eddington_ratio_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_peak_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_rate_msun_yr_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_peak_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_rate_msun_yr_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_peak_fallback_rate_msun_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_penetration_factor(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_penetration_factor_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_tde_penetration_factor(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_penetration_factor_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_tde_penetration_factor(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_penetration_factor_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_super_eddington_end_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_super_eddington_end_time_yr_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_super_eddington_end_time_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_super_eddington_end_time_yr_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_super_eddington_end_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_super_eddington_end_time_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_tidal_radius(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_tidal_radius(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_tidal_radius(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_propagate(s, v, sd, corr, grad, out, d);
}
static int p_tde_tidal_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_rg_with(s, v[0], v[1], v[2], out, d);
}
static int u_tde_tidal_radius_rg(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_rg_u(s, v[0], v[1], v[2], out, d);
}
static int g_tde_tidal_radius_rg(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_tde_tidal_radius_rg_propagate(s, v, sd, corr, grad, out, d);
}
static int p_binary_chirp_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_chirp_mass_msun(v[0], v[1], out, d);
}
static int u_binary_chirp_mass_msun(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_chirp_mass_msun_u(v[0], v[1], out, d);
}
static int g_binary_chirp_mass_msun(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_chirp_mass_msun_propagate(v, sd, corr, grad, out, d);
}
static int p_binary_eccentricity_enhancement(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_eccentricity_enhancement(v[0], out, d);
}
static int u_binary_eccentricity_enhancement(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_eccentricity_enhancement_u(v[0], out, d);
}
static int g_binary_eccentricity_enhancement(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_eccentricity_enhancement_propagate(v, sd, corr, grad, out, d);
}
static int p_binary_merger_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_merger_time_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_binary_merger_time_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_merger_time_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_binary_merger_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_merger_time_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_binary_stellar_hardening_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_stellar_hardening_time_yr_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_binary_stellar_hardening_time_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_stellar_hardening_time_yr_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_binary_stellar_hardening_time_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_binary_stellar_hardening_time_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_gw_background_characteristic_strain(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_background_characteristic_strain(v[0], v[1], v[2], v[3], out, d);
}
static int u_gw_background_characteristic_strain(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_background_characteristic_strain_u(v[0], v[1], v[2], v[3], out, d);
}
static int g_gw_background_characteristic_strain(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_background_characteristic_strain_propagate(v, sd, corr, grad, out, d);
}
static int p_gw_gw_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_gw_frequency_hz_with(s, v[0], v[1], out, d);
}
static int u_gw_gw_frequency_hz(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_gw_frequency_hz_u(s, v[0], v[1], out, d);
}
static int g_gw_gw_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_gw_frequency_hz_propagate(s, v, sd, corr, grad, out, d);
}
static int p_gw_hellings_downs(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_hellings_downs(v[0], out, d);
}
static int u_gw_hellings_downs(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_hellings_downs_u(v[0], out, d);
}
static int g_gw_hellings_downs(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_hellings_downs_propagate(v, sd, corr, grad, out, d);
}
static int p_gw_strain_amplitude_face_on(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_strain_amplitude_face_on_with(s, v[0], v[1], v[2], out, d);
}
static int u_gw_strain_amplitude_face_on(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_strain_amplitude_face_on_u(s, v[0], v[1], v[2], out, d);
}
static int g_gw_strain_amplitude_face_on(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_gw_strain_amplitude_face_on_propagate(s, v, sd, corr, grad, out, d);
}
static int p_remnant_final_mass_fraction(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_mass_fraction_with(s, v[0], v[1], v[2], out, d);
}
static int u_remnant_final_mass_fraction(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_mass_fraction_u(s, v[0], v[1], v[2], out, d);
}
static int g_remnant_final_mass_fraction(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_mass_fraction_propagate(s, v, sd, corr, grad, out, d);
}
static int p_remnant_final_spin(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_with(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int u_remnant_final_spin(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_u(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int g_remnant_final_spin(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_propagate(s, v, sd, corr, grad, out, d);
}
static int p_remnant_final_spin_aligned(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_aligned_with(s, v[0], v[1], v[2], out, d);
}
static int u_remnant_final_spin_aligned(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_aligned_u(s, v[0], v[1], v[2], out, d);
}
static int g_remnant_final_spin_aligned(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_final_spin_aligned_propagate(s, v, sd, corr, grad, out, d);
}
static int p_remnant_qnm_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_frequency_hz_with(s, m, ml, v[0], v[1], out, d);
}
static int u_remnant_qnm_frequency_hz(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_frequency_hz_u(s, m, ml, v[0], v[1], out, d);
}
static int g_remnant_qnm_frequency_hz(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_frequency_hz_propagate(s, m, ml, v, sd, corr, grad, out, d);
}
static int p_remnant_qnm_quality_factor(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_quality_factor(m, ml, v[0], out, d);
}
static int u_remnant_qnm_quality_factor(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_quality_factor_u(m, ml, v[0], out, d);
}
static int g_remnant_qnm_quality_factor(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_qnm_quality_factor_propagate(m, ml, v, sd, corr, grad, out, d);
}
static int p_remnant_recoil_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_recoil_speed_km_s_with(s, v[0], v[1], v[2], v[3], v[4], v[5], v[6], out, d);
}
static int u_remnant_recoil_speed_km_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_recoil_speed_km_s_u(s, v[0], v[1], v[2], v[3], v[4], v[5], v[6], out, d);
}
static int g_remnant_recoil_speed_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_remnant_recoil_speed_km_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_eccentric_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_eccentric_anomaly_rad(v[0], v[1], out, d);
}
static int u_orbit_eccentric_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_eccentric_anomaly_rad_u(v[0], v[1], out, d);
}
static int g_orbit_eccentric_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_eccentric_anomaly_rad_propagate(v, sd, corr, grad, out, d);
}
static int p_orbit_orbital_period_yr(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_orbital_period_yr_with(s, v[0], v[1], out, d);
}
static int u_orbit_orbital_period_yr(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_orbital_period_yr_u(s, v[0], v[1], out, d);
}
static int g_orbit_orbital_period_yr(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_orbital_period_yr_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_radial_velocity_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_radial_velocity_km_s_with(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int u_orbit_radial_velocity_km_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_radial_velocity_km_s_u(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int g_orbit_radial_velocity_km_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_radial_velocity_km_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_relativistic_redshift(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_relativistic_redshift_with(s, v[0], v[1], v[2], v[3], out, d);
}
static int u_orbit_relativistic_redshift(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_relativistic_redshift_u(s, v[0], v[1], v[2], v[3], out, d);
}
static int g_orbit_relativistic_redshift(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_relativistic_redshift_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_roemer_delay_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_roemer_delay_s_with(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int u_orbit_roemer_delay_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_roemer_delay_s_u(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int g_orbit_roemer_delay_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_roemer_delay_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_schwarzschild_precession_rad(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_schwarzschild_precession_rad_with(s, v[0], v[1], v[2], out, d);
}
static int u_orbit_schwarzschild_precession_rad(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_schwarzschild_precession_rad_u(s, v[0], v[1], v[2], out, d);
}
static int g_orbit_schwarzschild_precession_rad(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_schwarzschild_precession_rad_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_shapiro_delay_s(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_shapiro_delay_s_with(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int u_orbit_shapiro_delay_s(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_shapiro_delay_s_u(s, v[0], v[1], v[2], v[3], v[4], out, d);
}
static int g_orbit_shapiro_delay_s(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_shapiro_delay_s_propagate(s, v, sd, corr, grad, out, d);
}
static int p_orbit_sky_offset_east_arcsec(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_east_arcsec(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int u_orbit_sky_offset_east_arcsec(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_east_arcsec_u(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int g_orbit_sky_offset_east_arcsec(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_east_arcsec_propagate(v, sd, corr, grad, out, d);
}
static int p_orbit_sky_offset_north_arcsec(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_north_arcsec(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int u_orbit_sky_offset_north_arcsec(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_north_arcsec_u(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
}
static int g_orbit_sky_offset_north_arcsec(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_sky_offset_north_arcsec_propagate(v, sd, corr, grad, out, d);
}
static int p_orbit_true_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const double *v, double *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_true_anomaly_rad(v[0], v[1], out, d);
}
static int u_orbit_true_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_true_anomaly_rad_u(v[0], v[1], out, d);
}
static int g_orbit_true_anomaly_rad(const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd, const double *corr, double *grad, rm_blackhole_uncertain *out, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml;
    return rm_blackhole_orbit_true_anomaly_rad_propagate(v, sd, corr, grad, out, d);
}
const rmb_fn rmb_table[] = {
    {"kerr_gravitational_radius", 1, 0, p_kerr_gravitational_radius, u_kerr_gravitational_radius, g_kerr_gravitational_radius},
    {"kerr_horizon_radius_rg", 1, 0, p_kerr_horizon_radius_rg, u_kerr_horizon_radius_rg, g_kerr_horizon_radius_rg},
    {"kerr_isco_efficiency", 1, 0, p_kerr_isco_efficiency, u_kerr_isco_efficiency, g_kerr_isco_efficiency},
    {"kerr_isco_radius_rg", 1, 0, p_kerr_isco_radius_rg, u_kerr_isco_radius_rg, g_kerr_isco_radius_rg},
    {"kerr_orbit_specific_energy", 2, 0, p_kerr_orbit_specific_energy, u_kerr_orbit_specific_energy, g_kerr_orbit_specific_energy},
    {"kerr_orbital_frequency_hz", 3, 0, p_kerr_orbital_frequency_hz, u_kerr_orbital_frequency_hz, g_kerr_orbital_frequency_hz},
    {"kerr_photon_orbit_radius_rg", 1, 0, p_kerr_photon_orbit_radius_rg, u_kerr_photon_orbit_radius_rg, g_kerr_photon_orbit_radius_rg},
    {"kerr_radial_epicyclic_frequency_hz", 3, 0, p_kerr_radial_epicyclic_frequency_hz, u_kerr_radial_epicyclic_frequency_hz, g_kerr_radial_epicyclic_frequency_hz},
    {"kerr_spin_from_isco_efficiency", 1, 0, p_kerr_spin_from_isco_efficiency, u_kerr_spin_from_isco_efficiency, g_kerr_spin_from_isco_efficiency},
    {"kerr_vertical_epicyclic_frequency_hz", 3, 0, p_kerr_vertical_epicyclic_frequency_hz, u_kerr_vertical_epicyclic_frequency_hz, g_kerr_vertical_epicyclic_frequency_hz},
    {"accretion_bondi_accretion_rate_msun_yr", 4, 0, p_accretion_bondi_accretion_rate_msun_yr, u_accretion_bondi_accretion_rate_msun_yr, g_accretion_bondi_accretion_rate_msun_yr},
    {"accretion_bondi_eigenvalue", 1, 0, p_accretion_bondi_eigenvalue, u_accretion_bondi_eigenvalue, g_accretion_bondi_eigenvalue},
    {"accretion_bondi_hoyle_lyttleton_rate_msun_yr", 4, 0, p_accretion_bondi_hoyle_lyttleton_rate_msun_yr, u_accretion_bondi_hoyle_lyttleton_rate_msun_yr, g_accretion_bondi_hoyle_lyttleton_rate_msun_yr},
    {"accretion_bondi_radius", 2, 0, p_accretion_bondi_radius, u_accretion_bondi_radius, g_accretion_bondi_radius},
    {"accretion_disc_viscous_time_yr", 4, 0, p_accretion_disc_viscous_time_yr, u_accretion_disc_viscous_time_yr, g_accretion_disc_viscous_time_yr},
    {"accretion_eddington_accretion_rate_msun_yr", 1, 0, p_accretion_eddington_accretion_rate_msun_yr, u_accretion_eddington_accretion_rate_msun_yr, g_accretion_eddington_accretion_rate_msun_yr},
    {"accretion_eddington_luminosity_erg_s", 1, 0, p_accretion_eddington_luminosity_erg_s, u_accretion_eddington_luminosity_erg_s, g_accretion_eddington_luminosity_erg_s},
    {"accretion_thin_disc_flux", 4, 0, p_accretion_thin_disc_flux, u_accretion_thin_disc_flux, g_accretion_thin_disc_flux},
    {"accretion_thin_disc_temperature", 4, 0, p_accretion_thin_disc_temperature, u_accretion_thin_disc_temperature, g_accretion_thin_disc_temperature},
    {"accretion_toomre_q_gas", 3, 0, p_accretion_toomre_q_gas, u_accretion_toomre_q_gas, g_accretion_toomre_q_gas},
    {"winds_energy_driven_outflow_speed_km_s", 4, 0, p_winds_energy_driven_outflow_speed_km_s, u_winds_energy_driven_outflow_speed_km_s, g_winds_energy_driven_outflow_speed_km_s},
    {"winds_energy_driven_shell_speed_km_s", 3, 0, p_winds_energy_driven_shell_speed_km_s, u_winds_energy_driven_shell_speed_km_s, g_winds_energy_driven_shell_speed_km_s},
    {"winds_momentum_driven_critical_mass_msun", 2, 0, p_winds_momentum_driven_critical_mass_msun, u_winds_momentum_driven_critical_mass_msun, g_winds_momentum_driven_critical_mass_msun},
    {"subgrid_black_hole_growth_rate_msun_yr", 1, 0, p_subgrid_black_hole_growth_rate_msun_yr, u_subgrid_black_hole_growth_rate_msun_yr, g_subgrid_black_hole_growth_rate_msun_yr},
    {"subgrid_capped_bondi_rate_msun_yr", 5, 0, p_subgrid_capped_bondi_rate_msun_yr, u_subgrid_capped_bondi_rate_msun_yr, g_subgrid_capped_bondi_rate_msun_yr},
    {"subgrid_density_boost_factor", 1, 0, p_subgrid_density_boost_factor, u_subgrid_density_boost_factor, g_subgrid_density_boost_factor},
    {"subgrid_rotation_limited_accretion_factor", 3, 0, p_subgrid_rotation_limited_accretion_factor, u_subgrid_rotation_limited_accretion_factor, g_subgrid_rotation_limited_accretion_factor},
    {"subgrid_thermal_feedback_power_erg_s", 1, 0, p_subgrid_thermal_feedback_power_erg_s, u_subgrid_thermal_feedback_power_erg_s, g_subgrid_thermal_feedback_power_erg_s},
    {"tde_debris_energy_spread", 3, 0, p_tde_debris_energy_spread, u_tde_debris_energy_spread, g_tde_debris_energy_spread},
    {"tde_fallback_rate_msun_yr", 4, 0, p_tde_fallback_rate_msun_yr, u_tde_fallback_rate_msun_yr, g_tde_fallback_rate_msun_yr},
    {"tde_fallback_time_yr", 3, 0, p_tde_fallback_time_yr, u_tde_fallback_time_yr, g_tde_fallback_time_yr},
    {"tde_hills_mass_msun", 2, 0, p_tde_hills_mass_msun, u_tde_hills_mass_msun, g_tde_hills_mass_msun},
    {"tde_peak_fallback_eddington_ratio", 3, 0, p_tde_peak_fallback_eddington_ratio, u_tde_peak_fallback_eddington_ratio, g_tde_peak_fallback_eddington_ratio},
    {"tde_peak_fallback_rate_msun_yr", 3, 0, p_tde_peak_fallback_rate_msun_yr, u_tde_peak_fallback_rate_msun_yr, g_tde_peak_fallback_rate_msun_yr},
    {"tde_penetration_factor", 4, 0, p_tde_penetration_factor, u_tde_penetration_factor, g_tde_penetration_factor},
    {"tde_super_eddington_end_time_yr", 3, 0, p_tde_super_eddington_end_time_yr, u_tde_super_eddington_end_time_yr, g_tde_super_eddington_end_time_yr},
    {"tde_tidal_radius", 3, 0, p_tde_tidal_radius, u_tde_tidal_radius, g_tde_tidal_radius},
    {"tde_tidal_radius_rg", 3, 0, p_tde_tidal_radius_rg, u_tde_tidal_radius_rg, g_tde_tidal_radius_rg},
    {"binary_chirp_mass_msun", 2, 0, p_binary_chirp_mass_msun, u_binary_chirp_mass_msun, g_binary_chirp_mass_msun},
    {"binary_eccentricity_enhancement", 1, 0, p_binary_eccentricity_enhancement, u_binary_eccentricity_enhancement, g_binary_eccentricity_enhancement},
    {"binary_merger_time_yr", 4, 0, p_binary_merger_time_yr, u_binary_merger_time_yr, g_binary_merger_time_yr},
    {"binary_stellar_hardening_time_yr", 4, 0, p_binary_stellar_hardening_time_yr, u_binary_stellar_hardening_time_yr, g_binary_stellar_hardening_time_yr},
    {"gw_background_characteristic_strain", 4, 0, p_gw_background_characteristic_strain, u_gw_background_characteristic_strain, g_gw_background_characteristic_strain},
    {"gw_gw_frequency_hz", 2, 0, p_gw_gw_frequency_hz, u_gw_gw_frequency_hz, g_gw_gw_frequency_hz},
    {"gw_hellings_downs", 1, 0, p_gw_hellings_downs, u_gw_hellings_downs, g_gw_hellings_downs},
    {"gw_strain_amplitude_face_on", 3, 0, p_gw_strain_amplitude_face_on, u_gw_strain_amplitude_face_on, g_gw_strain_amplitude_face_on},
    {"remnant_final_mass_fraction", 3, 0, p_remnant_final_mass_fraction, u_remnant_final_mass_fraction, g_remnant_final_mass_fraction},
    {"remnant_final_spin", 6, 0, p_remnant_final_spin, u_remnant_final_spin, g_remnant_final_spin},
    {"remnant_final_spin_aligned", 3, 0, p_remnant_final_spin_aligned, u_remnant_final_spin_aligned, g_remnant_final_spin_aligned},
    {"remnant_qnm_frequency_hz", 2, 1, p_remnant_qnm_frequency_hz, u_remnant_qnm_frequency_hz, g_remnant_qnm_frequency_hz},
    {"remnant_qnm_quality_factor", 1, 1, p_remnant_qnm_quality_factor, u_remnant_qnm_quality_factor, g_remnant_qnm_quality_factor},
    {"remnant_recoil_speed_km_s", 7, 0, p_remnant_recoil_speed_km_s, u_remnant_recoil_speed_km_s, g_remnant_recoil_speed_km_s},
    {"orbit_eccentric_anomaly_rad", 2, 0, p_orbit_eccentric_anomaly_rad, u_orbit_eccentric_anomaly_rad, g_orbit_eccentric_anomaly_rad},
    {"orbit_orbital_period_yr", 2, 0, p_orbit_orbital_period_yr, u_orbit_orbital_period_yr, g_orbit_orbital_period_yr},
    {"orbit_radial_velocity_km_s", 6, 0, p_orbit_radial_velocity_km_s, u_orbit_radial_velocity_km_s, g_orbit_radial_velocity_km_s},
    {"orbit_relativistic_redshift", 4, 0, p_orbit_relativistic_redshift, u_orbit_relativistic_redshift, g_orbit_relativistic_redshift},
    {"orbit_roemer_delay_s", 5, 0, p_orbit_roemer_delay_s, u_orbit_roemer_delay_s, g_orbit_roemer_delay_s},
    {"orbit_schwarzschild_precession_rad", 3, 0, p_orbit_schwarzschild_precession_rad, u_orbit_schwarzschild_precession_rad, g_orbit_schwarzschild_precession_rad},
    {"orbit_shapiro_delay_s", 5, 0, p_orbit_shapiro_delay_s, u_orbit_shapiro_delay_s, g_orbit_shapiro_delay_s},
    {"orbit_sky_offset_east_arcsec", 6, 0, p_orbit_sky_offset_east_arcsec, u_orbit_sky_offset_east_arcsec, g_orbit_sky_offset_east_arcsec},
    {"orbit_sky_offset_north_arcsec", 6, 0, p_orbit_sky_offset_north_arcsec, u_orbit_sky_offset_north_arcsec, g_orbit_sky_offset_north_arcsec},
    {"orbit_true_anomaly_rad", 2, 0, p_orbit_true_anomaly_rad, u_orbit_true_anomaly_rad, g_orbit_true_anomaly_rad},
};
const int rmb_table_len = 62;
