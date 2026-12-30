# Written by tools/gen_rwrap.py from capi/include/ricemath_blackhole.h. Do not edit.

#' r_g = G M / c^2, G M = solar_mass_parameter * mass_msun
#' Units: mass in solar masses; result in metres.
#' @rdname functions
#' @export
kerr_gravitational_radius <- function(mass_msun, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_gravitational_radius", list(mass_msun = mass_msun), std_dev, settings)
}

#' 1 + sqrt((1 - a)(1 + a))
#' Units: spin has no unit; result in G M / c^2.
#' @rdname functions
#' @export
kerr_horizon_radius_rg <- function(spin, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_horizon_radius_rg", list(spin = spin), std_dev, settings)
}

#' 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included
#' Units: spin has no unit; result has no unit.
#' @rdname functions
#' @export
kerr_isco_efficiency <- function(spin, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_isco_efficiency", list(spin = spin), std_dev, settings)
}

#' r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100
#' Units: spin has no unit; result in G M / c^2.
#' @rdname functions
#' @export
kerr_isco_radius_rg <- function(spin, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_isco_radius_rg", list(spin = spin), std_dev, settings)
}

#' (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a))
#' Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
#' @rdname functions
#' @export
kerr_orbit_specific_energy <- function(spin, radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_orbit_specific_energy", list(spin = spin, radius_rg = radius_rg), std_dev, settings)
}

#' c^3 / (2 pi G M) / (r^(3/2) + a)
#' Units: mass in solar masses; radius in G M / c^2; result in hertz.
#' @rdname functions
#' @export
kerr_orbital_frequency_hz <- function(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_orbital_frequency_hz", list(mass_msun = mass_msun, spin = spin, radius_rg = radius_rg), std_dev, settings)
}

#' 2 (1 + cos((2/3) arccos(-a)))
#' Units: spin has no unit; result in G M / c^2.
#' @rdname functions
#' @export
kerr_photon_orbit_radius_rg <- function(spin, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_photon_orbit_radius_rg", list(spin = spin), std_dev, settings)
}

#' orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO
#' Units: mass in solar masses; radius in G M / c^2; result in hertz.
#' @rdname functions
#' @export
kerr_radial_epicyclic_frequency_hz <- function(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_radial_epicyclic_frequency_hz", list(mass_msun = mass_msun, spin = spin, radius_rg = radius_rg), std_dev, settings)
}

#' r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search
#' Units: efficiency has no unit; result is the spin.
#' @rdname functions
#' @export
kerr_spin_from_isco_efficiency <- function(efficiency, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_spin_from_isco_efficiency", list(efficiency = efficiency), std_dev, settings)
}

#' orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2)
#' Units: mass in solar masses; radius in G M / c^2; result in hertz.
#' @rdname functions
#' @export
kerr_vertical_epicyclic_frequency_hz <- function(mass_msun, spin, radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("kerr_vertical_epicyclic_frequency_hz", list(mass_msun = mass_msun, spin = spin, radius_rg = radius_rg), std_dev, settings)
}

#' Mdot = 4 pi lambda (G M)^2 rho / c_s^3
#' Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
#' @rdname functions
#' @export
accretion_bondi_accretion_rate_msun_yr <- function(mass_msun, density, sound_speed, adiabatic_index, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_bondi_accretion_rate_msun_yr", list(mass_msun = mass_msun, density = density, sound_speed = sound_speed, adiabatic_index = adiabatic_index), std_dev, settings)
}

#' ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0
#' Units: no unit.
#' @rdname functions
#' @export
accretion_bondi_eigenvalue <- function(adiabatic_index, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_bondi_eigenvalue", list(adiabatic_index = adiabatic_index), std_dev, settings)
}

#' Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)
#' Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
#' @rdname functions
#' @export
accretion_bondi_hoyle_lyttleton_rate_msun_yr <- function(mass_msun, density, sound_speed, relative_speed, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_bondi_hoyle_lyttleton_rate_msun_yr", list(mass_msun = mass_msun, density = density, sound_speed = sound_speed, relative_speed = relative_speed), std_dev, settings)
}

#' R_B = f G M / c_s^2
#' Units: mass in solar masses; sound speed in m/s; result in metres.
#' @rdname functions
#' @export
accretion_bondi_radius <- function(mass_msun, sound_speed, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_bondi_radius", list(mass_msun = mass_msun, sound_speed = sound_speed), std_dev, settings)
}

