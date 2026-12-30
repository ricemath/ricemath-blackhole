<?php
// Written by tools/gen_php.py from capi/include/ricemath_blackhole.h. DO NOT EDIT.

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** One static method for each function of the C library (the C name without the prefix). */
final class Blackhole
{
    private function __construct()
    {
    }

    /** r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. */
    public static function kerr_gravitational_radius(float $mass_msun): float
    {
        return Native::plain('kerr_gravitational_radius', null, null, [$mass_msun]);
    }

    /** r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. */
    public static function kerr_gravitational_radius_with(Settings $settings, float $mass_msun): float
    {
        return Native::plain('kerr_gravitational_radius_with', $settings, null, [$mass_msun]);
    }

    /** 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_horizon_radius_rg(float $spin): float
    {
        return Native::plain('kerr_horizon_radius_rg', null, null, [$spin]);
    }

    /** r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. */
    public static function kerr_isco_radius_rg(float $spin): float
    {
        return Native::plain('kerr_isco_radius_rg', null, null, [$spin]);
    }

    /** 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_photon_orbit_radius_rg(float $spin): float
    {
        return Native::plain('kerr_photon_orbit_radius_rg', null, null, [$spin]);
    }

    /** (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. */
    public static function kerr_orbit_specific_energy(float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_orbit_specific_energy', null, null, [$spin, $radius_rg]);
    }

    /** 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. */
    public static function kerr_isco_efficiency(float $spin): float
    {
        return Native::plain('kerr_isco_efficiency', null, null, [$spin]);
    }

    /** c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_orbital_frequency_hz(float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_orbital_frequency_hz', null, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_orbital_frequency_hz_with(Settings $settings, float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_orbital_frequency_hz_with', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_radial_epicyclic_frequency_hz(float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_radial_epicyclic_frequency_hz', null, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_radial_epicyclic_frequency_hz_with(Settings $settings, float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_radial_epicyclic_frequency_hz_with', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_vertical_epicyclic_frequency_hz(float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_vertical_epicyclic_frequency_hz', null, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_vertical_epicyclic_frequency_hz_with(Settings $settings, float $mass_msun, float $spin, float $radius_rg): float
    {
        return Native::plain('kerr_vertical_epicyclic_frequency_hz_with', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. */
    public static function kerr_spin_from_isco_efficiency(float $efficiency): float
    {
        return Native::plain('kerr_spin_from_isco_efficiency', null, null, [$efficiency]);
    }

    /** L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. */
    public static function accretion_eddington_luminosity_erg_s(float $mass_msun): float
    {
        return Native::plain('accretion_eddington_luminosity_erg_s', null, null, [$mass_msun]);
    }

    /** L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. */
    public static function accretion_eddington_luminosity_erg_s_with(Settings $settings, float $mass_msun): float
    {
        return Native::plain('accretion_eddington_luminosity_erg_s_with', $settings, null, [$mass_msun]);
    }

    /** Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. */
    public static function accretion_eddington_accretion_rate_msun_yr(float $mass_msun): float
    {
        return Native::plain('accretion_eddington_accretion_rate_msun_yr', null, null, [$mass_msun]);
    }

    /** Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. */
    public static function accretion_eddington_accretion_rate_msun_yr_with(Settings $settings, float $mass_msun): float
    {
        return Native::plain('accretion_eddington_accretion_rate_msun_yr_with', $settings, null, [$mass_msun]);
    }

