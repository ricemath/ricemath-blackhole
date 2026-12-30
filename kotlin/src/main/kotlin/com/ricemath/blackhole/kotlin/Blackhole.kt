// DO NOT EDIT. Written by tools/gen_kotlin.py from the Java package.
@file:Suppress("ktlint", "FunctionName", "ConstructorParameterNaming")

package com.ricemath.blackhole.kotlin

import com.ricemath.blackhole.Blackhole as JavaBlackhole

/**
 * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_gravitational_radius(mass_msun: Double, settings: Settings? = null): Double =
    JavaBlackhole.kerr_gravitational_radius(settings, mass_msun)

/**
 * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_gravitational_radius_u(mass_msun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_gravitational_radius_u(settings, mass_msun)

/**
 * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_gravitational_radius_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_gravitational_radius_propagate(settings, values, stdDevs, correlation)

/**
 * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2.
 *
 * @param spin the argument spin
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_horizon_radius_rg(spin: Double): Double =
    JavaBlackhole.kerr_horizon_radius_rg(spin)

/**
 * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With standard deviations.
 *
 * @param spin the argument spin
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_horizon_radius_rg_u(spin: Measured): Uncertain =
    JavaBlackhole.kerr_horizon_radius_rg_u(spin)

/**
 * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_horizon_radius_rg_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_horizon_radius_rg_propagate(values, stdDevs, correlation)

/**
 * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit.
 *
 * @param spin the argument spin
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_efficiency(spin: Double): Double =
    JavaBlackhole.kerr_isco_efficiency(spin)

/**
 * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With standard deviations.
 *
 * @param spin the argument spin
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_efficiency_u(spin: Measured): Uncertain =
    JavaBlackhole.kerr_isco_efficiency_u(spin)

/**
 * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_efficiency_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_isco_efficiency_propagate(values, stdDevs, correlation)

/**
 * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2.
 *
 * @param spin the argument spin
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_radius_rg(spin: Double): Double =
    JavaBlackhole.kerr_isco_radius_rg(spin)

/**
 * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2. With standard deviations.
 *
 * @param spin the argument spin
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_radius_rg_u(spin: Measured): Uncertain =
    JavaBlackhole.kerr_isco_radius_rg_u(spin)

/**
 * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_isco_radius_rg_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_isco_radius_rg_propagate(values, stdDevs, correlation)

/**
 * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
 *
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbit_specific_energy(spin: Double, radius_rg: Double): Double =
    JavaBlackhole.kerr_orbit_specific_energy(spin, radius_rg)

/**
 * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With standard deviations.
 *
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbit_specific_energy_u(spin: Measured, radius_rg: Measured): Uncertain =
    JavaBlackhole.kerr_orbit_specific_energy_u(spin, radius_rg)

/**
 * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbit_specific_energy_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_orbit_specific_energy_propagate(values, stdDevs, correlation)

/**
 * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbital_frequency_hz(mass_msun: Double, spin: Double, radius_rg: Double, settings: Settings? = null): Double =
    JavaBlackhole.kerr_orbital_frequency_hz(settings, mass_msun, spin, radius_rg)

/**
 * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbital_frequency_hz_u(mass_msun: Measured, spin: Measured, radius_rg: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_orbital_frequency_hz_u(settings, mass_msun, spin, radius_rg)

/**
 * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_orbital_frequency_hz_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_orbital_frequency_hz_propagate(settings, values, stdDevs, correlation)

/**
 * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2.
 *
 * @param spin the argument spin
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_photon_orbit_radius_rg(spin: Double): Double =
    JavaBlackhole.kerr_photon_orbit_radius_rg(spin)

/**
 * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With standard deviations.
 *
 * @param spin the argument spin
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_photon_orbit_radius_rg_u(spin: Measured): Uncertain =
    JavaBlackhole.kerr_photon_orbit_radius_rg_u(spin)

/**
 * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_photon_orbit_radius_rg_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_photon_orbit_radius_rg_propagate(values, stdDevs, correlation)

/**
 * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_radial_epicyclic_frequency_hz(mass_msun: Double, spin: Double, radius_rg: Double, settings: Settings? = null): Double =
    JavaBlackhole.kerr_radial_epicyclic_frequency_hz(settings, mass_msun, spin, radius_rg)

/**
 * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_radial_epicyclic_frequency_hz_u(mass_msun: Measured, spin: Measured, radius_rg: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_radial_epicyclic_frequency_hz_u(settings, mass_msun, spin, radius_rg)

/**
 * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_radial_epicyclic_frequency_hz_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_radial_epicyclic_frequency_hz_propagate(settings, values, stdDevs, correlation)

/**
 * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin.
 *
 * @param efficiency the argument efficiency
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_spin_from_isco_efficiency(efficiency: Double): Double =
    JavaBlackhole.kerr_spin_from_isco_efficiency(efficiency)

/**
 * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With standard deviations.
 *
 * @param efficiency the argument efficiency
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_spin_from_isco_efficiency_u(efficiency: Measured): Uncertain =
    JavaBlackhole.kerr_spin_from_isco_efficiency_u(efficiency)

/**
 * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_spin_from_isco_efficiency_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.kerr_spin_from_isco_efficiency_propagate(values, stdDevs, correlation)

/**
 * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_vertical_epicyclic_frequency_hz(mass_msun: Double, spin: Double, radius_rg: Double, settings: Settings? = null): Double =
    JavaBlackhole.kerr_vertical_epicyclic_frequency_hz(settings, mass_msun, spin, radius_rg)

/**
 * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param spin the argument spin
 * @param radius_rg the argument radius_rg
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_vertical_epicyclic_frequency_hz_u(mass_msun: Measured, spin: Measured, radius_rg: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_vertical_epicyclic_frequency_hz_u(settings, mass_msun, spin, radius_rg)

/**
 * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun kerr_vertical_epicyclic_frequency_hz_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.kerr_vertical_epicyclic_frequency_hz_propagate(settings, values, stdDevs, correlation)

/**
 * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param adiabatic_index the argument adiabatic_index
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_accretion_rate_msun_yr(mass_msun: Double, density: Double, sound_speed: Double, adiabatic_index: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_bondi_accretion_rate_msun_yr(settings, mass_msun, density, sound_speed, adiabatic_index)

/**
 * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param adiabatic_index the argument adiabatic_index
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_accretion_rate_msun_yr_u(mass_msun: Measured, density: Measured, sound_speed: Measured, adiabatic_index: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_accretion_rate_msun_yr_u(settings, mass_msun, density, sound_speed, adiabatic_index)

/**
 * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_accretion_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_accretion_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit.
 *
 * @param adiabatic_index the argument adiabatic_index
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_eigenvalue(adiabatic_index: Double): Double =
    JavaBlackhole.accretion_bondi_eigenvalue(adiabatic_index)

/**
 * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With standard deviations.
 *
 * @param adiabatic_index the argument adiabatic_index
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_eigenvalue_u(adiabatic_index: Measured): Uncertain =
    JavaBlackhole.accretion_bondi_eigenvalue_u(adiabatic_index)

/**
 * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_eigenvalue_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.accretion_bondi_eigenvalue_propagate(values, stdDevs, correlation)

/**
 * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param relative_speed the argument relative_speed
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun: Double, density: Double, sound_speed: Double, relative_speed: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr(settings, mass_msun, density, sound_speed, relative_speed)

/**
 * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param relative_speed the argument relative_speed
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(mass_msun: Measured, density: Measured, sound_speed: Measured, relative_speed: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(settings, mass_msun, density, sound_speed, relative_speed)

/**
 * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
 *
 * @param mass_msun the argument mass_msun
 * @param sound_speed the argument sound_speed
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_radius(mass_msun: Double, sound_speed: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_bondi_radius(settings, mass_msun, sound_speed)

/**
 * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param sound_speed the argument sound_speed
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_radius_u(mass_msun: Measured, sound_speed: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_radius_u(settings, mass_msun, sound_speed)

/**
 * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_bondi_radius_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_bondi_radius_propagate(settings, values, stdDevs, correlation)

/**
 * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
 *
 * @param mass_msun the argument mass_msun
 * @param radius_rg the argument radius_rg
 * @param viscosity_alpha the argument viscosity_alpha
 * @param aspect_ratio the argument aspect_ratio
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_disc_viscous_time_yr(mass_msun: Double, radius_rg: Double, viscosity_alpha: Double, aspect_ratio: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_disc_viscous_time_yr(settings, mass_msun, radius_rg, viscosity_alpha, aspect_ratio)

/**
 * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param radius_rg the argument radius_rg
 * @param viscosity_alpha the argument viscosity_alpha
 * @param aspect_ratio the argument aspect_ratio
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_disc_viscous_time_yr_u(mass_msun: Measured, radius_rg: Measured, viscosity_alpha: Measured, aspect_ratio: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_disc_viscous_time_yr_u(settings, mass_msun, radius_rg, viscosity_alpha, aspect_ratio)

/**
 * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_disc_viscous_time_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_disc_viscous_time_yr_propagate(settings, values, stdDevs, correlation)

/**
 * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_accretion_rate_msun_yr(mass_msun: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_eddington_accretion_rate_msun_yr(settings, mass_msun)

/**
 * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_accretion_rate_msun_yr_u(mass_msun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_eddington_accretion_rate_msun_yr_u(settings, mass_msun)

/**
 * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_accretion_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_eddington_accretion_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_luminosity_erg_s(mass_msun: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_eddington_luminosity_erg_s(settings, mass_msun)

/**
 * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_luminosity_erg_s_u(mass_msun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_eddington_luminosity_erg_s_u(settings, mass_msun)

/**
 * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_eddington_luminosity_erg_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_eddington_luminosity_erg_s_propagate(settings, values, stdDevs, correlation)

/**
 * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
 *
 * @param mass_msun the argument mass_msun
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param radius_rg the argument radius_rg
 * @param inner_radius_rg the argument inner_radius_rg
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_flux(mass_msun: Double, accretion_rate_msun_yr: Double, radius_rg: Double, inner_radius_rg: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_thin_disc_flux(settings, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)

/**
 * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param radius_rg the argument radius_rg
 * @param inner_radius_rg the argument inner_radius_rg
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_flux_u(mass_msun: Measured, accretion_rate_msun_yr: Measured, radius_rg: Measured, inner_radius_rg: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_thin_disc_flux_u(settings, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)

/**
 * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_flux_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_thin_disc_flux_propagate(settings, values, stdDevs, correlation)

/**
 * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
 *
 * @param mass_msun the argument mass_msun
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param radius_rg the argument radius_rg
 * @param inner_radius_rg the argument inner_radius_rg
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_temperature(mass_msun: Double, accretion_rate_msun_yr: Double, radius_rg: Double, inner_radius_rg: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_thin_disc_temperature(settings, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)

/**
 * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param radius_rg the argument radius_rg
 * @param inner_radius_rg the argument inner_radius_rg
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_temperature_u(mass_msun: Measured, accretion_rate_msun_yr: Measured, radius_rg: Measured, inner_radius_rg: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_thin_disc_temperature_u(settings, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)

/**
 * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_thin_disc_temperature_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_thin_disc_temperature_propagate(settings, values, stdDevs, correlation)

/**
 * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
 *
 * @param sound_speed the argument sound_speed
 * @param epicyclic_frequency the argument epicyclic_frequency
 * @param surface_density the argument surface_density
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_toomre_q_gas(sound_speed: Double, epicyclic_frequency: Double, surface_density: Double, settings: Settings? = null): Double =
    JavaBlackhole.accretion_toomre_q_gas(settings, sound_speed, epicyclic_frequency, surface_density)

/**
 * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With standard deviations.
 *
 * @param sound_speed the argument sound_speed
 * @param epicyclic_frequency the argument epicyclic_frequency
 * @param surface_density the argument surface_density
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_toomre_q_gas_u(sound_speed: Measured, epicyclic_frequency: Measured, surface_density: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_toomre_q_gas_u(settings, sound_speed, epicyclic_frequency, surface_density)

/**
 * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun accretion_toomre_q_gas_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.accretion_toomre_q_gas_propagate(settings, values, stdDevs, correlation)

/**
 * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param eddington_ratio the argument eddington_ratio
 * @param gas_fraction_ratio the argument gas_fraction_ratio
 * @param adiabatic_index the argument adiabatic_index
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s: Double, eddington_ratio: Double, gas_fraction_ratio: Double, adiabatic_index: Double, settings: Settings? = null): Double =
    JavaBlackhole.winds_energy_driven_outflow_speed_km_s(settings, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)

/**
 * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With standard deviations.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param eddington_ratio the argument eddington_ratio
 * @param gas_fraction_ratio the argument gas_fraction_ratio
 * @param adiabatic_index the argument adiabatic_index
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_outflow_speed_km_s_u(velocity_dispersion_km_s: Measured, eddington_ratio: Measured, gas_fraction_ratio: Measured, adiabatic_index: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_energy_driven_outflow_speed_km_s_u(settings, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)

/**
 * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_outflow_speed_km_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_energy_driven_outflow_speed_km_s_propagate(settings, values, stdDevs, correlation)

/**
 * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param eddington_ratio the argument eddington_ratio
 * @param gas_fraction_ratio the argument gas_fraction_ratio
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s: Double, eddington_ratio: Double, gas_fraction_ratio: Double, settings: Settings? = null): Double =
    JavaBlackhole.winds_energy_driven_shell_speed_km_s(settings, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)

/**
 * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With standard deviations.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param eddington_ratio the argument eddington_ratio
 * @param gas_fraction_ratio the argument gas_fraction_ratio
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_shell_speed_km_s_u(velocity_dispersion_km_s: Measured, eddington_ratio: Measured, gas_fraction_ratio: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_energy_driven_shell_speed_km_s_u(settings, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)

/**
 * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_energy_driven_shell_speed_km_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_energy_driven_shell_speed_km_s_propagate(settings, values, stdDevs, correlation)

/**
 * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param gas_fraction the argument gas_fraction
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s: Double, gas_fraction: Double, settings: Settings? = null): Double =
    JavaBlackhole.winds_momentum_driven_critical_mass_msun(settings, velocity_dispersion_km_s, gas_fraction)

/**
 * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With standard deviations.
 *
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param gas_fraction the argument gas_fraction
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_momentum_driven_critical_mass_msun_u(velocity_dispersion_km_s: Measured, gas_fraction: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_momentum_driven_critical_mass_msun_u(settings, velocity_dispersion_km_s, gas_fraction)

/**
 * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun winds_momentum_driven_critical_mass_msun_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.winds_momentum_driven_critical_mass_msun_propagate(settings, values, stdDevs, correlation)

/**
 * (1 - eps_r) Mdot. Units: solar masses for each year.
 *
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr: Double, settings: Settings? = null): Double =
    JavaBlackhole.subgrid_black_hole_growth_rate_msun_yr(settings, accretion_rate_msun_yr)

/**
 * (1 - eps_r) Mdot. Units: solar masses for each year. With standard deviations.
 *
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_black_hole_growth_rate_msun_yr_u(accretion_rate_msun_yr: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_black_hole_growth_rate_msun_yr_u(settings, accretion_rate_msun_yr)

/**
 * (1 - eps_r) Mdot. Units: solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_black_hole_growth_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_black_hole_growth_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param relative_speed the argument relative_speed
 * @param boost_factor the argument boost_factor
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_capped_bondi_rate_msun_yr(mass_msun: Double, density: Double, sound_speed: Double, relative_speed: Double, boost_factor: Double, settings: Settings? = null): Double =
    JavaBlackhole.subgrid_capped_bondi_rate_msun_yr(settings, mass_msun, density, sound_speed, relative_speed, boost_factor)

/**
 * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param density the argument density
 * @param sound_speed the argument sound_speed
 * @param relative_speed the argument relative_speed
 * @param boost_factor the argument boost_factor
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_capped_bondi_rate_msun_yr_u(mass_msun: Measured, density: Measured, sound_speed: Measured, relative_speed: Measured, boost_factor: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_capped_bondi_rate_msun_yr_u(settings, mass_msun, density, sound_speed, relative_speed, boost_factor)

/**
 * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_capped_bondi_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_capped_bondi_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
 *
 * @param hydrogen_density_cm3 the argument hydrogen_density_cm3
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_density_boost_factor(hydrogen_density_cm3: Double, settings: Settings? = null): Double =
    JavaBlackhole.subgrid_density_boost_factor(settings, hydrogen_density_cm3)

/**
 * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With standard deviations.
 *
 * @param hydrogen_density_cm3 the argument hydrogen_density_cm3
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_density_boost_factor_u(hydrogen_density_cm3: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_density_boost_factor_u(settings, hydrogen_density_cm3)

/**
 * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_density_boost_factor_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_density_boost_factor_propagate(settings, values, stdDevs, correlation)

/**
 * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result.
 *
 * @param sound_speed the argument sound_speed
 * @param rotation_speed the argument rotation_speed
 * @param viscosity_parameter the argument viscosity_parameter
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_rotation_limited_accretion_factor(sound_speed: Double, rotation_speed: Double, viscosity_parameter: Double): Double =
    JavaBlackhole.subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter)

/**
 * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With standard deviations.
 *
 * @param sound_speed the argument sound_speed
 * @param rotation_speed the argument rotation_speed
 * @param viscosity_parameter the argument viscosity_parameter
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_rotation_limited_accretion_factor_u(sound_speed: Measured, rotation_speed: Measured, viscosity_parameter: Measured): Uncertain =
    JavaBlackhole.subgrid_rotation_limited_accretion_factor_u(sound_speed, rotation_speed, viscosity_parameter)

/**
 * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_rotation_limited_accretion_factor_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.subgrid_rotation_limited_accretion_factor_propagate(values, stdDevs, correlation)

/**
 * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
 *
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr: Double, settings: Settings? = null): Double =
    JavaBlackhole.subgrid_thermal_feedback_power_erg_s(settings, accretion_rate_msun_yr)

/**
 * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With standard deviations.
 *
 * @param accretion_rate_msun_yr the argument accretion_rate_msun_yr
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_thermal_feedback_power_erg_s_u(accretion_rate_msun_yr: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_thermal_feedback_power_erg_s_u(settings, accretion_rate_msun_yr)

/**
 * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun subgrid_thermal_feedback_power_erg_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.subgrid_thermal_feedback_power_erg_s_propagate(settings, values, stdDevs, correlation)

/**
 * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_debris_energy_spread(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_debris_energy_spread(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_debris_energy_spread_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_debris_energy_spread_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_debris_energy_spread_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_debris_energy_spread_propagate(settings, values, stdDevs, correlation)

/**
 * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
 *
 * @param time_yr the argument time_yr
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_rate_msun_yr(time_yr: Double, mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_fallback_rate_msun_yr(settings, time_yr, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With standard deviations.
 *
 * @param time_yr the argument time_yr
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_rate_msun_yr_u(time_yr: Measured, mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_fallback_rate_msun_yr_u(settings, time_yr, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_fallback_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_time_yr(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_fallback_time_yr(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_time_yr_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_fallback_time_yr_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_fallback_time_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_fallback_time_yr_propagate(settings, values, stdDevs, correlation)

/**
 * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
 *
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_hills_mass_msun(star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_hills_mass_msun(settings, star_mass_msun, star_radius_rsun)

/**
 * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With standard deviations.
 *
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_hills_mass_msun_u(star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_hills_mass_msun_u(settings, star_mass_msun, star_radius_rsun)

/**
 * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_hills_mass_msun_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_hills_mass_msun_propagate(settings, values, stdDevs, correlation)

/**
 * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_eddington_ratio(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_peak_fallback_eddington_ratio(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_eddington_ratio_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_peak_fallback_eddington_ratio_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_eddington_ratio_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_peak_fallback_eddington_ratio_propagate(settings, values, stdDevs, correlation)

/**
 * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_rate_msun_yr(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_peak_fallback_rate_msun_yr(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_rate_msun_yr_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_peak_fallback_rate_msun_yr_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_peak_fallback_rate_msun_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_peak_fallback_rate_msun_yr_propagate(settings, values, stdDevs, correlation)

/**
 * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param pericentre_radius the argument pericentre_radius
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_penetration_factor(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, pericentre_radius: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_penetration_factor(settings, mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)

/**
 * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param pericentre_radius the argument pericentre_radius
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_penetration_factor_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, pericentre_radius: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_penetration_factor_u(settings, mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)

/**
 * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_penetration_factor_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_penetration_factor_propagate(settings, values, stdDevs, correlation)

/**
 * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_super_eddington_end_time_yr(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_super_eddington_end_time_yr(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_super_eddington_end_time_yr_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_super_eddington_end_time_yr_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_super_eddington_end_time_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_super_eddington_end_time_yr_propagate(settings, values, stdDevs, correlation)

/**
 * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_tidal_radius(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_tidal_radius_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_tidal_radius_propagate(settings, values, stdDevs, correlation)

/**
 * r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius_rg(mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, settings: Settings? = null): Double =
    JavaBlackhole.tde_tidal_radius_rg(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param star_mass_msun the argument star_mass_msun
 * @param star_radius_rsun the argument star_radius_rsun
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius_rg_u(mass_msun: Measured, star_mass_msun: Measured, star_radius_rsun: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_tidal_radius_rg_u(settings, mass_msun, star_mass_msun, star_radius_rsun)

/**
 * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun tde_tidal_radius_rg_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.tde_tidal_radius_rg_propagate(settings, values, stdDevs, correlation)

/**
 * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses.
 *
 * @param mass1_msun the argument mass1_msun
 * @param mass2_msun the argument mass2_msun
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun binary_chirp_mass_msun(mass1_msun: Double, mass2_msun: Double): Double =
    JavaBlackhole.binary_chirp_mass_msun(mass1_msun, mass2_msun)

/**
 * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With standard deviations.
 *
 * @param mass1_msun the argument mass1_msun
 * @param mass2_msun the argument mass2_msun
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_chirp_mass_msun_u(mass1_msun: Measured, mass2_msun: Measured): Uncertain =
    JavaBlackhole.binary_chirp_mass_msun_u(mass1_msun, mass2_msun)

/**
 * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_chirp_mass_msun_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.binary_chirp_mass_msun_propagate(values, stdDevs, correlation)

/**
 * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit.
 *
 * @param eccentricity the argument eccentricity
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun binary_eccentricity_enhancement(eccentricity: Double): Double =
    JavaBlackhole.binary_eccentricity_enhancement(eccentricity)

/**
 * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With standard deviations.
 *
 * @param eccentricity the argument eccentricity
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_eccentricity_enhancement_u(eccentricity: Measured): Uncertain =
    JavaBlackhole.binary_eccentricity_enhancement_u(eccentricity)

/**
 * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_eccentricity_enhancement_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.binary_eccentricity_enhancement_propagate(values, stdDevs, correlation)

/**
 * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
 *
 * @param mass1_msun the argument mass1_msun
 * @param mass2_msun the argument mass2_msun
 * @param semi_major_axis_pc the argument semi_major_axis_pc
 * @param eccentricity the argument eccentricity
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun binary_merger_time_yr(mass1_msun: Double, mass2_msun: Double, semi_major_axis_pc: Double, eccentricity: Double, settings: Settings? = null): Double =
    JavaBlackhole.binary_merger_time_yr(settings, mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)

/**
 * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With standard deviations.
 *
 * @param mass1_msun the argument mass1_msun
 * @param mass2_msun the argument mass2_msun
 * @param semi_major_axis_pc the argument semi_major_axis_pc
 * @param eccentricity the argument eccentricity
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_merger_time_yr_u(mass1_msun: Measured, mass2_msun: Measured, semi_major_axis_pc: Measured, eccentricity: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.binary_merger_time_yr_u(settings, mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)

/**
 * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_merger_time_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.binary_merger_time_yr_propagate(settings, values, stdDevs, correlation)

/**
 * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
 *
 * @param semi_major_axis_pc the argument semi_major_axis_pc
 * @param stellar_density_msun_pc3 the argument stellar_density_msun_pc3
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param hardening_rate the argument hardening_rate
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun binary_stellar_hardening_time_yr(semi_major_axis_pc: Double, stellar_density_msun_pc3: Double, velocity_dispersion_km_s: Double, hardening_rate: Double, settings: Settings? = null): Double =
    JavaBlackhole.binary_stellar_hardening_time_yr(settings, semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)

/**
 * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With standard deviations.
 *
 * @param semi_major_axis_pc the argument semi_major_axis_pc
 * @param stellar_density_msun_pc3 the argument stellar_density_msun_pc3
 * @param velocity_dispersion_km_s the argument velocity_dispersion_km_s
 * @param hardening_rate the argument hardening_rate
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_stellar_hardening_time_yr_u(semi_major_axis_pc: Measured, stellar_density_msun_pc3: Measured, velocity_dispersion_km_s: Measured, hardening_rate: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.binary_stellar_hardening_time_yr_u(settings, semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)

/**
 * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun binary_stellar_hardening_time_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.binary_stellar_hardening_time_yr_propagate(settings, values, stdDevs, correlation)

/**
 * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit.
 *
 * @param frequency_hz the argument frequency_hz
 * @param amplitude the argument amplitude
 * @param reference_frequency_hz the argument reference_frequency_hz
 * @param spectral_exponent the argument spectral_exponent
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun gw_background_characteristic_strain(frequency_hz: Double, amplitude: Double, reference_frequency_hz: Double, spectral_exponent: Double): Double =
    JavaBlackhole.gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)

/**
 * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With standard deviations.
 *
 * @param frequency_hz the argument frequency_hz
 * @param amplitude the argument amplitude
 * @param reference_frequency_hz the argument reference_frequency_hz
 * @param spectral_exponent the argument spectral_exponent
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_background_characteristic_strain_u(frequency_hz: Measured, amplitude: Measured, reference_frequency_hz: Measured, spectral_exponent: Measured): Uncertain =
    JavaBlackhole.gw_background_characteristic_strain_u(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)

/**
 * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_background_characteristic_strain_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.gw_background_characteristic_strain_propagate(values, stdDevs, correlation)

/**
 * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
 *
 * @param orbital_period_yr the argument orbital_period_yr
 * @param redshift the argument redshift
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun gw_gw_frequency_hz(orbital_period_yr: Double, redshift: Double, settings: Settings? = null): Double =
    JavaBlackhole.gw_gw_frequency_hz(settings, orbital_period_yr, redshift)

/**
 * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With standard deviations.
 *
 * @param orbital_period_yr the argument orbital_period_yr
 * @param redshift the argument redshift
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_gw_frequency_hz_u(orbital_period_yr: Measured, redshift: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.gw_gw_frequency_hz_u(settings, orbital_period_yr, redshift)

/**
 * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_gw_frequency_hz_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.gw_gw_frequency_hz_propagate(settings, values, stdDevs, correlation)

/**
 * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit.
 *
 * @param separation_rad the argument separation_rad
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun gw_hellings_downs(separation_rad: Double): Double =
    JavaBlackhole.gw_hellings_downs(separation_rad)

/**
 * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With standard deviations.
 *
 * @param separation_rad the argument separation_rad
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_hellings_downs_u(separation_rad: Measured): Uncertain =
    JavaBlackhole.gw_hellings_downs_u(separation_rad)

/**
 * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_hellings_downs_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.gw_hellings_downs_propagate(values, stdDevs, correlation)

/**
 * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
 *
 * @param chirp_mass_msun the argument chirp_mass_msun
 * @param gw_frequency_hz the argument gw_frequency_hz
 * @param distance_mpc the argument distance_mpc
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun gw_strain_amplitude_face_on(chirp_mass_msun: Double, gw_frequency_hz: Double, distance_mpc: Double, settings: Settings? = null): Double =
    JavaBlackhole.gw_strain_amplitude_face_on(settings, chirp_mass_msun, gw_frequency_hz, distance_mpc)

/**
 * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With standard deviations.
 *
 * @param chirp_mass_msun the argument chirp_mass_msun
 * @param gw_frequency_hz the argument gw_frequency_hz
 * @param distance_mpc the argument distance_mpc
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_strain_amplitude_face_on_u(chirp_mass_msun: Measured, gw_frequency_hz: Measured, distance_mpc: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.gw_strain_amplitude_face_on_u(settings, chirp_mass_msun, gw_frequency_hz, distance_mpc)

/**
 * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun gw_strain_amplitude_face_on_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.gw_strain_amplitude_face_on_propagate(settings, values, stdDevs, correlation)

/**
 * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1_parallel the argument spin1_parallel
 * @param spin2_parallel the argument spin2_parallel
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_mass_fraction(mass_ratio: Double, spin1_parallel: Double, spin2_parallel: Double, settings: Settings? = null): Double =
    JavaBlackhole.remnant_final_mass_fraction(settings, mass_ratio, spin1_parallel, spin2_parallel)

/**
 * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With standard deviations.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1_parallel the argument spin1_parallel
 * @param spin2_parallel the argument spin2_parallel
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_mass_fraction_u(mass_ratio: Measured, spin1_parallel: Measured, spin2_parallel: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_mass_fraction_u(settings, mass_ratio, spin1_parallel, spin2_parallel)

/**
 * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_mass_fraction_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_mass_fraction_propagate(settings, values, stdDevs, correlation)

/**
 * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1 the argument spin1
 * @param spin2 the argument spin2
 * @param tilt1_rad the argument tilt1_rad
 * @param tilt2_rad the argument tilt2_rad
 * @param delta_phi_rad the argument delta_phi_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin(mass_ratio: Double, spin1: Double, spin2: Double, tilt1_rad: Double, tilt2_rad: Double, delta_phi_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.remnant_final_spin(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad)

/**
 * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With standard deviations.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1 the argument spin1
 * @param spin2 the argument spin2
 * @param tilt1_rad the argument tilt1_rad
 * @param tilt2_rad the argument tilt2_rad
 * @param delta_phi_rad the argument delta_phi_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin_u(mass_ratio: Measured, spin1: Measured, spin2: Measured, tilt1_rad: Measured, tilt2_rad: Measured, delta_phi_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_spin_u(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad)

/**
 * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_spin_propagate(settings, values, stdDevs, correlation)

/**
 * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1_parallel the argument spin1_parallel
 * @param spin2_parallel the argument spin2_parallel
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin_aligned(mass_ratio: Double, spin1_parallel: Double, spin2_parallel: Double, settings: Settings? = null): Double =
    JavaBlackhole.remnant_final_spin_aligned(settings, mass_ratio, spin1_parallel, spin2_parallel)

/**
 * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With standard deviations.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1_parallel the argument spin1_parallel
 * @param spin2_parallel the argument spin2_parallel
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin_aligned_u(mass_ratio: Measured, spin1_parallel: Measured, spin2_parallel: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_spin_aligned_u(settings, mass_ratio, spin1_parallel, spin2_parallel)

/**
 * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_final_spin_aligned_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_final_spin_aligned_propagate(settings, values, stdDevs, correlation)

/**
 * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
 *
 * @param modeKey the argument modeKey
 * @param mass_final_msun the argument mass_final_msun
 * @param spin_final the argument spin_final
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_frequency_hz(modeKey: String, mass_final_msun: Double, spin_final: Double, settings: Settings? = null): Double =
    JavaBlackhole.remnant_qnm_frequency_hz(settings, modeKey, mass_final_msun, spin_final)

/**
 * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With standard deviations.
 *
 * @param modeKey the argument modeKey
 * @param mass_final_msun the argument mass_final_msun
 * @param spin_final the argument spin_final
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_frequency_hz_u(modeKey: String, mass_final_msun: Measured, spin_final: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_qnm_frequency_hz_u(settings, modeKey, mass_final_msun, spin_final)

/**
 * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a correlation matrix.
 *
 * @param modeKey the argument modeKey
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_frequency_hz_propagate(modeKey: String, values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_qnm_frequency_hz_propagate(settings, modeKey, values, stdDevs, correlation)

/**
 * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless.
 *
 * @param modeKey the argument modeKey
 * @param spin_final the argument spin_final
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_quality_factor(modeKey: String, spin_final: Double): Double =
    JavaBlackhole.remnant_qnm_quality_factor(modeKey, spin_final)

/**
 * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With standard deviations.
 *
 * @param modeKey the argument modeKey
 * @param spin_final the argument spin_final
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_quality_factor_u(modeKey: String, spin_final: Measured): Uncertain =
    JavaBlackhole.remnant_qnm_quality_factor_u(modeKey, spin_final)

/**
 * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With a correlation matrix.
 *
 * @param modeKey the argument modeKey
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_qnm_quality_factor_propagate(modeKey: String, values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.remnant_qnm_quality_factor_propagate(modeKey, values, stdDevs, correlation)

/**
 * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1 the argument spin1
 * @param spin2 the argument spin2
 * @param tilt1_rad the argument tilt1_rad
 * @param tilt2_rad the argument tilt2_rad
 * @param delta_phi_rad the argument delta_phi_rad
 * @param phase_rad the argument phase_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_recoil_speed_km_s(mass_ratio: Double, spin1: Double, spin2: Double, tilt1_rad: Double, tilt2_rad: Double, delta_phi_rad: Double, phase_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.remnant_recoil_speed_km_s(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad)

/**
 * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With standard deviations.
 *
 * @param mass_ratio the argument mass_ratio
 * @param spin1 the argument spin1
 * @param spin2 the argument spin2
 * @param tilt1_rad the argument tilt1_rad
 * @param tilt2_rad the argument tilt2_rad
 * @param delta_phi_rad the argument delta_phi_rad
 * @param phase_rad the argument phase_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_recoil_speed_km_s_u(mass_ratio: Measured, spin1: Measured, spin2: Measured, tilt1_rad: Measured, tilt2_rad: Measured, delta_phi_rad: Measured, phase_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_recoil_speed_km_s_u(settings, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad)

/**
 * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun remnant_recoil_speed_km_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.remnant_recoil_speed_km_s_propagate(settings, values, stdDevs, correlation)

/**
 * E - e sin E = m. Units: radians.
 *
 * @param mean_anomaly_rad the argument mean_anomaly_rad
 * @param eccentricity the argument eccentricity
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_eccentric_anomaly_rad(mean_anomaly_rad: Double, eccentricity: Double): Double =
    JavaBlackhole.orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity)

/**
 * E - e sin E = m. Units: radians. With standard deviations.
 *
 * @param mean_anomaly_rad the argument mean_anomaly_rad
 * @param eccentricity the argument eccentricity
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_eccentric_anomaly_rad_u(mean_anomaly_rad: Measured, eccentricity: Measured): Uncertain =
    JavaBlackhole.orbit_eccentric_anomaly_rad_u(mean_anomaly_rad, eccentricity)

/**
 * E - e sin E = m. Units: radians. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_eccentric_anomaly_rad_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.orbit_eccentric_anomaly_rad_propagate(values, stdDevs, correlation)

/**
 * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_orbital_period_yr(mass_msun: Double, semi_major_axis_au: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_orbital_period_yr(settings, mass_msun, semi_major_axis_au)

/**
 * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_orbital_period_yr_u(mass_msun: Measured, semi_major_axis_au: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_orbital_period_yr_u(settings, mass_msun, semi_major_axis_au)

/**
 * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_orbital_period_yr_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_orbital_period_yr_propagate(settings, values, stdDevs, correlation)

/**
 * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_radial_velocity_km_s(mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_radial_velocity_km_s(settings, mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_radial_velocity_km_s_u(mass_msun: Measured, semi_major_axis_au: Measured, eccentricity: Measured, inclination_rad: Measured, pericentre_rad: Measured, eccentric_anomaly_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_radial_velocity_km_s_u(settings, mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_radial_velocity_km_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_radial_velocity_km_s_propagate(settings, values, stdDevs, correlation)

/**
 * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_relativistic_redshift(mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double, eccentric_anomaly_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_relativistic_redshift(settings, mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)

/**
 * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_relativistic_redshift_u(mass_msun: Measured, semi_major_axis_au: Measured, eccentricity: Measured, eccentric_anomaly_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_relativistic_redshift_u(settings, mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)

/**
 * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_relativistic_redshift_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_relativistic_redshift_propagate(settings, values, stdDevs, correlation)

/**
 * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
 *
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_roemer_delay_s(semi_major_axis_au: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_roemer_delay_s(settings, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With standard deviations.
 *
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_roemer_delay_s_u(semi_major_axis_au: Measured, eccentricity: Measured, inclination_rad: Measured, pericentre_rad: Measured, eccentric_anomaly_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_roemer_delay_s_u(settings, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_roemer_delay_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_roemer_delay_s_propagate(settings, values, stdDevs, correlation)

/**
 * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_schwarzschild_precession_rad(mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_schwarzschild_precession_rad(settings, mass_msun, semi_major_axis_au, eccentricity)

/**
 * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param semi_major_axis_au the argument semi_major_axis_au
 * @param eccentricity the argument eccentricity
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_schwarzschild_precession_rad_u(mass_msun: Measured, semi_major_axis_au: Measured, eccentricity: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_schwarzschild_precession_rad_u(settings, mass_msun, semi_major_axis_au, eccentricity)

/**
 * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_schwarzschild_precession_rad_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_schwarzschild_precession_rad_propagate(settings, values, stdDevs, correlation)

/**
 * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
 *
 * @param mass_msun the argument mass_msun
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_shapiro_delay_s(mass_msun: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double, settings: Settings? = null): Double =
    JavaBlackhole.orbit_shapiro_delay_s(settings, mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With standard deviations.
 *
 * @param mass_msun the argument mass_msun
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_shapiro_delay_s_u(mass_msun: Measured, eccentricity: Measured, inclination_rad: Measured, pericentre_rad: Measured, eccentric_anomaly_rad: Measured, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_shapiro_delay_s_u(settings, mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @param settings the settings, or null for the default settings
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_shapiro_delay_s_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null, settings: Settings? = null): Uncertain =
    JavaBlackhole.orbit_shapiro_delay_s_propagate(settings, values, stdDevs, correlation)

/**
 * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians.
 *
 * @param semi_major_axis_arcsec the argument semi_major_axis_arcsec
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param node_rad the argument node_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_east_arcsec(semi_major_axis_arcsec: Double, eccentricity: Double, inclination_rad: Double, node_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double): Double =
    JavaBlackhole.orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With standard deviations.
 *
 * @param semi_major_axis_arcsec the argument semi_major_axis_arcsec
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param node_rad the argument node_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_east_arcsec_u(semi_major_axis_arcsec: Measured, eccentricity: Measured, inclination_rad: Measured, node_rad: Measured, pericentre_rad: Measured, eccentric_anomaly_rad: Measured): Uncertain =
    JavaBlackhole.orbit_sky_offset_east_arcsec_u(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_east_arcsec_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.orbit_sky_offset_east_arcsec_propagate(values, stdDevs, correlation)

/**
 * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians.
 *
 * @param semi_major_axis_arcsec the argument semi_major_axis_arcsec
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param node_rad the argument node_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_north_arcsec(semi_major_axis_arcsec: Double, eccentricity: Double, inclination_rad: Double, node_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double): Double =
    JavaBlackhole.orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With standard deviations.
 *
 * @param semi_major_axis_arcsec the argument semi_major_axis_arcsec
 * @param eccentricity the argument eccentricity
 * @param inclination_rad the argument inclination_rad
 * @param node_rad the argument node_rad
 * @param pericentre_rad the argument pericentre_rad
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_north_arcsec_u(semi_major_axis_arcsec: Measured, eccentricity: Measured, inclination_rad: Measured, node_rad: Measured, pericentre_rad: Measured, eccentric_anomaly_rad: Measured): Uncertain =
    JavaBlackhole.orbit_sky_offset_north_arcsec_u(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)

/**
 * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_sky_offset_north_arcsec_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.orbit_sky_offset_north_arcsec_propagate(values, stdDevs, correlation)

/**
 * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians.
 *
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param eccentricity the argument eccentricity
 * @return the value
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_true_anomaly_rad(eccentric_anomaly_rad: Double, eccentricity: Double): Double =
    JavaBlackhole.orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity)

/**
 * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With standard deviations.
 *
 * @param eccentric_anomaly_rad the argument eccentric_anomaly_rad
 * @param eccentricity the argument eccentricity
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_true_anomaly_rad_u(eccentric_anomaly_rad: Measured, eccentricity: Measured): Uncertain =
    JavaBlackhole.orbit_true_anomaly_rad_u(eccentric_anomaly_rad, eccentricity)

/**
 * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With a correlation matrix.
 *
 * @param values the argument values
 * @param stdDevs the argument stdDevs
 * @param correlation the argument correlation
 * @return the result
 * @throws BlackholeException when the library rejects an input
 */
fun orbit_true_anomaly_rad_propagate(values: DoubleArray, stdDevs: DoubleArray, correlation: Array<DoubleArray>? = null): Uncertain =
    JavaBlackhole.orbit_true_anomaly_rad_propagate(values, stdDevs, correlation)