#' t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3)
#' Units: mass in solar masses; radius in G M / c^2; result in Julian years.
#' @rdname functions
#' @export
accretion_disc_viscous_time_yr <- function(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_disc_viscous_time_yr", list(mass_msun = mass_msun, radius_rg = radius_rg, viscosity_alpha = viscosity_alpha, aspect_ratio = aspect_ratio), std_dev, settings)
}

#' Mdot = L_Edd / (eta c^2), in solar masses for each Julian year
#' Units: mass in solar masses; result in solar masses for each year.
#' @rdname functions
#' @export
accretion_eddington_accretion_rate_msun_yr <- function(mass_msun, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_eddington_accretion_rate_msun_yr", list(mass_msun = mass_msun), std_dev, settings)
}

#' L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s
#' Units: mass in solar masses; result in erg/s.
#' @rdname functions
#' @export
accretion_eddington_luminosity_erg_s <- function(mass_msun, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_eddington_luminosity_erg_s", list(mass_msun = mass_msun), std_dev, settings)
}

#' F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2
#' Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
#' @rdname functions
#' @export
accretion_thin_disc_flux <- function(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_thin_disc_flux", list(mass_msun = mass_msun, accretion_rate_msun_yr = accretion_rate_msun_yr, radius_rg = radius_rg, inner_radius_rg = inner_radius_rg), std_dev, settings)
}

#' T = (F / sigma_SB)^(1/4), no colour correction
#' Units: as thin_disc_flux; result in K.
#' @rdname functions
#' @export
accretion_thin_disc_temperature <- function(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_thin_disc_temperature", list(mass_msun = mass_msun, accretion_rate_msun_yr = accretion_rate_msun_yr, radius_rg = radius_rg, inner_radius_rg = inner_radius_rg), std_dev, settings)
}

#' Q = c_s kappa / (pi G Sigma)
#' Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
#' @rdname functions
#' @export
accretion_toomre_q_gas <- function(sound_speed, epicyclic_frequency, surface_density, std_dev = NULL, settings = NULL) {
  .rmb_call("accretion_toomre_q_gas", list(sound_speed = sound_speed, epicyclic_frequency = epicyclic_frequency, surface_density = surface_density), std_dev, settings)
}

#' v_out = (gamma + 1)/2 times the shell speed
#' Units: sigma in km/s; result in km/s.
#' @rdname functions
#' @export
winds_energy_driven_outflow_speed_km_s <- function(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, std_dev = NULL, settings = NULL) {
  .rmb_call("winds_energy_driven_outflow_speed_km_s", list(velocity_dispersion_km_s = velocity_dispersion_km_s, eddington_ratio = eddington_ratio, gas_fraction_ratio = gas_fraction_ratio, adiabatic_index = adiabatic_index), std_dev, settings)
}

#' v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g
#' Units: sigma in km/s; result in km/s.
#' @rdname functions
#' @export
winds_energy_driven_shell_speed_km_s <- function(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, std_dev = NULL, settings = NULL) {
  .rmb_call("winds_energy_driven_shell_speed_km_s", list(velocity_dispersion_km_s = velocity_dispersion_km_s, eddington_ratio = eddington_ratio, gas_fraction_ratio = gas_fraction_ratio), std_dev, settings)
}

#' M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e)
#' Units: sigma in km/s; result in solar masses.
#' @rdname functions
#' @export
winds_momentum_driven_critical_mass_msun <- function(velocity_dispersion_km_s, gas_fraction, std_dev = NULL, settings = NULL) {
  .rmb_call("winds_momentum_driven_critical_mass_msun", list(velocity_dispersion_km_s = velocity_dispersion_km_s, gas_fraction = gas_fraction), std_dev, settings)
}

#' (1 - eps_r) Mdot
#' Units: solar masses for each year.
#' @rdname functions
#' @export
subgrid_black_hole_growth_rate_msun_yr <- function(accretion_rate_msun_yr, std_dev = NULL, settings = NULL) {
  .rmb_call("subgrid_black_hole_growth_rate_msun_yr", list(accretion_rate_msun_yr = accretion_rate_msun_yr), std_dev, settings)
}

