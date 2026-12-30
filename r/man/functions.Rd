% Written by tools/gen_rwrap.py from capi/include/ricemath_blackhole.h. Do not edit.
\name{functions}
\alias{functions}
\alias{kerr_gravitational_radius}
\alias{kerr_horizon_radius_rg}
\alias{kerr_isco_efficiency}
\alias{kerr_isco_radius_rg}
\alias{kerr_orbit_specific_energy}
\alias{kerr_orbital_frequency_hz}
\alias{kerr_photon_orbit_radius_rg}
\alias{kerr_radial_epicyclic_frequency_hz}
\alias{kerr_spin_from_isco_efficiency}
\alias{kerr_vertical_epicyclic_frequency_hz}
\alias{accretion_bondi_accretion_rate_msun_yr}
\alias{accretion_bondi_eigenvalue}
\alias{accretion_bondi_hoyle_lyttleton_rate_msun_yr}
\alias{accretion_bondi_radius}
\alias{accretion_disc_viscous_time_yr}
\alias{accretion_eddington_accretion_rate_msun_yr}
\alias{accretion_eddington_luminosity_erg_s}
\alias{accretion_thin_disc_flux}
\alias{accretion_thin_disc_temperature}
\alias{accretion_toomre_q_gas}
\alias{winds_energy_driven_outflow_speed_km_s}
\alias{winds_energy_driven_shell_speed_km_s}
\alias{winds_momentum_driven_critical_mass_msun}
\alias{subgrid_black_hole_growth_rate_msun_yr}
\alias{subgrid_capped_bondi_rate_msun_yr}
\alias{subgrid_density_boost_factor}
\alias{subgrid_rotation_limited_accretion_factor}
\alias{subgrid_thermal_feedback_power_erg_s}
\alias{tde_debris_energy_spread}
\alias{tde_fallback_rate_msun_yr}
\alias{tde_fallback_time_yr}
\alias{tde_hills_mass_msun}
\alias{tde_peak_fallback_eddington_ratio}
\alias{tde_peak_fallback_rate_msun_yr}
\alias{tde_penetration_factor}
\alias{tde_super_eddington_end_time_yr}
\alias{tde_tidal_radius}
\alias{tde_tidal_radius_rg}
\alias{binary_chirp_mass_msun}
\alias{binary_eccentricity_enhancement}
\alias{binary_merger_time_yr}
\alias{binary_stellar_hardening_time_yr}
\alias{gw_background_characteristic_strain}
\alias{gw_gw_frequency_hz}
\alias{gw_hellings_downs}
\alias{gw_strain_amplitude_face_on}
\alias{remnant_final_mass_fraction}
\alias{remnant_final_spin}
\alias{remnant_final_spin_aligned}
\alias{remnant_qnm_frequency_hz}
\alias{remnant_qnm_quality_factor}
\alias{remnant_recoil_speed_km_s}
\alias{orbit_eccentric_anomaly_rad}
\alias{orbit_orbital_period_yr}
\alias{orbit_radial_velocity_km_s}
\alias{orbit_relativistic_redshift}
\alias{orbit_roemer_delay_s}
\alias{orbit_schwarzschild_precession_rad}
\alias{orbit_shapiro_delay_s}
\alias{orbit_sky_offset_east_arcsec}
\alias{orbit_sky_offset_north_arcsec}
\alias{orbit_true_anomaly_rad}
\title{Black hole functions}
\description{One function for each function of the Rust library. See docs/pages/functions.md for the formulas, units and ranges. Each argument is a numeric vector (recycled to one length).}
\usage{
kerr_gravitational_radius(mass_msun, std_dev = NULL, settings = NULL)
kerr_horizon_radius_rg(spin, std_dev = NULL, settings = NULL)
kerr_isco_efficiency(spin, std_dev = NULL, settings = NULL)
kerr_isco_radius_rg(spin, std_dev = NULL, settings = NULL)
kerr_orbit_specific_energy(spin, radius_rg, std_dev = NULL, settings = NULL)
kerr_orbital_frequency_hz(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL)
kerr_photon_orbit_radius_rg(spin, std_dev = NULL, settings = NULL)
kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL)
kerr_spin_from_isco_efficiency(efficiency, std_dev = NULL, settings = NULL)
kerr_vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL)
accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index, std_dev = NULL, settings = NULL)
accretion_bondi_eigenvalue(adiabatic_index, std_dev = NULL, settings = NULL)
accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, std_dev = NULL, settings = NULL)
accretion_bondi_radius(mass_msun, sound_speed, std_dev = NULL, settings = NULL)
accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, std_dev = NULL, settings = NULL)
accretion_eddington_accretion_rate_msun_yr(mass_msun, std_dev = NULL, settings = NULL)
accretion_eddington_luminosity_erg_s(mass_msun, std_dev = NULL, settings = NULL)
accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, std_dev = NULL, settings = NULL)
accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, std_dev = NULL, settings = NULL)
accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density, std_dev = NULL, settings = NULL)
winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, std_dev = NULL, settings = NULL)
winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, std_dev = NULL, settings = NULL)
winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction, std_dev = NULL, settings = NULL)
subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr, std_dev = NULL, settings = NULL)
subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor, std_dev = NULL, settings = NULL)
subgrid_density_boost_factor(hydrogen_density_cm3, std_dev = NULL, settings = NULL)
subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter, std_dev = NULL, settings = NULL)
subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr, std_dev = NULL, settings = NULL)
tde_debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_hills_mass_msun(star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, std_dev = NULL, settings = NULL)
tde_super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_tidal_radius(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL)
binary_chirp_mass_msun(mass1_msun, mass2_msun, std_dev = NULL, settings = NULL)
binary_eccentricity_enhancement(eccentricity, std_dev = NULL, settings = NULL)
binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, std_dev = NULL, settings = NULL)
binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, std_dev = NULL, settings = NULL)
gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent, std_dev = NULL, settings = NULL)
gw_gw_frequency_hz(orbital_period_yr, redshift, std_dev = NULL, settings = NULL)
gw_hellings_downs(separation_rad, std_dev = NULL, settings = NULL)
gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc, std_dev = NULL, settings = NULL)
remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel, std_dev = NULL, settings = NULL)
remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, std_dev = NULL, settings = NULL)
remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel, std_dev = NULL, settings = NULL)
remnant_qnm_frequency_hz(mode_key, mass_final_msun, spin_final, std_dev = NULL, settings = NULL)
remnant_qnm_quality_factor(mode_key, spin_final, std_dev = NULL, settings = NULL)
remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, std_dev = NULL, settings = NULL)
orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity, std_dev = NULL, settings = NULL)
orbit_orbital_period_yr(mass_msun, semi_major_axis_au, std_dev = NULL, settings = NULL)
orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity, std_dev = NULL, settings = NULL)
orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL)
orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity, std_dev = NULL, settings = NULL)
}
\arguments{
\item{std_dev}{NULL, or a named list with the standard deviation of each argument (a missing name is 0). A number is taken for a function with one argument. The result is then a data frame with the columns value, std_dev and warning.}
\item{settings}{NULL (the settings of the package), a settings object, or a named list of keys that replace values of a copy of the settings of the package.}
\item{mode_key}{The key of a quasinormal mode set, for example berti06_l2_m2_n0.}
}
\value{A numeric vector, or a data frame when std_dev is given. An error is a condition of class ricemath_blackhole_error.}
