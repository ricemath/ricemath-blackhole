# Written by tools/gen_perl.py from capi/include/ricemath_blackhole.h. Do not edit.
package Math::RiceMath::Blackhole::Functions;
use strict;
use warnings;

our $VERSION = '0.001';

%Math::RiceMath::Blackhole::FN = (
    kerr_gravitational_radius => [ ['mass_msun'], 0, 1, 1, 1 ],
    kerr_horizon_radius_rg => [ ['spin'], 0, 0, 0, 0 ],
    kerr_isco_efficiency => [ ['spin'], 0, 0, 0, 0 ],
    kerr_isco_radius_rg => [ ['spin'], 0, 0, 0, 0 ],
    kerr_orbit_specific_energy => [ ['spin', 'radius_rg'], 0, 0, 0, 0 ],
    kerr_orbital_frequency_hz => [ ['mass_msun', 'spin', 'radius_rg'], 0, 1, 1, 1 ],
    kerr_photon_orbit_radius_rg => [ ['spin'], 0, 0, 0, 0 ],
    kerr_radial_epicyclic_frequency_hz => [ ['mass_msun', 'spin', 'radius_rg'], 0, 1, 1, 1 ],
    kerr_spin_from_isco_efficiency => [ ['efficiency'], 0, 0, 0, 0 ],
    kerr_vertical_epicyclic_frequency_hz => [ ['mass_msun', 'spin', 'radius_rg'], 0, 1, 1, 1 ],
    accretion_bondi_accretion_rate_msun_yr => [ ['mass_msun', 'density', 'sound_speed', 'adiabatic_index'], 0, 1, 1, 1 ],
    accretion_bondi_eigenvalue => [ ['adiabatic_index'], 0, 0, 0, 0 ],
    accretion_bondi_hoyle_lyttleton_rate_msun_yr => [ ['mass_msun', 'density', 'sound_speed', 'relative_speed'], 0, 1, 1, 1 ],
    accretion_bondi_radius => [ ['mass_msun', 'sound_speed'], 0, 1, 1, 1 ],
    accretion_disc_viscous_time_yr => [ ['mass_msun', 'radius_rg', 'viscosity_alpha', 'aspect_ratio'], 0, 1, 1, 1 ],
    accretion_eddington_accretion_rate_msun_yr => [ ['mass_msun'], 0, 1, 1, 1 ],
    accretion_eddington_luminosity_erg_s => [ ['mass_msun'], 0, 1, 1, 1 ],
    accretion_thin_disc_flux => [ ['mass_msun', 'accretion_rate_msun_yr', 'radius_rg', 'inner_radius_rg'], 0, 1, 1, 1 ],
    accretion_thin_disc_temperature => [ ['mass_msun', 'accretion_rate_msun_yr', 'radius_rg', 'inner_radius_rg'], 0, 1, 1, 1 ],
    accretion_toomre_q_gas => [ ['sound_speed', 'epicyclic_frequency', 'surface_density'], 0, 1, 1, 1 ],
    winds_energy_driven_outflow_speed_km_s => [ ['velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio', 'adiabatic_index'], 0, 1, 1, 1 ],
    winds_energy_driven_shell_speed_km_s => [ ['velocity_dispersion_km_s', 'eddington_ratio', 'gas_fraction_ratio'], 0, 1, 1, 1 ],
    winds_momentum_driven_critical_mass_msun => [ ['velocity_dispersion_km_s', 'gas_fraction'], 0, 1, 1, 1 ],
    subgrid_black_hole_growth_rate_msun_yr => [ ['accretion_rate_msun_yr'], 0, 1, 1, 1 ],
    subgrid_capped_bondi_rate_msun_yr => [ ['mass_msun', 'density', 'sound_speed', 'relative_speed', 'boost_factor'], 0, 1, 1, 1 ],
    subgrid_density_boost_factor => [ ['hydrogen_density_cm3'], 0, 1, 1, 1 ],
    subgrid_rotation_limited_accretion_factor => [ ['sound_speed', 'rotation_speed', 'viscosity_parameter'], 0, 0, 0, 0 ],
    subgrid_thermal_feedback_power_erg_s => [ ['accretion_rate_msun_yr'], 0, 1, 1, 1 ],
    tde_debris_energy_spread => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_fallback_rate_msun_yr => [ ['time_yr', 'mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_fallback_time_yr => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_hills_mass_msun => [ ['star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_peak_fallback_eddington_ratio => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_peak_fallback_rate_msun_yr => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_penetration_factor => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun', 'pericentre_radius'], 0, 1, 1, 1 ],
    tde_super_eddington_end_time_yr => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_tidal_radius => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    tde_tidal_radius_rg => [ ['mass_msun', 'star_mass_msun', 'star_radius_rsun'], 0, 1, 1, 1 ],
    binary_chirp_mass_msun => [ ['mass1_msun', 'mass2_msun'], 0, 0, 0, 0 ],
    binary_eccentricity_enhancement => [ ['eccentricity'], 0, 0, 0, 0 ],
    binary_merger_time_yr => [ ['mass1_msun', 'mass2_msun', 'semi_major_axis_pc', 'eccentricity'], 0, 1, 1, 1 ],
    binary_stellar_hardening_time_yr => [ ['semi_major_axis_pc', 'stellar_density_msun_pc3', 'velocity_dispersion_km_s', 'hardening_rate'], 0, 1, 1, 1 ],
    gw_background_characteristic_strain => [ ['frequency_hz', 'amplitude', 'reference_frequency_hz', 'spectral_exponent'], 0, 0, 0, 0 ],
    gw_gw_frequency_hz => [ ['orbital_period_yr', 'redshift'], 0, 1, 1, 1 ],
    gw_hellings_downs => [ ['separation_rad'], 0, 0, 0, 0 ],
    gw_strain_amplitude_face_on => [ ['chirp_mass_msun', 'gw_frequency_hz', 'distance_mpc'], 0, 1, 1, 1 ],
    remnant_final_mass_fraction => [ ['mass_ratio', 'spin1_parallel', 'spin2_parallel'], 0, 1, 1, 1 ],
    remnant_final_spin => [ ['mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad'], 0, 1, 1, 1 ],
    remnant_final_spin_aligned => [ ['mass_ratio', 'spin1_parallel', 'spin2_parallel'], 0, 1, 1, 1 ],
    remnant_qnm_frequency_hz => [ ['mass_final_msun', 'spin_final'], 1, 1, 1, 1 ],
    remnant_qnm_quality_factor => [ ['spin_final'], 1, 0, 0, 0 ],
    remnant_recoil_speed_km_s => [ ['mass_ratio', 'spin1', 'spin2', 'tilt1_rad', 'tilt2_rad', 'delta_phi_rad', 'phase_rad'], 0, 1, 1, 1 ],
    orbit_eccentric_anomaly_rad => [ ['mean_anomaly_rad', 'eccentricity'], 0, 0, 0, 0 ],
    orbit_orbital_period_yr => [ ['mass_msun', 'semi_major_axis_au'], 0, 1, 1, 1 ],
    orbit_radial_velocity_km_s => [ ['mass_msun', 'semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'], 0, 1, 1, 1 ],
    orbit_relativistic_redshift => [ ['mass_msun', 'semi_major_axis_au', 'eccentricity', 'eccentric_anomaly_rad'], 0, 1, 1, 1 ],
    orbit_roemer_delay_s => [ ['semi_major_axis_au', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'], 0, 1, 1, 1 ],
    orbit_schwarzschild_precession_rad => [ ['mass_msun', 'semi_major_axis_au', 'eccentricity'], 0, 1, 1, 1 ],
    orbit_shapiro_delay_s => [ ['mass_msun', 'eccentricity', 'inclination_rad', 'pericentre_rad', 'eccentric_anomaly_rad'], 0, 1, 1, 1 ],
    orbit_sky_offset_east_arcsec => [ ['semi_major_axis_arcsec', 'eccentricity', 'inclination_rad', 'node_rad', 'pericentre_rad', 'eccentric_anomaly_rad'], 0, 0, 0, 0 ],
    orbit_sky_offset_north_arcsec => [ ['semi_major_axis_arcsec', 'eccentricity', 'inclination_rad', 'node_rad', 'pericentre_rad', 'eccentric_anomaly_rad'], 0, 0, 0, 0 ],
    orbit_true_anomaly_rad => [ ['eccentric_anomaly_rad', 'eccentricity'], 0, 0, 0, 0 ],
);

# r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
# kerr_gravitational_radius($mass_msun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_gravitational_radius { return Math::RiceMath::Blackhole::_invoke( 'kerr_gravitational_radius', @_ ) }

# 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2.
# kerr_horizon_radius_rg($spin, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_horizon_radius_rg { return Math::RiceMath::Blackhole::_invoke( 'kerr_horizon_radius_rg', @_ ) }

# 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit.
# kerr_isco_efficiency($spin, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_isco_efficiency { return Math::RiceMath::Blackhole::_invoke( 'kerr_isco_efficiency', @_ ) }

# r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2.
# kerr_isco_radius_rg($spin, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_isco_radius_rg { return Math::RiceMath::Blackhole::_invoke( 'kerr_isco_radius_rg', @_ ) }

# (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
# kerr_orbit_specific_energy($spin, $radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_orbit_specific_energy { return Math::RiceMath::Blackhole::_invoke( 'kerr_orbit_specific_energy', @_ ) }

# c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
# kerr_orbital_frequency_hz($mass_msun, $spin, $radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_orbital_frequency_hz { return Math::RiceMath::Blackhole::_invoke( 'kerr_orbital_frequency_hz', @_ ) }

# 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2.
# kerr_photon_orbit_radius_rg($spin, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_photon_orbit_radius_rg { return Math::RiceMath::Blackhole::_invoke( 'kerr_photon_orbit_radius_rg', @_ ) }

# orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
# kerr_radial_epicyclic_frequency_hz($mass_msun, $spin, $radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_radial_epicyclic_frequency_hz { return Math::RiceMath::Blackhole::_invoke( 'kerr_radial_epicyclic_frequency_hz', @_ ) }

# r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin.
# kerr_spin_from_isco_efficiency($efficiency, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_spin_from_isco_efficiency { return Math::RiceMath::Blackhole::_invoke( 'kerr_spin_from_isco_efficiency', @_ ) }

# orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
# kerr_vertical_epicyclic_frequency_hz($mass_msun, $spin, $radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::kerr_vertical_epicyclic_frequency_hz { return Math::RiceMath::Blackhole::_invoke( 'kerr_vertical_epicyclic_frequency_hz', @_ ) }

# Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
# accretion_bondi_accretion_rate_msun_yr($mass_msun, $density, $sound_speed, $adiabatic_index, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_bondi_accretion_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'accretion_bondi_accretion_rate_msun_yr', @_ ) }

# ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit.
# accretion_bondi_eigenvalue($adiabatic_index, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_bondi_eigenvalue { return Math::RiceMath::Blackhole::_invoke( 'accretion_bondi_eigenvalue', @_ ) }

# Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
# accretion_bondi_hoyle_lyttleton_rate_msun_yr($mass_msun, $density, $sound_speed, $relative_speed, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_bondi_hoyle_lyttleton_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'accretion_bondi_hoyle_lyttleton_rate_msun_yr', @_ ) }

# R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
# accretion_bondi_radius($mass_msun, $sound_speed, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_bondi_radius { return Math::RiceMath::Blackhole::_invoke( 'accretion_bondi_radius', @_ ) }

# t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
# accretion_disc_viscous_time_yr($mass_msun, $radius_rg, $viscosity_alpha, $aspect_ratio, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_disc_viscous_time_yr { return Math::RiceMath::Blackhole::_invoke( 'accretion_disc_viscous_time_yr', @_ ) }

# Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
# accretion_eddington_accretion_rate_msun_yr($mass_msun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_eddington_accretion_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'accretion_eddington_accretion_rate_msun_yr', @_ ) }

# L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
# accretion_eddington_luminosity_erg_s($mass_msun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_eddington_luminosity_erg_s { return Math::RiceMath::Blackhole::_invoke( 'accretion_eddington_luminosity_erg_s', @_ ) }

# F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
# accretion_thin_disc_flux($mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_thin_disc_flux { return Math::RiceMath::Blackhole::_invoke( 'accretion_thin_disc_flux', @_ ) }

# T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
# accretion_thin_disc_temperature($mass_msun, $accretion_rate_msun_yr, $radius_rg, $inner_radius_rg, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_thin_disc_temperature { return Math::RiceMath::Blackhole::_invoke( 'accretion_thin_disc_temperature', @_ ) }

# Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
# accretion_toomre_q_gas($sound_speed, $epicyclic_frequency, $surface_density, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::accretion_toomre_q_gas { return Math::RiceMath::Blackhole::_invoke( 'accretion_toomre_q_gas', @_ ) }

# v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
# winds_energy_driven_outflow_speed_km_s($velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio, $adiabatic_index, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::winds_energy_driven_outflow_speed_km_s { return Math::RiceMath::Blackhole::_invoke( 'winds_energy_driven_outflow_speed_km_s', @_ ) }

# v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
# winds_energy_driven_shell_speed_km_s($velocity_dispersion_km_s, $eddington_ratio, $gas_fraction_ratio, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::winds_energy_driven_shell_speed_km_s { return Math::RiceMath::Blackhole::_invoke( 'winds_energy_driven_shell_speed_km_s', @_ ) }

# M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
# winds_momentum_driven_critical_mass_msun($velocity_dispersion_km_s, $gas_fraction, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::winds_momentum_driven_critical_mass_msun { return Math::RiceMath::Blackhole::_invoke( 'winds_momentum_driven_critical_mass_msun', @_ ) }

# (1 - eps_r) Mdot. Units: solar masses for each year.
# subgrid_black_hole_growth_rate_msun_yr($accretion_rate_msun_yr, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::subgrid_black_hole_growth_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'subgrid_black_hole_growth_rate_msun_yr', @_ ) }

# min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
# subgrid_capped_bondi_rate_msun_yr($mass_msun, $density, $sound_speed, $relative_speed, $boost_factor, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::subgrid_capped_bondi_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'subgrid_capped_bondi_rate_msun_yr', @_ ) }

# 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
# subgrid_density_boost_factor($hydrogen_density_cm3, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::subgrid_density_boost_factor { return Math::RiceMath::Blackhole::_invoke( 'subgrid_density_boost_factor', @_ ) }

# min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result.
# subgrid_rotation_limited_accretion_factor($sound_speed, $rotation_speed, $viscosity_parameter, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::subgrid_rotation_limited_accretion_factor { return Math::RiceMath::Blackhole::_invoke( 'subgrid_rotation_limited_accretion_factor', @_ ) }

# eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
# subgrid_thermal_feedback_power_erg_s($accretion_rate_msun_yr, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::subgrid_thermal_feedback_power_erg_s { return Math::RiceMath::Blackhole::_invoke( 'subgrid_thermal_feedback_power_erg_s', @_ ) }

# d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
# tde_debris_energy_spread($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_debris_energy_spread { return Math::RiceMath::Blackhole::_invoke( 'tde_debris_energy_spread', @_ ) }

# h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
# tde_fallback_rate_msun_yr($time_yr, $mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_fallback_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'tde_fallback_rate_msun_yr', @_ ) }

# t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
# tde_fallback_time_yr($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_fallback_time_yr { return Math::RiceMath::Blackhole::_invoke( 'tde_fallback_time_yr', @_ ) }

# G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
# tde_hills_mass_msun($star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_hills_mass_msun { return Math::RiceMath::Blackhole::_invoke( 'tde_hills_mass_msun', @_ ) }

# peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
# tde_peak_fallback_eddington_ratio($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_peak_fallback_eddington_ratio { return Math::RiceMath::Blackhole::_invoke( 'tde_peak_fallback_eddington_ratio', @_ ) }

# (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
# tde_peak_fallback_rate_msun_yr($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_peak_fallback_rate_msun_yr { return Math::RiceMath::Blackhole::_invoke( 'tde_peak_fallback_rate_msun_yr', @_ ) }

# beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
# tde_penetration_factor($mass_msun, $star_mass_msun, $star_radius_rsun, $pericentre_radius, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_penetration_factor { return Math::RiceMath::Blackhole::_invoke( 'tde_penetration_factor', @_ ) }

# t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
# tde_super_eddington_end_time_yr($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_super_eddington_end_time_yr { return Math::RiceMath::Blackhole::_invoke( 'tde_super_eddington_end_time_yr', @_ ) }

# r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
# tde_tidal_radius($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_tidal_radius { return Math::RiceMath::Blackhole::_invoke( 'tde_tidal_radius', @_ ) }

# r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
# tde_tidal_radius_rg($mass_msun, $star_mass_msun, $star_radius_rsun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::tde_tidal_radius_rg { return Math::RiceMath::Blackhole::_invoke( 'tde_tidal_radius_rg', @_ ) }

# Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses.
# binary_chirp_mass_msun($mass1_msun, $mass2_msun, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::binary_chirp_mass_msun { return Math::RiceMath::Blackhole::_invoke( 'binary_chirp_mass_msun', @_ ) }

# F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit.
# binary_eccentricity_enhancement($eccentricity, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::binary_eccentricity_enhancement { return Math::RiceMath::Blackhole::_invoke( 'binary_eccentricity_enhancement', @_ ) }

# T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
# binary_merger_time_yr($mass1_msun, $mass2_msun, $semi_major_axis_pc, $eccentricity, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::binary_merger_time_yr { return Math::RiceMath::Blackhole::_invoke( 'binary_merger_time_yr', @_ ) }

# a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
# binary_stellar_hardening_time_yr($semi_major_axis_pc, $stellar_density_msun_pc3, $velocity_dispersion_km_s, $hardening_rate, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::binary_stellar_hardening_time_yr { return Math::RiceMath::Blackhole::_invoke( 'binary_stellar_hardening_time_yr', @_ ) }

# h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit.
# gw_background_characteristic_strain($frequency_hz, $amplitude, $reference_frequency_hz, $spectral_exponent, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::gw_background_characteristic_strain { return Math::RiceMath::Blackhole::_invoke( 'gw_background_characteristic_strain', @_ ) }

# f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
# gw_gw_frequency_hz($orbital_period_yr, $redshift, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::gw_gw_frequency_hz { return Math::RiceMath::Blackhole::_invoke( 'gw_gw_frequency_hz', @_ ) }

# Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit.
# gw_hellings_downs($separation_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::gw_hellings_downs { return Math::RiceMath::Blackhole::_invoke( 'gw_hellings_downs', @_ ) }

# h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
# gw_strain_amplitude_face_on($chirp_mass_msun, $gw_frequency_hz, $distance_mpc, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::gw_strain_amplitude_face_on { return Math::RiceMath::Blackhole::_invoke( 'gw_strain_amplitude_face_on', @_ ) }

# M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
# remnant_final_mass_fraction($mass_ratio, $spin1_parallel, $spin2_parallel, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_final_mass_fraction { return Math::RiceMath::Blackhole::_invoke( 'remnant_final_mass_fraction', @_ ) }

# chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
# remnant_final_spin($mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_final_spin { return Math::RiceMath::Blackhole::_invoke( 'remnant_final_spin', @_ ) }

# a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
# remnant_final_spin_aligned($mass_ratio, $spin1_parallel, $spin2_parallel, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_final_spin_aligned { return Math::RiceMath::Blackhole::_invoke( 'remnant_final_spin_aligned', @_ ) }

# f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
# remnant_qnm_frequency_hz($mode_key, $mass_final_msun, $spin_final, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_qnm_frequency_hz { return Math::RiceMath::Blackhole::_invoke( 'remnant_qnm_frequency_hz', @_ ) }

# Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless.
# remnant_qnm_quality_factor($mode_key, $spin_final, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_qnm_quality_factor { return Math::RiceMath::Blackhole::_invoke( 'remnant_qnm_quality_factor', @_ ) }

# v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
# remnant_recoil_speed_km_s($mass_ratio, $spin1, $spin2, $tilt1_rad, $tilt2_rad, $delta_phi_rad, $phase_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::remnant_recoil_speed_km_s { return Math::RiceMath::Blackhole::_invoke( 'remnant_recoil_speed_km_s', @_ ) }

# E - e sin E = m. Units: radians.
# orbit_eccentric_anomaly_rad($mean_anomaly_rad, $eccentricity, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_eccentric_anomaly_rad { return Math::RiceMath::Blackhole::_invoke( 'orbit_eccentric_anomaly_rad', @_ ) }

# P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
# orbit_orbital_period_yr($mass_msun, $semi_major_axis_au, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_orbital_period_yr { return Math::RiceMath::Blackhole::_invoke( 'orbit_orbital_period_yr', @_ ) }

# dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
# orbit_radial_velocity_km_s($mass_msun, $semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_radial_velocity_km_s { return Math::RiceMath::Blackhole::_invoke( 'orbit_radial_velocity_km_s', @_ ) }

# z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
# orbit_relativistic_redshift($mass_msun, $semi_major_axis_au, $eccentricity, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_relativistic_redshift { return Math::RiceMath::Blackhole::_invoke( 'orbit_relativistic_redshift', @_ ) }

# delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
# orbit_roemer_delay_s($semi_major_axis_au, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_roemer_delay_s { return Math::RiceMath::Blackhole::_invoke( 'orbit_roemer_delay_s', @_ ) }

# d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
# orbit_schwarzschild_precession_rad($mass_msun, $semi_major_axis_au, $eccentricity, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_schwarzschild_precession_rad { return Math::RiceMath::Blackhole::_invoke( 'orbit_schwarzschild_precession_rad', @_ ) }

# delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
# orbit_shapiro_delay_s($mass_msun, $eccentricity, $inclination_rad, $pericentre_rad, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_shapiro_delay_s { return Math::RiceMath::Blackhole::_invoke( 'orbit_shapiro_delay_s', @_ ) }

# east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians.
# orbit_sky_offset_east_arcsec($semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_sky_offset_east_arcsec { return Math::RiceMath::Blackhole::_invoke( 'orbit_sky_offset_east_arcsec', @_ ) }

# north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians.
# orbit_sky_offset_north_arcsec($semi_major_axis_arcsec, $eccentricity, $inclination_rad, $node_rad, $pericentre_rad, $eccentric_anomaly_rad, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_sky_offset_north_arcsec { return Math::RiceMath::Blackhole::_invoke( 'orbit_sky_offset_north_arcsec', @_ ) }

# f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians.
# orbit_true_anomaly_rad($eccentric_anomaly_rad, $eccentricity, { std_dev => ..., settings => ..., correlation => ... })
sub Math::RiceMath::Blackhole::orbit_true_anomaly_rad { return Math::RiceMath::Blackhole::_invoke( 'orbit_true_anomaly_rad', @_ ) }

%Math::RiceMath::Blackhole::BATCH = (
    batch_horizon_radius_rg => [ ['spin'], 0 ],
    batch_isco_radius_rg => [ ['spin'], 0 ],
    batch_photon_orbit_radius_rg => [ ['spin'], 0 ],
    batch_isco_efficiency => [ ['spin'], 0 ],
    batch_orbital_frequency_hz_with => [ ['mass_msun', 'spin', 'radius_rg'], 1 ],
    batch_gw_frequency_hz_with => [ ['orbital_period_yr', 'redshift'], 1 ],
    batch_strain_amplitude_face_on_with => [ ['chirp_mass_msun', 'gw_frequency_hz', 'distance_mpc'], 1 ],
);

sub Math::RiceMath::Blackhole::batch_horizon_radius_rg { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_horizon_radius_rg', @_ ) }

sub Math::RiceMath::Blackhole::batch_isco_radius_rg { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_isco_radius_rg', @_ ) }

sub Math::RiceMath::Blackhole::batch_photon_orbit_radius_rg { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_photon_orbit_radius_rg', @_ ) }

sub Math::RiceMath::Blackhole::batch_isco_efficiency { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_isco_efficiency', @_ ) }

sub Math::RiceMath::Blackhole::batch_orbital_frequency_hz_with { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_orbital_frequency_hz_with', @_ ) }

sub Math::RiceMath::Blackhole::batch_gw_frequency_hz_with { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_gw_frequency_hz_with', @_ ) }

sub Math::RiceMath::Blackhole::batch_strain_amplitude_face_on_with { return Math::RiceMath::Blackhole::_invoke_batch( 'batch_strain_amplitude_face_on_with', @_ ) }

1;