#' min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate)
#' Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
#' @rdname functions
#' @export
subgrid_capped_bondi_rate_msun_yr <- function(mass_msun, density, sound_speed, relative_speed, boost_factor, std_dev = NULL, settings = NULL) {
  .rmb_call("subgrid_capped_bondi_rate_msun_yr", list(mass_msun = mass_msun, density = density, sound_speed = sound_speed, relative_speed = relative_speed, boost_factor = boost_factor), std_dev, settings)
}

#' 1 for n <= n*, else (n / n*)^slope
#' Units: n in hydrogen atoms for each cm^3; no unit for the result.
#' @rdname functions
#' @export
subgrid_density_boost_factor <- function(hydrogen_density_cm3, std_dev = NULL, settings = NULL) {
  .rmb_call("subgrid_density_boost_factor", list(hydrogen_density_cm3 = hydrogen_density_cm3), std_dev, settings)
}

#' min(1, (c_s / V_phi)^3 / C_visc)
#' Units: speeds in one unit; no unit for the result.
#' @rdname functions
#' @export
subgrid_rotation_limited_accretion_factor <- function(sound_speed, rotation_speed, viscosity_parameter, std_dev = NULL, settings = NULL) {
  .rmb_call("subgrid_rotation_limited_accretion_factor", list(sound_speed = sound_speed, rotation_speed = rotation_speed, viscosity_parameter = viscosity_parameter), std_dev, settings)
}

#' eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off
#' Units: Mdot in solar masses for each year; result in erg/s.
#' @rdname functions
#' @export
subgrid_thermal_feedback_power_erg_s <- function(accretion_rate_msun_yr, std_dev = NULL, settings = NULL) {
  .rmb_call("subgrid_thermal_feedback_power_erg_s", list(accretion_rate_msun_yr = accretion_rate_msun_yr), std_dev, settings)
}