    /** F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. */
    public static function accretion_thin_disc_flux(float $mass_msun, float $accretion_rate_msun_yr, float $radius_rg, float $inner_radius_rg): float
    {
        return Native::plain('accretion_thin_disc_flux', null, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. */
    public static function accretion_thin_disc_flux_with(Settings $settings, float $mass_msun, float $accretion_rate_msun_yr, float $radius_rg, float $inner_radius_rg): float
    {
        return Native::plain('accretion_thin_disc_flux_with', $settings, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. */
    public static function accretion_thin_disc_temperature(float $mass_msun, float $accretion_rate_msun_yr, float $radius_rg, float $inner_radius_rg): float
    {
        return Native::plain('accretion_thin_disc_temperature', null, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. */
    public static function accretion_thin_disc_temperature_with(Settings $settings, float $mass_msun, float $accretion_rate_msun_yr, float $radius_rg, float $inner_radius_rg): float
    {
        return Native::plain('accretion_thin_disc_temperature_with', $settings, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. */
    public static function accretion_disc_viscous_time_yr(float $mass_msun, float $radius_rg, float $viscosity_alpha, float $aspect_ratio): float
    {
        return Native::plain('accretion_disc_viscous_time_yr', null, null, [$mass_msun, $radius_rg, $viscosity_alpha, $aspect_ratio]);
    }

    /** t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. */
    public static function accretion_disc_viscous_time_yr_with(Settings $settings, float $mass_msun, float $radius_rg, float $viscosity_alpha, float $aspect_ratio): float
    {
        return Native::plain('accretion_disc_viscous_time_yr_with', $settings, null, [$mass_msun, $radius_rg, $viscosity_alpha, $aspect_ratio]);
    }

    /** Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. */
    public static function accretion_toomre_q_gas(float $sound_speed, float $epicyclic_frequency, float $surface_density): float
    {
        return Native::plain('accretion_toomre_q_gas', null, null, [$sound_speed, $epicyclic_frequency, $surface_density]);
    }

    /** Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. */
    public static function accretion_toomre_q_gas_with(Settings $settings, float $sound_speed, float $epicyclic_frequency, float $surface_density): float
    {
        return Native::plain('accretion_toomre_q_gas_with', $settings, null, [$sound_speed, $epicyclic_frequency, $surface_density]);
    }

    /** R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. */
    public static function accretion_bondi_radius(float $mass_msun, float $sound_speed): float
    {
        return Native::plain('accretion_bondi_radius', null, null, [$mass_msun, $sound_speed]);
    }

    /** R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. */
    public static function accretion_bondi_radius_with(Settings $settings, float $mass_msun, float $sound_speed): float
    {
        return Native::plain('accretion_bondi_radius_with', $settings, null, [$mass_msun, $sound_speed]);
    }

    /** ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. */
    public static function accretion_bondi_eigenvalue(float $adiabatic_index): float
    {
        return Native::plain('accretion_bondi_eigenvalue', null, null, [$adiabatic_index]);
    }

    /** Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. */
    public static function accretion_bondi_accretion_rate_msun_yr(float $mass_msun, float $density, float $sound_speed, float $adiabatic_index): float
    {
        return Native::plain('accretion_bondi_accretion_rate_msun_yr', null, null, [$mass_msun, $density, $sound_speed, $adiabatic_index]);
    }

    /** Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. */
    public static function accretion_bondi_accretion_rate_msun_yr_with(Settings $settings, float $mass_msun, float $density, float $sound_speed, float $adiabatic_index): float
    {
        return Native::plain('accretion_bondi_accretion_rate_msun_yr_with', $settings, null, [$mass_msun, $density, $sound_speed, $adiabatic_index]);
    }

    /** Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function accretion_bondi_hoyle_lyttleton_rate_msun_yr(float $mass_msun, float $density, float $sound_speed, float $relative_speed): float
    {
        return Native::plain('accretion_bondi_hoyle_lyttleton_rate_msun_yr', null, null, [$mass_msun, $density, $sound_speed, $relative_speed]);
    }

    /** Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(Settings $settings, float $mass_msun, float $density, float $sound_speed, float $relative_speed): float
    {
        return Native::plain('accretion_bondi_hoyle_lyttleton_rate_msun_yr_with', $settings, null, [$mass_msun, $density, $sound_speed, $relative_speed]);
    }

    /** M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. */
    public static function winds_momentum_driven_critical_mass_msun(float $velocity_dispersion_km_s, float $gas_fraction): float
    {
        return Native::plain('winds_momentum_driven_critical_mass_msun', null, null, [$velocity_dispersion_km_s, $gas_fraction]);
    }

    /** M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. */
    public static function winds_momentum_driven_critical_mass_msun_with(Settings $settings, float $velocity_dispersion_km_s, float $gas_fraction): float
    {
        return Native::plain('winds_momentum_driven_critical_mass_msun_with', $settings, null, [$velocity_dispersion_km_s, $gas_fraction]);
    }

    /** v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_shell_speed_km_s(float $velocity_dispersion_km_s, float $eddington_ratio, float $gas_fraction_ratio): float
    {
        return Native::plain('winds_energy_driven_shell_speed_km_s', null, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio]);
    }

    /** v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_shell_speed_km_s_with(Settings $settings, float $velocity_dispersion_km_s, float $eddington_ratio, float $gas_fraction_ratio): float
    {
        return Native::plain('winds_energy_driven_shell_speed_km_s_with', $settings, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio]);
    }

    /** v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_outflow_speed_km_s(float $velocity_dispersion_km_s, float $eddington_ratio, float $gas_fraction_ratio, float $adiabatic_index): float
    {
        return Native::plain('winds_energy_driven_outflow_speed_km_s', null, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio, $adiabatic_index]);
    }

    /** v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_outflow_speed_km_s_with(Settings $settings, float $velocity_dispersion_km_s, float $eddington_ratio, float $gas_fraction_ratio, float $adiabatic_index): float
    {
        return Native::plain('winds_energy_driven_outflow_speed_km_s_with', $settings, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio, $adiabatic_index]);
    }

    /** min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function subgrid_capped_bondi_rate_msun_yr(float $mass_msun, float $density, float $sound_speed, float $relative_speed, float $boost_factor): float
    {
        return Native::plain('subgrid_capped_bondi_rate_msun_yr', null, null, [$mass_msun, $density, $sound_speed, $relative_speed, $boost_factor]);
    }

    /** min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function subgrid_capped_bondi_rate_msun_yr_with(Settings $settings, float $mass_msun, float $density, float $sound_speed, float $relative_speed, float $boost_factor): float
    {
        return Native::plain('subgrid_capped_bondi_rate_msun_yr_with', $settings, null, [$mass_msun, $density, $sound_speed, $relative_speed, $boost_factor]);
    }

    /** min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. */
    public static function subgrid_rotation_limited_accretion_factor(float $sound_speed, float $rotation_speed, float $viscosity_parameter): float
    {
        return Native::plain('subgrid_rotation_limited_accretion_factor', null, null, [$sound_speed, $rotation_speed, $viscosity_parameter]);
    }

    /** 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. */
    public static function subgrid_density_boost_factor(float $hydrogen_density_cm3): float
    {
        return Native::plain('subgrid_density_boost_factor', null, null, [$hydrogen_density_cm3]);
    }

    /** 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. */
    public static function subgrid_density_boost_factor_with(Settings $settings, float $hydrogen_density_cm3): float
    {
        return Native::plain('subgrid_density_boost_factor_with', $settings, null, [$hydrogen_density_cm3]);
    }

    /** eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. */
    public static function subgrid_thermal_feedback_power_erg_s(float $accretion_rate_msun_yr): float
    {
        return Native::plain('subgrid_thermal_feedback_power_erg_s', null, null, [$accretion_rate_msun_yr]);
    }

    /** eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. */
    public static function subgrid_thermal_feedback_power_erg_s_with(Settings $settings, float $accretion_rate_msun_yr): float
    {
        return Native::plain('subgrid_thermal_feedback_power_erg_s_with', $settings, null, [$accretion_rate_msun_yr]);
    }

    /** (1 - eps_r) Mdot. Units: solar masses for each year. */
    public static function subgrid_black_hole_growth_rate_msun_yr(float $accretion_rate_msun_yr): float
    {
        return Native::plain('subgrid_black_hole_growth_rate_msun_yr', null, null, [$accretion_rate_msun_yr]);
    }

    /** (1 - eps_r) Mdot. Units: solar masses for each year. */
    public static function subgrid_black_hole_growth_rate_msun_yr_with(Settings $settings, float $accretion_rate_msun_yr): float
    {
        return Native::plain('subgrid_black_hole_growth_rate_msun_yr_with', $settings, null, [$accretion_rate_msun_yr]);
    }

    /** r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. */
    public static function tde_tidal_radius(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_tidal_radius', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. */
    public static function tde_tidal_radius_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_tidal_radius_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** r_t c^2 / (G M). Units: as tidal_radius; result has no unit. */
    public static function tde_tidal_radius_rg(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_tidal_radius_rg', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** r_t c^2 / (G M). Units: as tidal_radius; result has no unit. */
    public static function tde_tidal_radius_rg_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_tidal_radius_rg_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. */
    public static function tde_penetration_factor(float $mass_msun, float $star_mass_msun, float $star_radius_rsun, float $pericentre_radius): float
    {
        return Native::plain('tde_penetration_factor', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun, $pericentre_radius]);
    }

    /** beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. */
    public static function tde_penetration_factor_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun, float $pericentre_radius): float
    {
        return Native::plain('tde_penetration_factor_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun, $pericentre_radius]);
    }

    /** G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. */
    public static function tde_hills_mass_msun(float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_hills_mass_msun', null, null, [$star_mass_msun, $star_radius_rsun]);
    }

    /** G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. */
    public static function tde_hills_mass_msun_with(Settings $settings, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_hills_mass_msun_with', $settings, null, [$star_mass_msun, $star_radius_rsun]);
    }

    /** d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. */
    public static function tde_debris_energy_spread(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_debris_energy_spread', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. */
    public static function tde_debris_energy_spread_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_debris_energy_spread_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. */
    public static function tde_fallback_time_yr(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_fallback_time_yr', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. */
    public static function tde_fallback_time_yr_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_fallback_time_yr_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. */
    public static function tde_peak_fallback_rate_msun_yr(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_peak_fallback_rate_msun_yr', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. */
    public static function tde_peak_fallback_rate_msun_yr_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_peak_fallback_rate_msun_yr_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. */
    public static function tde_fallback_rate_msun_yr(float $time_yr, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_fallback_rate_msun_yr', null, null, [$time_yr, $mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. */
    public static function tde_fallback_rate_msun_yr_with(Settings $settings, float $time_yr, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_fallback_rate_msun_yr_with', $settings, null, [$time_yr, $mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. */
    public static function tde_peak_fallback_eddington_ratio(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_peak_fallback_eddington_ratio', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. */
    public static function tde_peak_fallback_eddington_ratio_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_peak_fallback_eddington_ratio_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. */
    public static function tde_super_eddington_end_time_yr(float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_super_eddington_end_time_yr', null, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. */
    public static function tde_super_eddington_end_time_yr_with(Settings $settings, float $mass_msun, float $star_mass_msun, float $star_radius_rsun): float
    {
        return Native::plain('tde_super_eddington_end_time_yr_with', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. */
    public static function binary_chirp_mass_msun(float $mass1_msun, float $mass2_msun): float
    {
        return Native::plain('binary_chirp_mass_msun', null, null, [$mass1_msun, $mass2_msun]);
    }

    /** F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. */
    public static function binary_eccentricity_enhancement(float $eccentricity): float
    {
        return Native::plain('binary_eccentricity_enhancement', null, null, [$eccentricity]);
    }

    /** T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. */
    public static function binary_merger_time_yr(float $mass1_msun, float $mass2_msun, float $semi_major_axis_pc, float $eccentricity): float
    {
        return Native::plain('binary_merger_time_yr', null, null, [$mass1_msun, $mass2_msun, $semi_major_axis_pc, $eccentricity]);
    }

    /** T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. */
    public static function binary_merger_time_yr_with(Settings $settings, float $mass1_msun, float $mass2_msun, float $semi_major_axis_pc, float $eccentricity): float
    {
        return Native::plain('binary_merger_time_yr_with', $settings, null, [$mass1_msun, $mass2_msun, $semi_major_axis_pc, $eccentricity]);
    }

    /** a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. */
    public static function binary_stellar_hardening_time_yr(float $semi_major_axis_pc, float $stellar_density_msun_pc3, float $velocity_dispersion_km_s, float $hardening_rate): float
    {
        return Native::plain('binary_stellar_hardening_time_yr', null, null, [$semi_major_axis_pc, $stellar_density_msun_pc3, $velocity_dispersion_km_s, $hardening_rate]);
    }

    /** a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. */
    public static function binary_stellar_hardening_time_yr_with(Settings $settings, float $semi_major_axis_pc, float $stellar_density_msun_pc3, float $velocity_dispersion_km_s, float $hardening_rate): float
    {
        return Native::plain('binary_stellar_hardening_time_yr_with', $settings, null, [$semi_major_axis_pc, $stellar_density_msun_pc3, $velocity_dispersion_km_s, $hardening_rate]);
    }

    /** f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. */
    public static function gw_gw_frequency_hz(float $orbital_period_yr, float $redshift): float
    {
        return Native::plain('gw_gw_frequency_hz', null, null, [$orbital_period_yr, $redshift]);
    }

    /** f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. */
    public static function gw_gw_frequency_hz_with(Settings $settings, float $orbital_period_yr, float $redshift): float
    {
        return Native::plain('gw_gw_frequency_hz_with', $settings, null, [$orbital_period_yr, $redshift]);
    }

    /** h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. */
    public static function gw_strain_amplitude_face_on(float $chirp_mass_msun, float $gw_frequency_hz, float $distance_mpc): float
    {
        return Native::plain('gw_strain_amplitude_face_on', null, null, [$chirp_mass_msun, $gw_frequency_hz, $distance_mpc]);
    }

    /** h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. */
    public static function gw_strain_amplitude_face_on_with(Settings $settings, float $chirp_mass_msun, float $gw_frequency_hz, float $distance_mpc): float
    {
        return Native::plain('gw_strain_amplitude_face_on_with', $settings, null, [$chirp_mass_msun, $gw_frequency_hz, $distance_mpc]);
    }

    /** h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. */
    public static function gw_background_characteristic_strain(float $frequency_hz, float $amplitude, float $reference_frequency_hz, float $spectral_exponent): float
    {
        return Native::plain('gw_background_characteristic_strain', null, null, [$frequency_hz, $amplitude, $reference_frequency_hz, $spectral_exponent]);
    }

    /** Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. */
    public static function gw_hellings_downs(float $separation_rad): float
    {
        return Native::plain('gw_hellings_downs', null, null, [$separation_rad]);
    }

    /** a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. */
    public static function remnant_final_spin_aligned(float $mass_ratio, float $spin1_parallel, float $spin2_parallel): float
    {
        return Native::plain('remnant_final_spin_aligned', null, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. */
    public static function remnant_final_spin_aligned_with(Settings $settings, float $mass_ratio, float $spin1_parallel, float $spin2_parallel): float
    {
        return Native::plain('remnant_final_spin_aligned_with', $settings, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). */
    public static function remnant_final_spin(float $mass_ratio, float $spin1, float $spin2, float $tilt1_rad, float $tilt2_rad, float $delta_phi_rad): float
    {
        return Native::plain('remnant_final_spin', null, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad]);
    }

    /** chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). */
    public static function remnant_final_spin_with(Settings $settings, float $mass_ratio, float $spin1, float $spin2, float $tilt1_rad, float $tilt2_rad, float $delta_phi_rad): float
    {
        return Native::plain('remnant_final_spin_with', $settings, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad]);
    }

    /** M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. */
    public static function remnant_final_mass_fraction(float $mass_ratio, float $spin1_parallel, float $spin2_parallel): float
    {
        return Native::plain('remnant_final_mass_fraction', null, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. */
    public static function remnant_final_mass_fraction_with(Settings $settings, float $mass_ratio, float $spin1_parallel, float $spin2_parallel): float
    {
        return Native::plain('remnant_final_mass_fraction_with', $settings, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). */
    public static function remnant_recoil_speed_km_s(float $mass_ratio, float $spin1, float $spin2, float $tilt1_rad, float $tilt2_rad, float $delta_phi_rad, float $phase_rad): float
    {
        return Native::plain('remnant_recoil_speed_km_s', null, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad, $phase_rad]);
    }

    /** v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). */
    public static function remnant_recoil_speed_km_s_with(Settings $settings, float $mass_ratio, float $spin1, float $spin2, float $tilt1_rad, float $tilt2_rad, float $delta_phi_rad, float $phase_rad): float
    {
        return Native::plain('remnant_recoil_speed_km_s_with', $settings, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad, $phase_rad]);
    }

    /** P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. */
    public static function orbit_orbital_period_yr(float $mass_msun, float $semi_major_axis_au): float
    {
        return Native::plain('orbit_orbital_period_yr', null, null, [$mass_msun, $semi_major_axis_au]);
    }

    /** P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. */
    public static function orbit_orbital_period_yr_with(Settings $settings, float $mass_msun, float $semi_major_axis_au): float
    {
        return Native::plain('orbit_orbital_period_yr_with', $settings, null, [$mass_msun, $semi_major_axis_au]);
    }

    /** E - e sin E = m. Units: radians. */
    public static function orbit_eccentric_anomaly_rad(float $mean_anomaly_rad, float $eccentricity): float
    {
        return Native::plain('orbit_eccentric_anomaly_rad', null, null, [$mean_anomaly_rad, $eccentricity]);
    }

    /** f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. */
    public static function orbit_true_anomaly_rad(float $eccentric_anomaly_rad, float $eccentricity): float
    {
        return Native::plain('orbit_true_anomaly_rad', null, null, [$eccentric_anomaly_rad, $eccentricity]);
    }

    /** north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_north_arcsec(float $semi_major_axis_arcsec, float $eccentricity, float $inclination_rad, float $node_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_sky_offset_north_arcsec', null, null, [$semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_east_arcsec(float $semi_major_axis_arcsec, float $eccentricity, float $inclination_rad, float $node_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_sky_offset_east_arcsec', null, null, [$semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. */
    public static function orbit_radial_velocity_km_s(float $mass_msun, float $semi_major_axis_au, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_radial_velocity_km_s', null, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. */
    public static function orbit_radial_velocity_km_s_with(Settings $settings, float $mass_msun, float $semi_major_axis_au, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_radial_velocity_km_s_with', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. */
    public static function orbit_schwarzschild_precession_rad(float $mass_msun, float $semi_major_axis_au, float $eccentricity): float
    {
        return Native::plain('orbit_schwarzschild_precession_rad', null, null, [$mass_msun, $semi_major_axis_au, $eccentricity]);
    }

    /** d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. */
    public static function orbit_schwarzschild_precession_rad_with(Settings $settings, float $mass_msun, float $semi_major_axis_au, float $eccentricity): float
    {
        return Native::plain('orbit_schwarzschild_precession_rad_with', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity]);
    }

    /** z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. */
    public static function orbit_relativistic_redshift(float $mass_msun, float $semi_major_axis_au, float $eccentricity, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_relativistic_redshift', null, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $eccentric_anomaly_rad]);
    }

    /** z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. */
    public static function orbit_relativistic_redshift_with(Settings $settings, float $mass_msun, float $semi_major_axis_au, float $eccentricity, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_relativistic_redshift_with', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $eccentric_anomaly_rad]);
    }

    /** delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. */
    public static function orbit_roemer_delay_s(float $semi_major_axis_au, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_roemer_delay_s', null, null, [$semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. */
    public static function orbit_roemer_delay_s_with(Settings $settings, float $semi_major_axis_au, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_roemer_delay_s_with', $settings, null, [$semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. */
    public static function orbit_shapiro_delay_s(float $mass_msun, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_shapiro_delay_s', null, null, [$mass_msun, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. */
    public static function orbit_shapiro_delay_s_with(Settings $settings, float $mass_msun, float $eccentricity, float $inclination_rad, float $pericentre_rad, float $eccentric_anomaly_rad): float
    {
        return Native::plain('orbit_shapiro_delay_s_with', $settings, null, [$mass_msun, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. */
    public static function remnant_qnm_frequency_hz(string $mode_key, float $mass_final_msun, float $spin_final): float
    {
        return Native::plain('remnant_qnm_frequency_hz', null, $mode_key, [$mass_final_msun, $spin_final]);
    }

    /** f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. */
    public static function remnant_qnm_frequency_hz_with(Settings $settings, string $mode_key, float $mass_final_msun, float $spin_final): float
    {
        return Native::plain('remnant_qnm_frequency_hz_with', $settings, $mode_key, [$mass_final_msun, $spin_final]);
    }

    /** Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. */
    public static function remnant_qnm_quality_factor(string $mode_key, float $spin_final): float
    {
        return Native::plain('remnant_qnm_quality_factor', null, $mode_key, [$spin_final]);
    }

    /** Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. */
    public static function accretion_bondi_accretion_rate_msun_yr_u(Settings $settings, Measured $mass_msun, Measured $density, Measured $sound_speed, Measured $adiabatic_index): Uncertain
    {
        return Native::uncertain('accretion_bondi_accretion_rate_msun_yr_u', $settings, null, [$mass_msun, $density, $sound_speed, $adiabatic_index]);
    }

    /** Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. */
    public static function accretion_bondi_accretion_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_bondi_accretion_rate_msun_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. */
    public static function accretion_bondi_eigenvalue_u(Measured $adiabatic_index): Uncertain
    {
        return Native::uncertain('accretion_bondi_eigenvalue_u', null, null, [$adiabatic_index]);
    }

    /** ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. */
    public static function accretion_bondi_eigenvalue_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_bondi_eigenvalue_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(Settings $settings, Measured $mass_msun, Measured $density, Measured $sound_speed, Measured $relative_speed): Uncertain
    {
        return Native::uncertain('accretion_bondi_hoyle_lyttleton_rate_msun_yr_u', $settings, null, [$mass_msun, $density, $sound_speed, $relative_speed]);
    }

    /** Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. */
    public static function accretion_bondi_radius_u(Settings $settings, Measured $mass_msun, Measured $sound_speed): Uncertain
    {
        return Native::uncertain('accretion_bondi_radius_u', $settings, null, [$mass_msun, $sound_speed]);
    }

    /** R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. */
    public static function accretion_bondi_radius_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_bondi_radius_propagate', $settings, null, 2, $values, $std_devs, $correlation);
    }

    /** t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. */
    public static function accretion_disc_viscous_time_yr_u(Settings $settings, Measured $mass_msun, Measured $radius_rg, Measured $viscosity_alpha, Measured $aspect_ratio): Uncertain
    {
        return Native::uncertain('accretion_disc_viscous_time_yr_u', $settings, null, [$mass_msun, $radius_rg, $viscosity_alpha, $aspect_ratio]);
    }

    /** t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. */
    public static function accretion_disc_viscous_time_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_disc_viscous_time_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. */
    public static function accretion_eddington_accretion_rate_msun_yr_u(Settings $settings, Measured $mass_msun): Uncertain
    {
        return Native::uncertain('accretion_eddington_accretion_rate_msun_yr_u', $settings, null, [$mass_msun]);
    }

    /** Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. */
    public static function accretion_eddington_accretion_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_eddington_accretion_rate_msun_yr_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. */
    public static function accretion_eddington_luminosity_erg_s_u(Settings $settings, Measured $mass_msun): Uncertain
    {
        return Native::uncertain('accretion_eddington_luminosity_erg_s_u', $settings, null, [$mass_msun]);
    }

    /** L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. */
    public static function accretion_eddington_luminosity_erg_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_eddington_luminosity_erg_s_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. */
    public static function accretion_thin_disc_flux_u(Settings $settings, Measured $mass_msun, Measured $accretion_rate_msun_yr, Measured $radius_rg, Measured $inner_radius_rg): Uncertain
    {
        return Native::uncertain('accretion_thin_disc_flux_u', $settings, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. */
    public static function accretion_thin_disc_flux_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_thin_disc_flux_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. */
    public static function accretion_thin_disc_temperature_u(Settings $settings, Measured $mass_msun, Measured $accretion_rate_msun_yr, Measured $radius_rg, Measured $inner_radius_rg): Uncertain
    {
        return Native::uncertain('accretion_thin_disc_temperature_u', $settings, null, [$mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg]);
    }

    /** T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. */
    public static function accretion_thin_disc_temperature_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_thin_disc_temperature_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. */
    public static function accretion_toomre_q_gas_u(Settings $settings, Measured $sound_speed, Measured $epicyclic_frequency, Measured $surface_density): Uncertain
    {
        return Native::uncertain('accretion_toomre_q_gas_u', $settings, null, [$sound_speed, $epicyclic_frequency, $surface_density]);
    }

    /** Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. */
    public static function accretion_toomre_q_gas_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('accretion_toomre_q_gas_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. */
    public static function binary_chirp_mass_msun_u(Measured $mass1_msun, Measured $mass2_msun): Uncertain
    {
        return Native::uncertain('binary_chirp_mass_msun_u', null, null, [$mass1_msun, $mass2_msun]);
    }

    /** Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. */
    public static function binary_chirp_mass_msun_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('binary_chirp_mass_msun_propagate', null, null, 2, $values, $std_devs, $correlation);
    }

    /** F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. */
    public static function binary_eccentricity_enhancement_u(Measured $eccentricity): Uncertain
    {
        return Native::uncertain('binary_eccentricity_enhancement_u', null, null, [$eccentricity]);
    }

    /** F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. */
    public static function binary_eccentricity_enhancement_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('binary_eccentricity_enhancement_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. */
    public static function binary_merger_time_yr_u(Settings $settings, Measured $mass1_msun, Measured $mass2_msun, Measured $semi_major_axis_pc, Measured $eccentricity): Uncertain
    {
        return Native::uncertain('binary_merger_time_yr_u', $settings, null, [$mass1_msun, $mass2_msun, $semi_major_axis_pc, $eccentricity]);
    }

    /** T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. */
    public static function binary_merger_time_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('binary_merger_time_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. */
    public static function binary_stellar_hardening_time_yr_u(Settings $settings, Measured $semi_major_axis_pc, Measured $stellar_density_msun_pc3, Measured $velocity_dispersion_km_s, Measured $hardening_rate): Uncertain
    {
        return Native::uncertain('binary_stellar_hardening_time_yr_u', $settings, null, [$semi_major_axis_pc, $stellar_density_msun_pc3, $velocity_dispersion_km_s, $hardening_rate]);
    }

    /** a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. */
    public static function binary_stellar_hardening_time_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('binary_stellar_hardening_time_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. */
    public static function gw_background_characteristic_strain_u(Measured $frequency_hz, Measured $amplitude, Measured $reference_frequency_hz, Measured $spectral_exponent): Uncertain
    {
        return Native::uncertain('gw_background_characteristic_strain_u', null, null, [$frequency_hz, $amplitude, $reference_frequency_hz, $spectral_exponent]);
    }

    /** h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. */
    public static function gw_background_characteristic_strain_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('gw_background_characteristic_strain_propagate', null, null, 4, $values, $std_devs, $correlation);
    }

    /** f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. */
    public static function gw_gw_frequency_hz_u(Settings $settings, Measured $orbital_period_yr, Measured $redshift): Uncertain
    {
        return Native::uncertain('gw_gw_frequency_hz_u', $settings, null, [$orbital_period_yr, $redshift]);
    }

    /** f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. */
    public static function gw_gw_frequency_hz_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('gw_gw_frequency_hz_propagate', $settings, null, 2, $values, $std_devs, $correlation);
    }

    /** Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. */
    public static function gw_hellings_downs_u(Measured $separation_rad): Uncertain
    {
        return Native::uncertain('gw_hellings_downs_u', null, null, [$separation_rad]);
    }

    /** Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. */
    public static function gw_hellings_downs_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('gw_hellings_downs_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. */
    public static function gw_strain_amplitude_face_on_u(Settings $settings, Measured $chirp_mass_msun, Measured $gw_frequency_hz, Measured $distance_mpc): Uncertain
    {
        return Native::uncertain('gw_strain_amplitude_face_on_u', $settings, null, [$chirp_mass_msun, $gw_frequency_hz, $distance_mpc]);
    }

    /** h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. */
    public static function gw_strain_amplitude_face_on_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('gw_strain_amplitude_face_on_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. */
    public static function kerr_gravitational_radius_u(Settings $settings, Measured $mass_msun): Uncertain
    {
        return Native::uncertain('kerr_gravitational_radius_u', $settings, null, [$mass_msun]);
    }

    /** r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. */
    public static function kerr_gravitational_radius_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_gravitational_radius_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_horizon_radius_rg_u(Measured $spin): Uncertain
    {
        return Native::uncertain('kerr_horizon_radius_rg_u', null, null, [$spin]);
    }

    /** 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_horizon_radius_rg_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_horizon_radius_rg_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. */
    public static function kerr_isco_efficiency_u(Measured $spin): Uncertain
    {
        return Native::uncertain('kerr_isco_efficiency_u', null, null, [$spin]);
    }

    /** 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. */
    public static function kerr_isco_efficiency_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_isco_efficiency_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. */
    public static function kerr_isco_radius_rg_u(Measured $spin): Uncertain
    {
        return Native::uncertain('kerr_isco_radius_rg_u', null, null, [$spin]);
    }

    /** r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. */
    public static function kerr_isco_radius_rg_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_isco_radius_rg_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. */
    public static function kerr_orbit_specific_energy_u(Measured $spin, Measured $radius_rg): Uncertain
    {
        return Native::uncertain('kerr_orbit_specific_energy_u', null, null, [$spin, $radius_rg]);
    }

    /** (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. */
    public static function kerr_orbit_specific_energy_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_orbit_specific_energy_propagate', null, null, 2, $values, $std_devs, $correlation);
    }

    /** c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_orbital_frequency_hz_u(Settings $settings, Measured $mass_msun, Measured $spin, Measured $radius_rg): Uncertain
    {
        return Native::uncertain('kerr_orbital_frequency_hz_u', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_orbital_frequency_hz_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_orbital_frequency_hz_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_photon_orbit_radius_rg_u(Measured $spin): Uncertain
    {
        return Native::uncertain('kerr_photon_orbit_radius_rg_u', null, null, [$spin]);
    }

    /** 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. */
    public static function kerr_photon_orbit_radius_rg_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_photon_orbit_radius_rg_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_radial_epicyclic_frequency_hz_u(Settings $settings, Measured $mass_msun, Measured $spin, Measured $radius_rg): Uncertain
    {
        return Native::uncertain('kerr_radial_epicyclic_frequency_hz_u', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_radial_epicyclic_frequency_hz_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_radial_epicyclic_frequency_hz_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. */
    public static function kerr_spin_from_isco_efficiency_u(Measured $efficiency): Uncertain
    {
        return Native::uncertain('kerr_spin_from_isco_efficiency_u', null, null, [$efficiency]);
    }

    /** r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. */
    public static function kerr_spin_from_isco_efficiency_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_spin_from_isco_efficiency_propagate', null, null, 1, $values, $std_devs, $correlation);
    }

    /** orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_vertical_epicyclic_frequency_hz_u(Settings $settings, Measured $mass_msun, Measured $spin, Measured $radius_rg): Uncertain
    {
        return Native::uncertain('kerr_vertical_epicyclic_frequency_hz_u', $settings, null, [$mass_msun, $spin, $radius_rg]);
    }

    /** orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function kerr_vertical_epicyclic_frequency_hz_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('kerr_vertical_epicyclic_frequency_hz_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** E - e sin E = m. Units: radians. */
    public static function orbit_eccentric_anomaly_rad_u(Measured $mean_anomaly_rad, Measured $eccentricity): Uncertain
    {
        return Native::uncertain('orbit_eccentric_anomaly_rad_u', null, null, [$mean_anomaly_rad, $eccentricity]);
    }

    /** E - e sin E = m. Units: radians. */
    public static function orbit_eccentric_anomaly_rad_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_eccentric_anomaly_rad_propagate', null, null, 2, $values, $std_devs, $correlation);
    }

    /** P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. */
    public static function orbit_orbital_period_yr_u(Settings $settings, Measured $mass_msun, Measured $semi_major_axis_au): Uncertain
    {
        return Native::uncertain('orbit_orbital_period_yr_u', $settings, null, [$mass_msun, $semi_major_axis_au]);
    }

    /** P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. */
    public static function orbit_orbital_period_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_orbital_period_yr_propagate', $settings, null, 2, $values, $std_devs, $correlation);
    }

    /** dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. */
    public static function orbit_radial_velocity_km_s_u(Settings $settings, Measured $mass_msun, Measured $semi_major_axis_au, Measured $eccentricity, Measured $inclination_rad, Measured $pericentre_rad, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_radial_velocity_km_s_u', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. */
    public static function orbit_radial_velocity_km_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_radial_velocity_km_s_propagate', $settings, null, 6, $values, $std_devs, $correlation);
    }

    /** z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. */
    public static function orbit_relativistic_redshift_u(Settings $settings, Measured $mass_msun, Measured $semi_major_axis_au, Measured $eccentricity, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_relativistic_redshift_u', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity, $eccentric_anomaly_rad]);
    }

    /** z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. */
    public static function orbit_relativistic_redshift_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_relativistic_redshift_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. */
    public static function orbit_roemer_delay_s_u(Settings $settings, Measured $semi_major_axis_au, Measured $eccentricity, Measured $inclination_rad, Measured $pericentre_rad, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_roemer_delay_s_u', $settings, null, [$semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. */
    public static function orbit_roemer_delay_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_roemer_delay_s_propagate', $settings, null, 5, $values, $std_devs, $correlation);
    }

    /** d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. */
    public static function orbit_schwarzschild_precession_rad_u(Settings $settings, Measured $mass_msun, Measured $semi_major_axis_au, Measured $eccentricity): Uncertain
    {
        return Native::uncertain('orbit_schwarzschild_precession_rad_u', $settings, null, [$mass_msun, $semi_major_axis_au, $eccentricity]);
    }

    /** d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. */
    public static function orbit_schwarzschild_precession_rad_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_schwarzschild_precession_rad_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. */
    public static function orbit_shapiro_delay_s_u(Settings $settings, Measured $mass_msun, Measured $eccentricity, Measured $inclination_rad, Measured $pericentre_rad, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_shapiro_delay_s_u', $settings, null, [$mass_msun, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. */
    public static function orbit_shapiro_delay_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_shapiro_delay_s_propagate', $settings, null, 5, $values, $std_devs, $correlation);
    }

    /** east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_east_arcsec_u(Measured $semi_major_axis_arcsec, Measured $eccentricity, Measured $inclination_rad, Measured $node_rad, Measured $pericentre_rad, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_sky_offset_east_arcsec_u', null, null, [$semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_east_arcsec_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_sky_offset_east_arcsec_propagate', null, null, 6, $values, $std_devs, $correlation);
    }

    /** north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_north_arcsec_u(Measured $semi_major_axis_arcsec, Measured $eccentricity, Measured $inclination_rad, Measured $node_rad, Measured $pericentre_rad, Measured $eccentric_anomaly_rad): Uncertain
    {
        return Native::uncertain('orbit_sky_offset_north_arcsec_u', null, null, [$semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad]);
    }

    /** north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. */
    public static function orbit_sky_offset_north_arcsec_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_sky_offset_north_arcsec_propagate', null, null, 6, $values, $std_devs, $correlation);
    }

    /** f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. */
    public static function orbit_true_anomaly_rad_u(Measured $eccentric_anomaly_rad, Measured $eccentricity): Uncertain
    {
        return Native::uncertain('orbit_true_anomaly_rad_u', null, null, [$eccentric_anomaly_rad, $eccentricity]);
    }

    /** f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. */
    public static function orbit_true_anomaly_rad_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('orbit_true_anomaly_rad_propagate', null, null, 2, $values, $std_devs, $correlation);
    }

    /** M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. */
    public static function remnant_final_mass_fraction_u(Settings $settings, Measured $mass_ratio, Measured $spin1_parallel, Measured $spin2_parallel): Uncertain
    {
        return Native::uncertain('remnant_final_mass_fraction_u', $settings, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. */
    public static function remnant_final_mass_fraction_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_final_mass_fraction_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). */
    public static function remnant_final_spin_u(Settings $settings, Measured $mass_ratio, Measured $spin1, Measured $spin2, Measured $tilt1_rad, Measured $tilt2_rad, Measured $delta_phi_rad): Uncertain
    {
        return Native::uncertain('remnant_final_spin_u', $settings, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad]);
    }

    /** chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). */
    public static function remnant_final_spin_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_final_spin_propagate', $settings, null, 6, $values, $std_devs, $correlation);
    }

    /** a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. */
    public static function remnant_final_spin_aligned_u(Settings $settings, Measured $mass_ratio, Measured $spin1_parallel, Measured $spin2_parallel): Uncertain
    {
        return Native::uncertain('remnant_final_spin_aligned_u', $settings, null, [$mass_ratio, $spin1_parallel, $spin2_parallel]);
    }

    /** a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. */
    public static function remnant_final_spin_aligned_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_final_spin_aligned_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). */
    public static function remnant_recoil_speed_km_s_u(Settings $settings, Measured $mass_ratio, Measured $spin1, Measured $spin2, Measured $tilt1_rad, Measured $tilt2_rad, Measured $delta_phi_rad, Measured $phase_rad): Uncertain
    {
        return Native::uncertain('remnant_recoil_speed_km_s_u', $settings, null, [$mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad, $phase_rad]);
    }

    /** v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). */
    public static function remnant_recoil_speed_km_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_recoil_speed_km_s_propagate', $settings, null, 7, $values, $std_devs, $correlation);
    }

    /** (1 - eps_r) Mdot. Units: solar masses for each year. */
    public static function subgrid_black_hole_growth_rate_msun_yr_u(Settings $settings, Measured $accretion_rate_msun_yr): Uncertain
    {
        return Native::uncertain('subgrid_black_hole_growth_rate_msun_yr_u', $settings, null, [$accretion_rate_msun_yr]);
    }

    /** (1 - eps_r) Mdot. Units: solar masses for each year. */
    public static function subgrid_black_hole_growth_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('subgrid_black_hole_growth_rate_msun_yr_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function subgrid_capped_bondi_rate_msun_yr_u(Settings $settings, Measured $mass_msun, Measured $density, Measured $sound_speed, Measured $relative_speed, Measured $boost_factor): Uncertain
    {
        return Native::uncertain('subgrid_capped_bondi_rate_msun_yr_u', $settings, null, [$mass_msun, $density, $sound_speed, $relative_speed, $boost_factor]);
    }

    /** min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. */
    public static function subgrid_capped_bondi_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('subgrid_capped_bondi_rate_msun_yr_propagate', $settings, null, 5, $values, $std_devs, $correlation);
    }

    /** 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. */
    public static function subgrid_density_boost_factor_u(Settings $settings, Measured $hydrogen_density_cm3): Uncertain
    {
        return Native::uncertain('subgrid_density_boost_factor_u', $settings, null, [$hydrogen_density_cm3]);
    }

    /** 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. */
    public static function subgrid_density_boost_factor_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('subgrid_density_boost_factor_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. */
    public static function subgrid_rotation_limited_accretion_factor_u(Measured $sound_speed, Measured $rotation_speed, Measured $viscosity_parameter): Uncertain
    {
        return Native::uncertain('subgrid_rotation_limited_accretion_factor_u', null, null, [$sound_speed, $rotation_speed, $viscosity_parameter]);
    }

    /** min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. */
    public static function subgrid_rotation_limited_accretion_factor_propagate(array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('subgrid_rotation_limited_accretion_factor_propagate', null, null, 3, $values, $std_devs, $correlation);
    }

    /** eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. */
    public static function subgrid_thermal_feedback_power_erg_s_u(Settings $settings, Measured $accretion_rate_msun_yr): Uncertain
    {
        return Native::uncertain('subgrid_thermal_feedback_power_erg_s_u', $settings, null, [$accretion_rate_msun_yr]);
    }

    /** eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. */
    public static function subgrid_thermal_feedback_power_erg_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('subgrid_thermal_feedback_power_erg_s_propagate', $settings, null, 1, $values, $std_devs, $correlation);
    }

    /** d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. */
    public static function tde_debris_energy_spread_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_debris_energy_spread_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. */
    public static function tde_debris_energy_spread_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_debris_energy_spread_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. */
    public static function tde_fallback_rate_msun_yr_u(Settings $settings, Measured $time_yr, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_fallback_rate_msun_yr_u', $settings, null, [$time_yr, $mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. */
    public static function tde_fallback_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_fallback_rate_msun_yr_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. */
    public static function tde_fallback_time_yr_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_fallback_time_yr_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. */
    public static function tde_fallback_time_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_fallback_time_yr_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. */
    public static function tde_hills_mass_msun_u(Settings $settings, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_hills_mass_msun_u', $settings, null, [$star_mass_msun, $star_radius_rsun]);
    }

    /** G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. */
    public static function tde_hills_mass_msun_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_hills_mass_msun_propagate', $settings, null, 2, $values, $std_devs, $correlation);
    }

    /** peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. */
    public static function tde_peak_fallback_eddington_ratio_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_peak_fallback_eddington_ratio_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. */
    public static function tde_peak_fallback_eddington_ratio_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_peak_fallback_eddington_ratio_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. */
    public static function tde_peak_fallback_rate_msun_yr_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_peak_fallback_rate_msun_yr_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. */
    public static function tde_peak_fallback_rate_msun_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_peak_fallback_rate_msun_yr_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. */
    public static function tde_penetration_factor_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun, Measured $pericentre_radius): Uncertain
    {
        return Native::uncertain('tde_penetration_factor_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun, $pericentre_radius]);
    }

    /** beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. */
    public static function tde_penetration_factor_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_penetration_factor_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. */
    public static function tde_super_eddington_end_time_yr_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_super_eddington_end_time_yr_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. */
    public static function tde_super_eddington_end_time_yr_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_super_eddington_end_time_yr_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. */
    public static function tde_tidal_radius_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_tidal_radius_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. */
    public static function tde_tidal_radius_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_tidal_radius_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** r_t c^2 / (G M). Units: as tidal_radius; result has no unit. */
    public static function tde_tidal_radius_rg_u(Settings $settings, Measured $mass_msun, Measured $star_mass_msun, Measured $star_radius_rsun): Uncertain
    {
        return Native::uncertain('tde_tidal_radius_rg_u', $settings, null, [$mass_msun, $star_mass_msun, $star_radius_rsun]);
    }

    /** r_t c^2 / (G M). Units: as tidal_radius; result has no unit. */
    public static function tde_tidal_radius_rg_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('tde_tidal_radius_rg_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_outflow_speed_km_s_u(Settings $settings, Measured $velocity_dispersion_km_s, Measured $eddington_ratio, Measured $gas_fraction_ratio, Measured $adiabatic_index): Uncertain
    {
        return Native::uncertain('winds_energy_driven_outflow_speed_km_s_u', $settings, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio, $adiabatic_index]);
    }

    /** v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_outflow_speed_km_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('winds_energy_driven_outflow_speed_km_s_propagate', $settings, null, 4, $values, $std_devs, $correlation);
    }

    /** v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_shell_speed_km_s_u(Settings $settings, Measured $velocity_dispersion_km_s, Measured $eddington_ratio, Measured $gas_fraction_ratio): Uncertain
    {
        return Native::uncertain('winds_energy_driven_shell_speed_km_s_u', $settings, null, [$velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio]);
    }

    /** v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. */
    public static function winds_energy_driven_shell_speed_km_s_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('winds_energy_driven_shell_speed_km_s_propagate', $settings, null, 3, $values, $std_devs, $correlation);
    }

    /** M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. */
    public static function winds_momentum_driven_critical_mass_msun_u(Settings $settings, Measured $velocity_dispersion_km_s, Measured $gas_fraction): Uncertain
    {
        return Native::uncertain('winds_momentum_driven_critical_mass_msun_u', $settings, null, [$velocity_dispersion_km_s, $gas_fraction]);
    }

    /** M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. */
    public static function winds_momentum_driven_critical_mass_msun_propagate(Settings $settings, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('winds_momentum_driven_critical_mass_msun_propagate', $settings, null, 2, $values, $std_devs, $correlation);
    }

    /** f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. */
    public static function remnant_qnm_frequency_hz_u(Settings $settings, string $mode_key, Measured $mass_final_msun, Measured $spin_final): Uncertain
    {
        return Native::uncertain('remnant_qnm_frequency_hz_u', $settings, $mode_key, [$mass_final_msun, $spin_final]);
    }

    /** f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. */
    public static function remnant_qnm_frequency_hz_propagate(Settings $settings, string $mode_key, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_qnm_frequency_hz_propagate', $settings, $mode_key, 2, $values, $std_devs, $correlation);
    }

    /** Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. */
    public static function remnant_qnm_quality_factor_u(string $mode_key, Measured $spin_final): Uncertain
    {
        return Native::uncertain('remnant_qnm_quality_factor_u', null, $mode_key, [$spin_final]);
    }

    /** Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. */
    public static function remnant_qnm_quality_factor_propagate(string $mode_key, array $values, array $std_devs, ?array $correlation = null): Uncertain
    {
        return Native::propagate('remnant_qnm_quality_factor_propagate', null, $mode_key, 1, $values, $std_devs, $correlation);
    }

    /** 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. */
    public static function batch_horizon_radius_rg(array $spin): array
    {
        return Native::batch('batch_horizon_radius_rg', null, [$spin]);
    }

    /** r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. */
    public static function batch_isco_radius_rg(array $spin): array
    {
        return Native::batch('batch_isco_radius_rg', null, [$spin]);
    }

    /** 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. */
    public static function batch_photon_orbit_radius_rg(array $spin): array
    {
        return Native::batch('batch_photon_orbit_radius_rg', null, [$spin]);
    }

    /** 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. */
    public static function batch_isco_efficiency(array $spin): array
    {
        return Native::batch('batch_isco_efficiency', null, [$spin]);
    }

    /** c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. */
    public static function batch_orbital_frequency_hz_with(Settings $settings, array $mass_msun, array $spin, array $radius_rg): array
    {
        return Native::batch('batch_orbital_frequency_hz_with', $settings, [$mass_msun, $spin, $radius_rg]);
    }

    /** f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. */
    public static function batch_gw_frequency_hz_with(Settings $settings, array $orbital_period_yr, array $redshift): array
    {
        return Native::batch('batch_gw_frequency_hz_with', $settings, [$orbital_period_yr, $redshift]);
    }

    /** h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. */
    public static function batch_strain_amplitude_face_on_with(Settings $settings, array $chirp_mass_msun, array $gw_frequency_hz, array $distance_mpc): array
    {
        return Native::batch('batch_strain_amplitude_face_on_with', $settings, [$chirp_mass_msun, $gw_frequency_hz, $distance_mpc]);
    }

}