#' d_eps = k G M R / r_t^2
#' Units: as tidal_radius; result in J/kg.
#' @rdname functions
#' @export
tde_debris_energy_spread <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_debris_energy_spread", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0
#' Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
#' @rdname functions
#' @export
tde_fallback_rate_msun_yr <- function(time_yr, mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_fallback_rate_msun_yr", list(time_yr = time_yr, mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' t_fb = 2 pi G M / (2 d_eps)^(3/2)
#' Units: as tidal_radius; result in Julian years.
#' @rdname functions
#' @export
tde_fallback_time_yr <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_fallback_time_yr", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m)
#' Units: star mass in solar masses, radius in solar radii; result in solar masses.
#' @rdname functions
#' @export
tde_hills_mass_msun <- function(star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_hills_mass_msun", list(star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T
#' Units: as tidal_radius; result has no unit.
#' @rdname functions
#' @export
tde_peak_fallback_eddington_ratio <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_peak_fallback_eddington_ratio", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' (n - 1) w m / t_fb
#' Units: as tidal_radius; result in solar masses for each year.
#' @rdname functions
#' @export
tde_peak_fallback_rate_msun_yr <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_peak_fallback_rate_msun_yr", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' beta = r_t / r_p
#' Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
#' @rdname functions
#' @export
tde_penetration_factor <- function(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_penetration_factor", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun, pericentre_radius = pericentre_radius), std_dev, settings)
}

#' t_edd = t_fb ratio^(1/n)
#' Units: as tidal_radius; result in years.
#' @rdname functions
#' @export
tde_super_eddington_end_time_yr <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_super_eddington_end_time_yr", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' r_t = R (eta^2 M / m)^(1/3)
#' Units: masses in solar masses, radius in solar radii; result in metres.
#' @rdname functions
#' @export
tde_tidal_radius <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_tidal_radius", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' r_t c^2 / (G M)
#' Units: as tidal_radius; result has no unit.
#' @rdname functions
#' @export
tde_tidal_radius_rg <- function(mass_msun, star_mass_msun, star_radius_rsun, std_dev = NULL, settings = NULL) {
  .rmb_call("tde_tidal_radius_rg", list(mass_msun = mass_msun, star_mass_msun = star_mass_msun, star_radius_rsun = star_radius_rsun), std_dev, settings)
}

#' Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5)
#' Units: masses and result in solar masses.
#' @rdname functions
#' @export
binary_chirp_mass_msun <- function(mass1_msun, mass2_msun, std_dev = NULL, settings = NULL) {
  .rmb_call("binary_chirp_mass_msun", list(mass1_msun = mass1_msun, mass2_msun = mass2_msun), std_dev, settings)
}

#' F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)
#' Units: no unit.
#' @rdname functions
#' @export
binary_eccentricity_enhancement <- function(eccentricity, std_dev = NULL, settings = NULL) {
  .rmb_call("binary_eccentricity_enhancement", list(eccentricity = eccentricity), std_dev, settings)
}

#' T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)
#' Units: masses in solar masses, a in parsec; result in years.
#' @rdname functions
#' @export
binary_merger_time_yr <- function(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, std_dev = NULL, settings = NULL) {
  .rmb_call("binary_merger_time_yr", list(mass1_msun = mass1_msun, mass2_msun = mass2_msun, semi_major_axis_pc = semi_major_axis_pc, eccentricity = eccentricity), std_dev, settings)
}

#' a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma
#' Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
#' @rdname functions
#' @export
binary_stellar_hardening_time_yr <- function(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, std_dev = NULL, settings = NULL) {
  .rmb_call("binary_stellar_hardening_time_yr", list(semi_major_axis_pc = semi_major_axis_pc, stellar_density_msun_pc3 = stellar_density_msun_pc3, velocity_dispersion_km_s = velocity_dispersion_km_s, hardening_rate = hardening_rate), std_dev, settings)
}

#' h_c = A (f / f_ref)^alpha
#' Units: frequencies in hertz; amplitude and result have no unit.
#' @rdname functions
#' @export
gw_background_characteristic_strain <- function(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent, std_dev = NULL, settings = NULL) {
  .rmb_call("gw_background_characteristic_strain", list(frequency_hz = frequency_hz, amplitude = amplitude, reference_frequency_hz = reference_frequency_hz, spectral_exponent = spectral_exponent), std_dev, settings)
}

#' f = 2 / (P (1 + z))
#' Units: period in years (frame of the source), result in hertz.
#' @rdname functions
#' @export
gw_gw_frequency_hz <- function(orbital_period_yr, redshift, std_dev = NULL, settings = NULL) {
  .rmb_call("gw_gw_frequency_hz", list(orbital_period_yr = orbital_period_yr, redshift = redshift), std_dev, settings)
}

#' Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars)
#' Units: angle in radians; result has no unit.
#' @rdname functions
#' @export
gw_hellings_downs <- function(separation_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("gw_hellings_downs", list(separation_rad = separation_rad), std_dev, settings)
}

#' h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)
#' Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
#' @rdname functions
#' @export
gw_strain_amplitude_face_on <- function(chirp_mass_msun, gw_frequency_hz, distance_mpc, std_dev = NULL, settings = NULL) {
  .rmb_call("gw_strain_amplitude_face_on", list(chirp_mass_msun = chirp_mass_msun, gw_frequency_hz = gw_frequency_hz, distance_mpc = distance_mpc), std_dev, settings)
}

#' M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r))
#' Units: dimensionless.
#' @rdname functions
#' @export
remnant_final_mass_fraction <- function(mass_ratio, spin1_parallel, spin2_parallel, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_final_mass_fraction", list(mass_ratio = mass_ratio, spin1_parallel = spin1_parallel, spin2_parallel = spin2_parallel), std_dev, settings)
}

#' chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par
#' Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
#' @rdname functions
#' @export
remnant_final_spin <- function(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_final_spin", list(mass_ratio = mass_ratio, spin1 = spin1, spin2 = spin2, tilt1_rad = tilt1_rad, tilt2_rad = tilt2_rad, delta_phi_rad = delta_phi_rad), std_dev, settings)
}

#' a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign
#' Units: dimensionless; negative is opposite to L.
#' @rdname functions
#' @export
remnant_final_spin_aligned <- function(mass_ratio, spin1_parallel, spin2_parallel, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_final_spin_aligned", list(mass_ratio = mass_ratio, spin1_parallel = spin1_parallel, spin2_parallel = spin2_parallel), std_dev, settings)
}

#' f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass
#' Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
#' @rdname functions
#' @export
remnant_qnm_frequency_hz <- function(mode_key, mass_final_msun, spin_final, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_qnm_frequency_hz", list(mass_final_msun = mass_final_msun, spin_final = spin_final), std_dev, settings, mode_key)
}

#' Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f)
#' Units: dimensionless.
#' @rdname functions
#' @export
remnant_qnm_quality_factor <- function(mode_key, spin_final, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_qnm_quality_factor", list(spin_final = spin_final), std_dev, settings, mode_key)
}

#' v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q)
#' Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
#' @rdname functions
#' @export
remnant_recoil_speed_km_s <- function(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("remnant_recoil_speed_km_s", list(mass_ratio = mass_ratio, spin1 = spin1, spin2 = spin2, tilt1_rad = tilt1_rad, tilt2_rad = tilt2_rad, delta_phi_rad = delta_phi_rad, phase_rad = phase_rad), std_dev, settings)
}

#' E - e sin E = m
#' Units: radians.
#' @rdname functions
#' @export
orbit_eccentric_anomaly_rad <- function(mean_anomaly_rad, eccentricity, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_eccentric_anomaly_rad", list(mean_anomaly_rad = mean_anomaly_rad, eccentricity = eccentricity), std_dev, settings)
}

#' P = 2 pi sqrt(a^3 / (G M))
#' Units: mass in solar masses, a in au; result in Julian years.
#' @rdname functions
#' @export
orbit_orbital_period_yr <- function(mass_msun, semi_major_axis_au, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_orbital_period_yr", list(mass_msun = mass_msun, semi_major_axis_au = semi_major_axis_au), std_dev, settings)
}

#' dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2)))
#' Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
#' @rdname functions
#' @export
orbit_radial_velocity_km_s <- function(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_radial_velocity_km_s", list(mass_msun = mass_msun, semi_major_axis_au = semi_major_axis_au, eccentricity = eccentricity, inclination_rad = inclination_rad, pericentre_rad = pericentre_rad, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a))
#' Units: mass in solar masses, a in au; result has no dimension.
#' @rdname functions
#' @export
orbit_relativistic_redshift <- function(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_relativistic_redshift", list(mass_msun = mass_msun, semi_major_axis_au = semi_major_axis_au, eccentricity = eccentricity, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' delay = z / c, z = r sin i sin(w + f)
#' Units: a in au, angles in radians; result in seconds.
#' @rdname functions
#' @export
orbit_roemer_delay_s <- function(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_roemer_delay_s", list(semi_major_axis_au = semi_major_axis_au, eccentricity = eccentricity, inclination_rad = inclination_rad, pericentre_rad = pericentre_rad, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit
#' Units: mass in solar masses, a in au; result in radians.
#' @rdname functions
#' @export
orbit_schwarzschild_precession_rad <- function(mass_msun, semi_major_axis_au, eccentricity, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_schwarzschild_precession_rad", list(mass_msun = mass_msun, semi_major_axis_au = semi_major_axis_au, eccentricity = eccentricity), std_dev, settings)
}

#' delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w))
#' Units: mass in solar masses, angles in radians; result in seconds.
#' @rdname functions
#' @export
orbit_shapiro_delay_s <- function(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_shapiro_delay_s", list(mass_msun = mass_msun, eccentricity = eccentricity, inclination_rad = inclination_rad, pericentre_rad = pericentre_rad, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f
#' Units: a and result in arcseconds, angles in radians.
#' @rdname functions
#' @export
orbit_sky_offset_east_arcsec <- function(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_sky_offset_east_arcsec", list(semi_major_axis_arcsec = semi_major_axis_arcsec, eccentricity = eccentricity, inclination_rad = inclination_rad, node_rad = node_rad, pericentre_rad = pericentre_rad, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E)
#' Units: a and result in arcseconds, angles in radians.
#' @rdname functions
#' @export
orbit_sky_offset_north_arcsec <- function(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_sky_offset_north_arcsec", list(semi_major_axis_arcsec = semi_major_axis_arcsec, eccentricity = eccentricity, inclination_rad = inclination_rad, node_rad = node_rad, pericentre_rad = pericentre_rad, eccentric_anomaly_rad = eccentric_anomaly_rad), std_dev, settings)
}

#' f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2))
#' Units: radians.
#' @rdname functions
#' @export
orbit_true_anomaly_rad <- function(eccentric_anomaly_rad, eccentricity, std_dev = NULL, settings = NULL) {
  .rmb_call("orbit_true_anomaly_rad", list(eccentric_anomaly_rad = eccentric_anomaly_rad, eccentricity = eccentricity), std_dev, settings)
}
