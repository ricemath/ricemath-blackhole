package com.ricemath.blackhole;

/** One static method for each function of the C library. Written by tools/gen_java.py from capi/include/ricemath_blackhole.h. Do not edit. */
public final class Blackhole {
    private Blackhole() {
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
     *
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_gravitational_radius(double mass_msun) {
        return Native.plain("kerr_gravitational_radius", true, null, null, new double[] {mass_msun});
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_gravitational_radius(Settings settings, double mass_msun) {
        return Native.plain("kerr_gravitational_radius", true, settings, null, new double[] {mass_msun});
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_gravitational_radius_u(Measured mass_msun) {
        return Native.uncertain("kerr_gravitational_radius", true, null, null, new Measured[] {mass_msun});
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_gravitational_radius_u(Settings settings, Measured mass_msun) {
        return Native.uncertain("kerr_gravitational_radius", true, settings, null, new Measured[] {mass_msun});
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_gravitational_radius_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_gravitational_radius", true, null, null, values, stdDevs, correlation);
    }

    /**
     * r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_gravitational_radius_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_gravitational_radius", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2.
     *
     * @param spin the input spin
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_horizon_radius_rg(double spin) {
        return Native.plain("kerr_horizon_radius_rg", false, null, null, new double[] {spin});
    }

    /**
     * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With standard deviations.
     *
     * @param spin the input spin with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_horizon_radius_rg_u(Measured spin) {
        return Native.uncertain("kerr_horizon_radius_rg", false, null, null, new Measured[] {spin});
    }

    /**
     * 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_horizon_radius_rg_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_horizon_radius_rg", false, null, null, values, stdDevs, correlation);
    }

    /**
     * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit.
     *
     * @param spin the input spin
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_isco_efficiency(double spin) {
        return Native.plain("kerr_isco_efficiency", false, null, null, new double[] {spin});
    }

    /**
     * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With standard deviations.
     *
     * @param spin the input spin with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_isco_efficiency_u(Measured spin) {
        return Native.uncertain("kerr_isco_efficiency", false, null, null, new Measured[] {spin});
    }

    /**
     * 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_isco_efficiency_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_isco_efficiency", false, null, null, values, stdDevs, correlation);
    }

    /**
     * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2.
     *
     * @param spin the input spin
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_isco_radius_rg(double spin) {
        return Native.plain("kerr_isco_radius_rg", false, null, null, new double[] {spin});
    }

    /**
     * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2. With standard deviations.
     *
     * @param spin the input spin with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_isco_radius_rg_u(Measured spin) {
        return Native.uncertain("kerr_isco_radius_rg", false, null, null, new Measured[] {spin});
    }

    /**
     * r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| &lt;= 99/100. Units: spin has no unit; result in G M / c^2. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_isco_radius_rg_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_isco_radius_rg", false, null, null, values, stdDevs, correlation);
    }

    /**
     * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
     *
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_orbit_specific_energy(double spin, double radius_rg) {
        return Native.plain("kerr_orbit_specific_energy", false, null, null, new double[] {spin, radius_rg});
    }

    /**
     * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With standard deviations.
     *
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbit_specific_energy_u(Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_orbit_specific_energy", false, null, null, new Measured[] {spin, radius_rg});
    }

    /**
     * (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbit_specific_energy_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_orbit_specific_energy", false, null, null, values, stdDevs, correlation);
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_orbital_frequency_hz(double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_orbital_frequency_hz", true, null, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_orbital_frequency_hz(Settings settings, double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_orbital_frequency_hz", true, settings, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbital_frequency_hz_u(Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_orbital_frequency_hz", true, null, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbital_frequency_hz_u(Settings settings, Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_orbital_frequency_hz", true, settings, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbital_frequency_hz_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_orbital_frequency_hz", true, null, null, values, stdDevs, correlation);
    }

    /**
     * c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_orbital_frequency_hz_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_orbital_frequency_hz", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2.
     *
     * @param spin the input spin
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_photon_orbit_radius_rg(double spin) {
        return Native.plain("kerr_photon_orbit_radius_rg", false, null, null, new double[] {spin});
    }

    /**
     * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With standard deviations.
     *
     * @param spin the input spin with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_photon_orbit_radius_rg_u(Measured spin) {
        return Native.uncertain("kerr_photon_orbit_radius_rg", false, null, null, new Measured[] {spin});
    }

    /**
     * 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_photon_orbit_radius_rg_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_photon_orbit_radius_rg", false, null, null, values, stdDevs, correlation);
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_radial_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_radial_epicyclic_frequency_hz", true, null, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_radial_epicyclic_frequency_hz(Settings settings, double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_radial_epicyclic_frequency_hz", true, settings, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_radial_epicyclic_frequency_hz_u(Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_radial_epicyclic_frequency_hz", true, null, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_radial_epicyclic_frequency_hz_u(Settings settings, Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_radial_epicyclic_frequency_hz", true, settings, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_radial_epicyclic_frequency_hz_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_radial_epicyclic_frequency_hz", true, null, null, values, stdDevs, correlation);
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_radial_epicyclic_frequency_hz_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_radial_epicyclic_frequency_hz", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin.
     *
     * @param efficiency the input efficiency
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_spin_from_isco_efficiency(double efficiency) {
        return Native.plain("kerr_spin_from_isco_efficiency", false, null, null, new double[] {efficiency});
    }

    /**
     * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With standard deviations.
     *
     * @param efficiency the input efficiency with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_spin_from_isco_efficiency_u(Measured efficiency) {
        return Native.uncertain("kerr_spin_from_isco_efficiency", false, null, null, new Measured[] {efficiency});
    }

    /**
     * r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_spin_from_isco_efficiency_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_spin_from_isco_efficiency", false, null, null, values, stdDevs, correlation);
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_vertical_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_vertical_epicyclic_frequency_hz", true, null, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param spin the input spin
     * @param radius_rg the input radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double kerr_vertical_epicyclic_frequency_hz(Settings settings, double mass_msun, double spin, double radius_rg) {
        return Native.plain("kerr_vertical_epicyclic_frequency_hz", true, settings, null, new double[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_vertical_epicyclic_frequency_hz_u(Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_vertical_epicyclic_frequency_hz", true, null, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param spin the input spin with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_vertical_epicyclic_frequency_hz_u(Settings settings, Measured mass_msun, Measured spin, Measured radius_rg) {
        return Native.uncertain("kerr_vertical_epicyclic_frequency_hz", true, settings, null, new Measured[] {mass_msun, spin, radius_rg});
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_vertical_epicyclic_frequency_hz_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_vertical_epicyclic_frequency_hz", true, null, null, values, stdDevs, correlation);
    }

    /**
     * orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain kerr_vertical_epicyclic_frequency_hz_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("kerr_vertical_epicyclic_frequency_hz", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
     *
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param adiabatic_index the input adiabatic_index
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_accretion_rate_msun_yr(double mass_msun, double density, double sound_speed, double adiabatic_index) {
        return Native.plain("accretion_bondi_accretion_rate_msun_yr", true, null, null, new double[] {mass_msun, density, sound_speed, adiabatic_index});
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param adiabatic_index the input adiabatic_index
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_accretion_rate_msun_yr(Settings settings, double mass_msun, double density, double sound_speed, double adiabatic_index) {
        return Native.plain("accretion_bondi_accretion_rate_msun_yr", true, settings, null, new double[] {mass_msun, density, sound_speed, adiabatic_index});
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param adiabatic_index the input adiabatic_index with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_accretion_rate_msun_yr_u(Measured mass_msun, Measured density, Measured sound_speed, Measured adiabatic_index) {
        return Native.uncertain("accretion_bondi_accretion_rate_msun_yr", true, null, null, new Measured[] {mass_msun, density, sound_speed, adiabatic_index});
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param adiabatic_index the input adiabatic_index with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_accretion_rate_msun_yr_u(Settings settings, Measured mass_msun, Measured density, Measured sound_speed, Measured adiabatic_index) {
        return Native.uncertain("accretion_bondi_accretion_rate_msun_yr", true, settings, null, new Measured[] {mass_msun, density, sound_speed, adiabatic_index});
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_accretion_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_accretion_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_accretion_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_accretion_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit.
     *
     * @param adiabatic_index the input adiabatic_index
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_eigenvalue(double adiabatic_index) {
        return Native.plain("accretion_bondi_eigenvalue", false, null, null, new double[] {adiabatic_index});
    }

    /**
     * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With standard deviations.
     *
     * @param adiabatic_index the input adiabatic_index with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_eigenvalue_u(Measured adiabatic_index) {
        return Native.uncertain("accretion_bondi_eigenvalue", false, null, null, new Measured[] {adiabatic_index});
    }

    /**
     * ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_eigenvalue_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_eigenvalue", false, null, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
     *
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param relative_speed the input relative_speed
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_hoyle_lyttleton_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed) {
        return Native.plain("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, null, null, new double[] {mass_msun, density, sound_speed, relative_speed});
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param relative_speed the input relative_speed
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_hoyle_lyttleton_rate_msun_yr(Settings settings, double mass_msun, double density, double sound_speed, double relative_speed) {
        return Native.plain("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, settings, null, new double[] {mass_msun, density, sound_speed, relative_speed});
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param relative_speed the input relative_speed with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(Measured mass_msun, Measured density, Measured sound_speed, Measured relative_speed) {
        return Native.uncertain("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, null, null, new Measured[] {mass_msun, density, sound_speed, relative_speed});
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param relative_speed the input relative_speed with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(Settings settings, Measured mass_msun, Measured density, Measured sound_speed, Measured relative_speed) {
        return Native.uncertain("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, settings, null, new Measured[] {mass_msun, density, sound_speed, relative_speed});
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_hoyle_lyttleton_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
     *
     * @param mass_msun the input mass_msun
     * @param sound_speed the input sound_speed
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_radius(double mass_msun, double sound_speed) {
        return Native.plain("accretion_bondi_radius", true, null, null, new double[] {mass_msun, sound_speed});
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param sound_speed the input sound_speed
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_bondi_radius(Settings settings, double mass_msun, double sound_speed) {
        return Native.plain("accretion_bondi_radius", true, settings, null, new double[] {mass_msun, sound_speed});
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_radius_u(Measured mass_msun, Measured sound_speed) {
        return Native.uncertain("accretion_bondi_radius", true, null, null, new Measured[] {mass_msun, sound_speed});
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_radius_u(Settings settings, Measured mass_msun, Measured sound_speed) {
        return Native.uncertain("accretion_bondi_radius", true, settings, null, new Measured[] {mass_msun, sound_speed});
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_radius_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_radius", true, null, null, values, stdDevs, correlation);
    }

    /**
     * R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_bondi_radius_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_bondi_radius", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
     *
     * @param mass_msun the input mass_msun
     * @param radius_rg the input radius_rg
     * @param viscosity_alpha the input viscosity_alpha
     * @param aspect_ratio the input aspect_ratio
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_disc_viscous_time_yr(double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio) {
        return Native.plain("accretion_disc_viscous_time_yr", true, null, null, new double[] {mass_msun, radius_rg, viscosity_alpha, aspect_ratio});
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param radius_rg the input radius_rg
     * @param viscosity_alpha the input viscosity_alpha
     * @param aspect_ratio the input aspect_ratio
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_disc_viscous_time_yr(Settings settings, double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio) {
        return Native.plain("accretion_disc_viscous_time_yr", true, settings, null, new double[] {mass_msun, radius_rg, viscosity_alpha, aspect_ratio});
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param viscosity_alpha the input viscosity_alpha with its standard deviation
     * @param aspect_ratio the input aspect_ratio with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_disc_viscous_time_yr_u(Measured mass_msun, Measured radius_rg, Measured viscosity_alpha, Measured aspect_ratio) {
        return Native.uncertain("accretion_disc_viscous_time_yr", true, null, null, new Measured[] {mass_msun, radius_rg, viscosity_alpha, aspect_ratio});
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param viscosity_alpha the input viscosity_alpha with its standard deviation
     * @param aspect_ratio the input aspect_ratio with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_disc_viscous_time_yr_u(Settings settings, Measured mass_msun, Measured radius_rg, Measured viscosity_alpha, Measured aspect_ratio) {
        return Native.uncertain("accretion_disc_viscous_time_yr", true, settings, null, new Measured[] {mass_msun, radius_rg, viscosity_alpha, aspect_ratio});
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_disc_viscous_time_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_disc_viscous_time_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_disc_viscous_time_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_disc_viscous_time_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
     *
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_eddington_accretion_rate_msun_yr(double mass_msun) {
        return Native.plain("accretion_eddington_accretion_rate_msun_yr", true, null, null, new double[] {mass_msun});
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_eddington_accretion_rate_msun_yr(Settings settings, double mass_msun) {
        return Native.plain("accretion_eddington_accretion_rate_msun_yr", true, settings, null, new double[] {mass_msun});
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_accretion_rate_msun_yr_u(Measured mass_msun) {
        return Native.uncertain("accretion_eddington_accretion_rate_msun_yr", true, null, null, new Measured[] {mass_msun});
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_accretion_rate_msun_yr_u(Settings settings, Measured mass_msun) {
        return Native.uncertain("accretion_eddington_accretion_rate_msun_yr", true, settings, null, new Measured[] {mass_msun});
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_accretion_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_eddington_accretion_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_accretion_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_eddington_accretion_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
     *
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_eddington_luminosity_erg_s(double mass_msun) {
        return Native.plain("accretion_eddington_luminosity_erg_s", true, null, null, new double[] {mass_msun});
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_eddington_luminosity_erg_s(Settings settings, double mass_msun) {
        return Native.plain("accretion_eddington_luminosity_erg_s", true, settings, null, new double[] {mass_msun});
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_luminosity_erg_s_u(Measured mass_msun) {
        return Native.uncertain("accretion_eddington_luminosity_erg_s", true, null, null, new Measured[] {mass_msun});
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_luminosity_erg_s_u(Settings settings, Measured mass_msun) {
        return Native.uncertain("accretion_eddington_luminosity_erg_s", true, settings, null, new Measured[] {mass_msun});
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_luminosity_erg_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_eddington_luminosity_erg_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_eddington_luminosity_erg_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_eddington_luminosity_erg_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
     *
     * @param mass_msun the input mass_msun
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @param radius_rg the input radius_rg
     * @param inner_radius_rg the input inner_radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_thin_disc_flux(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg) {
        return Native.plain("accretion_thin_disc_flux", true, null, null, new double[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @param radius_rg the input radius_rg
     * @param inner_radius_rg the input inner_radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_thin_disc_flux(Settings settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg) {
        return Native.plain("accretion_thin_disc_flux", true, settings, null, new double[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param inner_radius_rg the input inner_radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_flux_u(Measured mass_msun, Measured accretion_rate_msun_yr, Measured radius_rg, Measured inner_radius_rg) {
        return Native.uncertain("accretion_thin_disc_flux", true, null, null, new Measured[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param inner_radius_rg the input inner_radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_flux_u(Settings settings, Measured mass_msun, Measured accretion_rate_msun_yr, Measured radius_rg, Measured inner_radius_rg) {
        return Native.uncertain("accretion_thin_disc_flux", true, settings, null, new Measured[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_flux_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_thin_disc_flux", true, null, null, values, stdDevs, correlation);
    }

    /**
     * F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_flux_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_thin_disc_flux", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
     *
     * @param mass_msun the input mass_msun
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @param radius_rg the input radius_rg
     * @param inner_radius_rg the input inner_radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_thin_disc_temperature(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg) {
        return Native.plain("accretion_thin_disc_temperature", true, null, null, new double[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @param radius_rg the input radius_rg
     * @param inner_radius_rg the input inner_radius_rg
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_thin_disc_temperature(Settings settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg) {
        return Native.plain("accretion_thin_disc_temperature", true, settings, null, new double[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param inner_radius_rg the input inner_radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_temperature_u(Measured mass_msun, Measured accretion_rate_msun_yr, Measured radius_rg, Measured inner_radius_rg) {
        return Native.uncertain("accretion_thin_disc_temperature", true, null, null, new Measured[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @param radius_rg the input radius_rg with its standard deviation
     * @param inner_radius_rg the input inner_radius_rg with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_temperature_u(Settings settings, Measured mass_msun, Measured accretion_rate_msun_yr, Measured radius_rg, Measured inner_radius_rg) {
        return Native.uncertain("accretion_thin_disc_temperature", true, settings, null, new Measured[] {mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg});
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_temperature_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_thin_disc_temperature", true, null, null, values, stdDevs, correlation);
    }

    /**
     * T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_thin_disc_temperature_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_thin_disc_temperature", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
     *
     * @param sound_speed the input sound_speed
     * @param epicyclic_frequency the input epicyclic_frequency
     * @param surface_density the input surface_density
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_toomre_q_gas(double sound_speed, double epicyclic_frequency, double surface_density) {
        return Native.plain("accretion_toomre_q_gas", true, null, null, new double[] {sound_speed, epicyclic_frequency, surface_density});
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
     *
     * @param settings the settings, or null for the default settings
     * @param sound_speed the input sound_speed
     * @param epicyclic_frequency the input epicyclic_frequency
     * @param surface_density the input surface_density
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double accretion_toomre_q_gas(Settings settings, double sound_speed, double epicyclic_frequency, double surface_density) {
        return Native.plain("accretion_toomre_q_gas", true, settings, null, new double[] {sound_speed, epicyclic_frequency, surface_density});
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With standard deviations.
     *
     * @param sound_speed the input sound_speed with its standard deviation
     * @param epicyclic_frequency the input epicyclic_frequency with its standard deviation
     * @param surface_density the input surface_density with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_toomre_q_gas_u(Measured sound_speed, Measured epicyclic_frequency, Measured surface_density) {
        return Native.uncertain("accretion_toomre_q_gas", true, null, null, new Measured[] {sound_speed, epicyclic_frequency, surface_density});
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param sound_speed the input sound_speed with its standard deviation
     * @param epicyclic_frequency the input epicyclic_frequency with its standard deviation
     * @param surface_density the input surface_density with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_toomre_q_gas_u(Settings settings, Measured sound_speed, Measured epicyclic_frequency, Measured surface_density) {
        return Native.uncertain("accretion_toomre_q_gas", true, settings, null, new Measured[] {sound_speed, epicyclic_frequency, surface_density});
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_toomre_q_gas_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_toomre_q_gas", true, null, null, values, stdDevs, correlation);
    }

    /**
     * Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain accretion_toomre_q_gas_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("accretion_toomre_q_gas", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param eddington_ratio the input eddington_ratio
     * @param gas_fraction_ratio the input gas_fraction_ratio
     * @param adiabatic_index the input adiabatic_index
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_energy_driven_outflow_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index) {
        return Native.plain("winds_energy_driven_outflow_speed_km_s", true, null, null, new double[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index});
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param eddington_ratio the input eddington_ratio
     * @param gas_fraction_ratio the input gas_fraction_ratio
     * @param adiabatic_index the input adiabatic_index
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_energy_driven_outflow_speed_km_s(Settings settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index) {
        return Native.plain("winds_energy_driven_outflow_speed_km_s", true, settings, null, new double[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index});
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With standard deviations.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param eddington_ratio the input eddington_ratio with its standard deviation
     * @param gas_fraction_ratio the input gas_fraction_ratio with its standard deviation
     * @param adiabatic_index the input adiabatic_index with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_outflow_speed_km_s_u(Measured velocity_dispersion_km_s, Measured eddington_ratio, Measured gas_fraction_ratio, Measured adiabatic_index) {
        return Native.uncertain("winds_energy_driven_outflow_speed_km_s", true, null, null, new Measured[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index});
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param eddington_ratio the input eddington_ratio with its standard deviation
     * @param gas_fraction_ratio the input gas_fraction_ratio with its standard deviation
     * @param adiabatic_index the input adiabatic_index with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_outflow_speed_km_s_u(Settings settings, Measured velocity_dispersion_km_s, Measured eddington_ratio, Measured gas_fraction_ratio, Measured adiabatic_index) {
        return Native.uncertain("winds_energy_driven_outflow_speed_km_s", true, settings, null, new Measured[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index});
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_outflow_speed_km_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_energy_driven_outflow_speed_km_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_outflow_speed_km_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_energy_driven_outflow_speed_km_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param eddington_ratio the input eddington_ratio
     * @param gas_fraction_ratio the input gas_fraction_ratio
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_energy_driven_shell_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio) {
        return Native.plain("winds_energy_driven_shell_speed_km_s", true, null, null, new double[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio});
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param eddington_ratio the input eddington_ratio
     * @param gas_fraction_ratio the input gas_fraction_ratio
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_energy_driven_shell_speed_km_s(Settings settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio) {
        return Native.plain("winds_energy_driven_shell_speed_km_s", true, settings, null, new double[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio});
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With standard deviations.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param eddington_ratio the input eddington_ratio with its standard deviation
     * @param gas_fraction_ratio the input gas_fraction_ratio with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_shell_speed_km_s_u(Measured velocity_dispersion_km_s, Measured eddington_ratio, Measured gas_fraction_ratio) {
        return Native.uncertain("winds_energy_driven_shell_speed_km_s", true, null, null, new Measured[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio});
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param eddington_ratio the input eddington_ratio with its standard deviation
     * @param gas_fraction_ratio the input gas_fraction_ratio with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_shell_speed_km_s_u(Settings settings, Measured velocity_dispersion_km_s, Measured eddington_ratio, Measured gas_fraction_ratio) {
        return Native.uncertain("winds_energy_driven_shell_speed_km_s", true, settings, null, new Measured[] {velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio});
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_shell_speed_km_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_energy_driven_shell_speed_km_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_energy_driven_shell_speed_km_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_energy_driven_shell_speed_km_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param gas_fraction the input gas_fraction
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_momentum_driven_critical_mass_msun(double velocity_dispersion_km_s, double gas_fraction) {
        return Native.plain("winds_momentum_driven_critical_mass_msun", true, null, null, new double[] {velocity_dispersion_km_s, gas_fraction});
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param gas_fraction the input gas_fraction
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double winds_momentum_driven_critical_mass_msun(Settings settings, double velocity_dispersion_km_s, double gas_fraction) {
        return Native.plain("winds_momentum_driven_critical_mass_msun", true, settings, null, new double[] {velocity_dispersion_km_s, gas_fraction});
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With standard deviations.
     *
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param gas_fraction the input gas_fraction with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_momentum_driven_critical_mass_msun_u(Measured velocity_dispersion_km_s, Measured gas_fraction) {
        return Native.uncertain("winds_momentum_driven_critical_mass_msun", true, null, null, new Measured[] {velocity_dispersion_km_s, gas_fraction});
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param gas_fraction the input gas_fraction with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_momentum_driven_critical_mass_msun_u(Settings settings, Measured velocity_dispersion_km_s, Measured gas_fraction) {
        return Native.uncertain("winds_momentum_driven_critical_mass_msun", true, settings, null, new Measured[] {velocity_dispersion_km_s, gas_fraction});
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_momentum_driven_critical_mass_msun_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_momentum_driven_critical_mass_msun", true, null, null, values, stdDevs, correlation);
    }

    /**
     * M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain winds_momentum_driven_critical_mass_msun_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("winds_momentum_driven_critical_mass_msun", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year.
     *
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_black_hole_growth_rate_msun_yr(double accretion_rate_msun_yr) {
        return Native.plain("subgrid_black_hole_growth_rate_msun_yr", true, null, null, new double[] {accretion_rate_msun_yr});
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_black_hole_growth_rate_msun_yr(Settings settings, double accretion_rate_msun_yr) {
        return Native.plain("subgrid_black_hole_growth_rate_msun_yr", true, settings, null, new double[] {accretion_rate_msun_yr});
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year. With standard deviations.
     *
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_black_hole_growth_rate_msun_yr_u(Measured accretion_rate_msun_yr) {
        return Native.uncertain("subgrid_black_hole_growth_rate_msun_yr", true, null, null, new Measured[] {accretion_rate_msun_yr});
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_black_hole_growth_rate_msun_yr_u(Settings settings, Measured accretion_rate_msun_yr) {
        return Native.uncertain("subgrid_black_hole_growth_rate_msun_yr", true, settings, null, new Measured[] {accretion_rate_msun_yr});
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_black_hole_growth_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_black_hole_growth_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * (1 - eps_r) Mdot. Units: solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_black_hole_growth_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_black_hole_growth_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
     *
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param relative_speed the input relative_speed
     * @param boost_factor the input boost_factor
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_capped_bondi_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor) {
        return Native.plain("subgrid_capped_bondi_rate_msun_yr", true, null, null, new double[] {mass_msun, density, sound_speed, relative_speed, boost_factor});
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param density the input density
     * @param sound_speed the input sound_speed
     * @param relative_speed the input relative_speed
     * @param boost_factor the input boost_factor
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_capped_bondi_rate_msun_yr(Settings settings, double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor) {
        return Native.plain("subgrid_capped_bondi_rate_msun_yr", true, settings, null, new double[] {mass_msun, density, sound_speed, relative_speed, boost_factor});
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param relative_speed the input relative_speed with its standard deviation
     * @param boost_factor the input boost_factor with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_capped_bondi_rate_msun_yr_u(Measured mass_msun, Measured density, Measured sound_speed, Measured relative_speed, Measured boost_factor) {
        return Native.uncertain("subgrid_capped_bondi_rate_msun_yr", true, null, null, new Measured[] {mass_msun, density, sound_speed, relative_speed, boost_factor});
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param density the input density with its standard deviation
     * @param sound_speed the input sound_speed with its standard deviation
     * @param relative_speed the input relative_speed with its standard deviation
     * @param boost_factor the input boost_factor with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_capped_bondi_rate_msun_yr_u(Settings settings, Measured mass_msun, Measured density, Measured sound_speed, Measured relative_speed, Measured boost_factor) {
        return Native.uncertain("subgrid_capped_bondi_rate_msun_yr", true, settings, null, new Measured[] {mass_msun, density, sound_speed, relative_speed, boost_factor});
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_capped_bondi_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_capped_bondi_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_capped_bondi_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_capped_bondi_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
     *
     * @param hydrogen_density_cm3 the input hydrogen_density_cm3
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_density_boost_factor(double hydrogen_density_cm3) {
        return Native.plain("subgrid_density_boost_factor", true, null, null, new double[] {hydrogen_density_cm3});
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
     *
     * @param settings the settings, or null for the default settings
     * @param hydrogen_density_cm3 the input hydrogen_density_cm3
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_density_boost_factor(Settings settings, double hydrogen_density_cm3) {
        return Native.plain("subgrid_density_boost_factor", true, settings, null, new double[] {hydrogen_density_cm3});
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With standard deviations.
     *
     * @param hydrogen_density_cm3 the input hydrogen_density_cm3 with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_density_boost_factor_u(Measured hydrogen_density_cm3) {
        return Native.uncertain("subgrid_density_boost_factor", true, null, null, new Measured[] {hydrogen_density_cm3});
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param hydrogen_density_cm3 the input hydrogen_density_cm3 with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_density_boost_factor_u(Settings settings, Measured hydrogen_density_cm3) {
        return Native.uncertain("subgrid_density_boost_factor", true, settings, null, new Measured[] {hydrogen_density_cm3});
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_density_boost_factor_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_density_boost_factor", true, null, null, values, stdDevs, correlation);
    }

    /**
     * 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_density_boost_factor_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_density_boost_factor", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result.
     *
     * @param sound_speed the input sound_speed
     * @param rotation_speed the input rotation_speed
     * @param viscosity_parameter the input viscosity_parameter
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_rotation_limited_accretion_factor(double sound_speed, double rotation_speed, double viscosity_parameter) {
        return Native.plain("subgrid_rotation_limited_accretion_factor", false, null, null, new double[] {sound_speed, rotation_speed, viscosity_parameter});
    }

    /**
     * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With standard deviations.
     *
     * @param sound_speed the input sound_speed with its standard deviation
     * @param rotation_speed the input rotation_speed with its standard deviation
     * @param viscosity_parameter the input viscosity_parameter with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_rotation_limited_accretion_factor_u(Measured sound_speed, Measured rotation_speed, Measured viscosity_parameter) {
        return Native.uncertain("subgrid_rotation_limited_accretion_factor", false, null, null, new Measured[] {sound_speed, rotation_speed, viscosity_parameter});
    }

    /**
     * min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_rotation_limited_accretion_factor_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_rotation_limited_accretion_factor", false, null, null, values, stdDevs, correlation);
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
     *
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_thermal_feedback_power_erg_s(double accretion_rate_msun_yr) {
        return Native.plain("subgrid_thermal_feedback_power_erg_s", true, null, null, new double[] {accretion_rate_msun_yr});
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
     *
     * @param settings the settings, or null for the default settings
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double subgrid_thermal_feedback_power_erg_s(Settings settings, double accretion_rate_msun_yr) {
        return Native.plain("subgrid_thermal_feedback_power_erg_s", true, settings, null, new double[] {accretion_rate_msun_yr});
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With standard deviations.
     *
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_thermal_feedback_power_erg_s_u(Measured accretion_rate_msun_yr) {
        return Native.uncertain("subgrid_thermal_feedback_power_erg_s", true, null, null, new Measured[] {accretion_rate_msun_yr});
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param accretion_rate_msun_yr the input accretion_rate_msun_yr with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_thermal_feedback_power_erg_s_u(Settings settings, Measured accretion_rate_msun_yr) {
        return Native.uncertain("subgrid_thermal_feedback_power_erg_s", true, settings, null, new Measured[] {accretion_rate_msun_yr});
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_thermal_feedback_power_erg_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_thermal_feedback_power_erg_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain subgrid_thermal_feedback_power_erg_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("subgrid_thermal_feedback_power_erg_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_debris_energy_spread(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_debris_energy_spread", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_debris_energy_spread(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_debris_energy_spread", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_debris_energy_spread_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_debris_energy_spread", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_debris_energy_spread_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_debris_energy_spread", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_debris_energy_spread_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_debris_energy_spread", true, null, null, values, stdDevs, correlation);
    }

    /**
     * d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_debris_energy_spread_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_debris_energy_spread", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
     *
     * @param time_yr the input time_yr
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_fallback_rate_msun_yr(double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_fallback_rate_msun_yr", true, null, null, new double[] {time_yr, mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param time_yr the input time_yr
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_fallback_rate_msun_yr(Settings settings, double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_fallback_rate_msun_yr", true, settings, null, new double[] {time_yr, mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With standard deviations.
     *
     * @param time_yr the input time_yr with its standard deviation
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_rate_msun_yr_u(Measured time_yr, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_fallback_rate_msun_yr", true, null, null, new Measured[] {time_yr, mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param time_yr the input time_yr with its standard deviation
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_rate_msun_yr_u(Settings settings, Measured time_yr, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_fallback_rate_msun_yr", true, settings, null, new Measured[] {time_yr, mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_fallback_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_fallback_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_fallback_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_fallback_time_yr", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_fallback_time_yr(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_fallback_time_yr", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_time_yr_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_fallback_time_yr", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_time_yr_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_fallback_time_yr", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_time_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_fallback_time_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_fallback_time_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_fallback_time_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
     *
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_hills_mass_msun(double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_hills_mass_msun", true, null, null, new double[] {star_mass_msun, star_radius_rsun});
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
     *
     * @param settings the settings, or null for the default settings
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_hills_mass_msun(Settings settings, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_hills_mass_msun", true, settings, null, new double[] {star_mass_msun, star_radius_rsun});
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With standard deviations.
     *
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_hills_mass_msun_u(Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_hills_mass_msun", true, null, null, new Measured[] {star_mass_msun, star_radius_rsun});
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_hills_mass_msun_u(Settings settings, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_hills_mass_msun", true, settings, null, new Measured[] {star_mass_msun, star_radius_rsun});
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_hills_mass_msun_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_hills_mass_msun", true, null, null, values, stdDevs, correlation);
    }

    /**
     * G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_hills_mass_msun_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_hills_mass_msun", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_peak_fallback_eddington_ratio(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_peak_fallback_eddington_ratio", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_peak_fallback_eddington_ratio(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_peak_fallback_eddington_ratio", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_eddington_ratio_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_peak_fallback_eddington_ratio", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_eddington_ratio_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_peak_fallback_eddington_ratio", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_eddington_ratio_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_peak_fallback_eddington_ratio", true, null, null, values, stdDevs, correlation);
    }

    /**
     * peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_eddington_ratio_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_peak_fallback_eddington_ratio", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_peak_fallback_rate_msun_yr(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_peak_fallback_rate_msun_yr", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_peak_fallback_rate_msun_yr(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_peak_fallback_rate_msun_yr", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_rate_msun_yr_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_peak_fallback_rate_msun_yr", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_rate_msun_yr_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_peak_fallback_rate_msun_yr", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_rate_msun_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_peak_fallback_rate_msun_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_peak_fallback_rate_msun_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_peak_fallback_rate_msun_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @param pericentre_radius the input pericentre_radius
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_penetration_factor(double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius) {
        return Native.plain("tde_penetration_factor", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius});
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @param pericentre_radius the input pericentre_radius
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_penetration_factor(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius) {
        return Native.plain("tde_penetration_factor", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius});
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @param pericentre_radius the input pericentre_radius with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_penetration_factor_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun, Measured pericentre_radius) {
        return Native.uncertain("tde_penetration_factor", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius});
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @param pericentre_radius the input pericentre_radius with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_penetration_factor_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun, Measured pericentre_radius) {
        return Native.uncertain("tde_penetration_factor", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius});
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_penetration_factor_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_penetration_factor", true, null, null, values, stdDevs, correlation);
    }

    /**
     * beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_penetration_factor_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_penetration_factor", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_super_eddington_end_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_super_eddington_end_time_yr", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_super_eddington_end_time_yr(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_super_eddington_end_time_yr", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_super_eddington_end_time_yr_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_super_eddington_end_time_yr", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_super_eddington_end_time_yr_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_super_eddington_end_time_yr", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_super_eddington_end_time_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_super_eddington_end_time_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_super_eddington_end_time_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_super_eddington_end_time_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_tidal_radius(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_tidal_radius", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_tidal_radius(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_tidal_radius", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_tidal_radius", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_tidal_radius", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_tidal_radius", true, null, null, values, stdDevs, correlation);
    }

    /**
     * r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_tidal_radius", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
     *
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_tidal_radius_rg(double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_tidal_radius_rg", true, null, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param star_mass_msun the input star_mass_msun
     * @param star_radius_rsun the input star_radius_rsun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double tde_tidal_radius_rg(Settings settings, double mass_msun, double star_mass_msun, double star_radius_rsun) {
        return Native.plain("tde_tidal_radius_rg", true, settings, null, new double[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_rg_u(Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_tidal_radius_rg", true, null, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param star_mass_msun the input star_mass_msun with its standard deviation
     * @param star_radius_rsun the input star_radius_rsun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_rg_u(Settings settings, Measured mass_msun, Measured star_mass_msun, Measured star_radius_rsun) {
        return Native.uncertain("tde_tidal_radius_rg", true, settings, null, new Measured[] {mass_msun, star_mass_msun, star_radius_rsun});
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_rg_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_tidal_radius_rg", true, null, null, values, stdDevs, correlation);
    }

    /**
     * r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain tde_tidal_radius_rg_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("tde_tidal_radius_rg", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses.
     *
     * @param mass1_msun the input mass1_msun
     * @param mass2_msun the input mass2_msun
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_chirp_mass_msun(double mass1_msun, double mass2_msun) {
        return Native.plain("binary_chirp_mass_msun", false, null, null, new double[] {mass1_msun, mass2_msun});
    }

    /**
     * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With standard deviations.
     *
     * @param mass1_msun the input mass1_msun with its standard deviation
     * @param mass2_msun the input mass2_msun with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_chirp_mass_msun_u(Measured mass1_msun, Measured mass2_msun) {
        return Native.uncertain("binary_chirp_mass_msun", false, null, null, new Measured[] {mass1_msun, mass2_msun});
    }

    /**
     * Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_chirp_mass_msun_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_chirp_mass_msun", false, null, null, values, stdDevs, correlation);
    }

    /**
     * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit.
     *
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_eccentricity_enhancement(double eccentricity) {
        return Native.plain("binary_eccentricity_enhancement", false, null, null, new double[] {eccentricity});
    }

    /**
     * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With standard deviations.
     *
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_eccentricity_enhancement_u(Measured eccentricity) {
        return Native.uncertain("binary_eccentricity_enhancement", false, null, null, new Measured[] {eccentricity});
    }

    /**
     * F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_eccentricity_enhancement_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_eccentricity_enhancement", false, null, null, values, stdDevs, correlation);
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
     *
     * @param mass1_msun the input mass1_msun
     * @param mass2_msun the input mass2_msun
     * @param semi_major_axis_pc the input semi_major_axis_pc
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_merger_time_yr(double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity) {
        return Native.plain("binary_merger_time_yr", true, null, null, new double[] {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity});
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
     *
     * @param settings the settings, or null for the default settings
     * @param mass1_msun the input mass1_msun
     * @param mass2_msun the input mass2_msun
     * @param semi_major_axis_pc the input semi_major_axis_pc
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_merger_time_yr(Settings settings, double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity) {
        return Native.plain("binary_merger_time_yr", true, settings, null, new double[] {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity});
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With standard deviations.
     *
     * @param mass1_msun the input mass1_msun with its standard deviation
     * @param mass2_msun the input mass2_msun with its standard deviation
     * @param semi_major_axis_pc the input semi_major_axis_pc with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_merger_time_yr_u(Measured mass1_msun, Measured mass2_msun, Measured semi_major_axis_pc, Measured eccentricity) {
        return Native.uncertain("binary_merger_time_yr", true, null, null, new Measured[] {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity});
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass1_msun the input mass1_msun with its standard deviation
     * @param mass2_msun the input mass2_msun with its standard deviation
     * @param semi_major_axis_pc the input semi_major_axis_pc with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_merger_time_yr_u(Settings settings, Measured mass1_msun, Measured mass2_msun, Measured semi_major_axis_pc, Measured eccentricity) {
        return Native.uncertain("binary_merger_time_yr", true, settings, null, new Measured[] {mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity});
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_merger_time_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_merger_time_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_merger_time_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_merger_time_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
     *
     * @param semi_major_axis_pc the input semi_major_axis_pc
     * @param stellar_density_msun_pc3 the input stellar_density_msun_pc3
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param hardening_rate the input hardening_rate
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_stellar_hardening_time_yr(double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate) {
        return Native.plain("binary_stellar_hardening_time_yr", true, null, null, new double[] {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate});
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
     *
     * @param settings the settings, or null for the default settings
     * @param semi_major_axis_pc the input semi_major_axis_pc
     * @param stellar_density_msun_pc3 the input stellar_density_msun_pc3
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s
     * @param hardening_rate the input hardening_rate
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double binary_stellar_hardening_time_yr(Settings settings, double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate) {
        return Native.plain("binary_stellar_hardening_time_yr", true, settings, null, new double[] {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate});
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With standard deviations.
     *
     * @param semi_major_axis_pc the input semi_major_axis_pc with its standard deviation
     * @param stellar_density_msun_pc3 the input stellar_density_msun_pc3 with its standard deviation
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param hardening_rate the input hardening_rate with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_stellar_hardening_time_yr_u(Measured semi_major_axis_pc, Measured stellar_density_msun_pc3, Measured velocity_dispersion_km_s, Measured hardening_rate) {
        return Native.uncertain("binary_stellar_hardening_time_yr", true, null, null, new Measured[] {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate});
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param semi_major_axis_pc the input semi_major_axis_pc with its standard deviation
     * @param stellar_density_msun_pc3 the input stellar_density_msun_pc3 with its standard deviation
     * @param velocity_dispersion_km_s the input velocity_dispersion_km_s with its standard deviation
     * @param hardening_rate the input hardening_rate with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_stellar_hardening_time_yr_u(Settings settings, Measured semi_major_axis_pc, Measured stellar_density_msun_pc3, Measured velocity_dispersion_km_s, Measured hardening_rate) {
        return Native.uncertain("binary_stellar_hardening_time_yr", true, settings, null, new Measured[] {semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate});
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_stellar_hardening_time_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_stellar_hardening_time_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain binary_stellar_hardening_time_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("binary_stellar_hardening_time_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit.
     *
     * @param frequency_hz the input frequency_hz
     * @param amplitude the input amplitude
     * @param reference_frequency_hz the input reference_frequency_hz
     * @param spectral_exponent the input spectral_exponent
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_background_characteristic_strain(double frequency_hz, double amplitude, double reference_frequency_hz, double spectral_exponent) {
        return Native.plain("gw_background_characteristic_strain", false, null, null, new double[] {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent});
    }

    /**
     * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With standard deviations.
     *
     * @param frequency_hz the input frequency_hz with its standard deviation
     * @param amplitude the input amplitude with its standard deviation
     * @param reference_frequency_hz the input reference_frequency_hz with its standard deviation
     * @param spectral_exponent the input spectral_exponent with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_background_characteristic_strain_u(Measured frequency_hz, Measured amplitude, Measured reference_frequency_hz, Measured spectral_exponent) {
        return Native.uncertain("gw_background_characteristic_strain", false, null, null, new Measured[] {frequency_hz, amplitude, reference_frequency_hz, spectral_exponent});
    }

    /**
     * h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_background_characteristic_strain_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_background_characteristic_strain", false, null, null, values, stdDevs, correlation);
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
     *
     * @param orbital_period_yr the input orbital_period_yr
     * @param redshift the input redshift
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_gw_frequency_hz(double orbital_period_yr, double redshift) {
        return Native.plain("gw_gw_frequency_hz", true, null, null, new double[] {orbital_period_yr, redshift});
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
     *
     * @param settings the settings, or null for the default settings
     * @param orbital_period_yr the input orbital_period_yr
     * @param redshift the input redshift
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_gw_frequency_hz(Settings settings, double orbital_period_yr, double redshift) {
        return Native.plain("gw_gw_frequency_hz", true, settings, null, new double[] {orbital_period_yr, redshift});
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With standard deviations.
     *
     * @param orbital_period_yr the input orbital_period_yr with its standard deviation
     * @param redshift the input redshift with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_gw_frequency_hz_u(Measured orbital_period_yr, Measured redshift) {
        return Native.uncertain("gw_gw_frequency_hz", true, null, null, new Measured[] {orbital_period_yr, redshift});
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param orbital_period_yr the input orbital_period_yr with its standard deviation
     * @param redshift the input redshift with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_gw_frequency_hz_u(Settings settings, Measured orbital_period_yr, Measured redshift) {
        return Native.uncertain("gw_gw_frequency_hz", true, settings, null, new Measured[] {orbital_period_yr, redshift});
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_gw_frequency_hz_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_gw_frequency_hz", true, null, null, values, stdDevs, correlation);
    }

    /**
     * f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_gw_frequency_hz_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_gw_frequency_hz", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit.
     *
     * @param separation_rad the input separation_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_hellings_downs(double separation_rad) {
        return Native.plain("gw_hellings_downs", false, null, null, new double[] {separation_rad});
    }

    /**
     * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With standard deviations.
     *
     * @param separation_rad the input separation_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_hellings_downs_u(Measured separation_rad) {
        return Native.uncertain("gw_hellings_downs", false, null, null, new Measured[] {separation_rad});
    }

    /**
     * Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_hellings_downs_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_hellings_downs", false, null, null, values, stdDevs, correlation);
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
     *
     * @param chirp_mass_msun the input chirp_mass_msun
     * @param gw_frequency_hz the input gw_frequency_hz
     * @param distance_mpc the input distance_mpc
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_strain_amplitude_face_on(double chirp_mass_msun, double gw_frequency_hz, double distance_mpc) {
        return Native.plain("gw_strain_amplitude_face_on", true, null, null, new double[] {chirp_mass_msun, gw_frequency_hz, distance_mpc});
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
     *
     * @param settings the settings, or null for the default settings
     * @param chirp_mass_msun the input chirp_mass_msun
     * @param gw_frequency_hz the input gw_frequency_hz
     * @param distance_mpc the input distance_mpc
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double gw_strain_amplitude_face_on(Settings settings, double chirp_mass_msun, double gw_frequency_hz, double distance_mpc) {
        return Native.plain("gw_strain_amplitude_face_on", true, settings, null, new double[] {chirp_mass_msun, gw_frequency_hz, distance_mpc});
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With standard deviations.
     *
     * @param chirp_mass_msun the input chirp_mass_msun with its standard deviation
     * @param gw_frequency_hz the input gw_frequency_hz with its standard deviation
     * @param distance_mpc the input distance_mpc with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_strain_amplitude_face_on_u(Measured chirp_mass_msun, Measured gw_frequency_hz, Measured distance_mpc) {
        return Native.uncertain("gw_strain_amplitude_face_on", true, null, null, new Measured[] {chirp_mass_msun, gw_frequency_hz, distance_mpc});
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param chirp_mass_msun the input chirp_mass_msun with its standard deviation
     * @param gw_frequency_hz the input gw_frequency_hz with its standard deviation
     * @param distance_mpc the input distance_mpc with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_strain_amplitude_face_on_u(Settings settings, Measured chirp_mass_msun, Measured gw_frequency_hz, Measured distance_mpc) {
        return Native.uncertain("gw_strain_amplitude_face_on", true, settings, null, new Measured[] {chirp_mass_msun, gw_frequency_hz, distance_mpc});
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_strain_amplitude_face_on_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_strain_amplitude_face_on", true, null, null, values, stdDevs, correlation);
    }

    /**
     * h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain gw_strain_amplitude_face_on_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("gw_strain_amplitude_face_on", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
     *
     * @param mass_ratio the input mass_ratio
     * @param spin1_parallel the input spin1_parallel
     * @param spin2_parallel the input spin2_parallel
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_mass_fraction(double mass_ratio, double spin1_parallel, double spin2_parallel) {
        return Native.plain("remnant_final_mass_fraction", true, null, null, new double[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio
     * @param spin1_parallel the input spin1_parallel
     * @param spin2_parallel the input spin2_parallel
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_mass_fraction(Settings settings, double mass_ratio, double spin1_parallel, double spin2_parallel) {
        return Native.plain("remnant_final_mass_fraction", true, settings, null, new double[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With standard deviations.
     *
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1_parallel the input spin1_parallel with its standard deviation
     * @param spin2_parallel the input spin2_parallel with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_mass_fraction_u(Measured mass_ratio, Measured spin1_parallel, Measured spin2_parallel) {
        return Native.uncertain("remnant_final_mass_fraction", true, null, null, new Measured[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1_parallel the input spin1_parallel with its standard deviation
     * @param spin2_parallel the input spin2_parallel with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_mass_fraction_u(Settings settings, Measured mass_ratio, Measured spin1_parallel, Measured spin2_parallel) {
        return Native.uncertain("remnant_final_mass_fraction", true, settings, null, new Measured[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_mass_fraction_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_mass_fraction", true, null, null, values, stdDevs, correlation);
    }

    /**
     * M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_mass_fraction_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_mass_fraction", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
     *
     * @param mass_ratio the input mass_ratio
     * @param spin1 the input spin1
     * @param spin2 the input spin2
     * @param tilt1_rad the input tilt1_rad
     * @param tilt2_rad the input tilt2_rad
     * @param delta_phi_rad the input delta_phi_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_spin(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad) {
        return Native.plain("remnant_final_spin", true, null, null, new double[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad});
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio
     * @param spin1 the input spin1
     * @param spin2 the input spin2
     * @param tilt1_rad the input tilt1_rad
     * @param tilt2_rad the input tilt2_rad
     * @param delta_phi_rad the input delta_phi_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_spin(Settings settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad) {
        return Native.plain("remnant_final_spin", true, settings, null, new double[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad});
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With standard deviations.
     *
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1 the input spin1 with its standard deviation
     * @param spin2 the input spin2 with its standard deviation
     * @param tilt1_rad the input tilt1_rad with its standard deviation
     * @param tilt2_rad the input tilt2_rad with its standard deviation
     * @param delta_phi_rad the input delta_phi_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_u(Measured mass_ratio, Measured spin1, Measured spin2, Measured tilt1_rad, Measured tilt2_rad, Measured delta_phi_rad) {
        return Native.uncertain("remnant_final_spin", true, null, null, new Measured[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad});
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1 the input spin1 with its standard deviation
     * @param spin2 the input spin2 with its standard deviation
     * @param tilt1_rad the input tilt1_rad with its standard deviation
     * @param tilt2_rad the input tilt2_rad with its standard deviation
     * @param delta_phi_rad the input delta_phi_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_u(Settings settings, Measured mass_ratio, Measured spin1, Measured spin2, Measured tilt1_rad, Measured tilt2_rad, Measured delta_phi_rad) {
        return Native.uncertain("remnant_final_spin", true, settings, null, new Measured[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad});
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_spin", true, null, null, values, stdDevs, correlation);
    }

    /**
     * chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_spin", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
     *
     * @param mass_ratio the input mass_ratio
     * @param spin1_parallel the input spin1_parallel
     * @param spin2_parallel the input spin2_parallel
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_spin_aligned(double mass_ratio, double spin1_parallel, double spin2_parallel) {
        return Native.plain("remnant_final_spin_aligned", true, null, null, new double[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio
     * @param spin1_parallel the input spin1_parallel
     * @param spin2_parallel the input spin2_parallel
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_final_spin_aligned(Settings settings, double mass_ratio, double spin1_parallel, double spin2_parallel) {
        return Native.plain("remnant_final_spin_aligned", true, settings, null, new double[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With standard deviations.
     *
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1_parallel the input spin1_parallel with its standard deviation
     * @param spin2_parallel the input spin2_parallel with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_aligned_u(Measured mass_ratio, Measured spin1_parallel, Measured spin2_parallel) {
        return Native.uncertain("remnant_final_spin_aligned", true, null, null, new Measured[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1_parallel the input spin1_parallel with its standard deviation
     * @param spin2_parallel the input spin2_parallel with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_aligned_u(Settings settings, Measured mass_ratio, Measured spin1_parallel, Measured spin2_parallel) {
        return Native.uncertain("remnant_final_spin_aligned", true, settings, null, new Measured[] {mass_ratio, spin1_parallel, spin2_parallel});
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_aligned_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_spin_aligned", true, null, null, values, stdDevs, correlation);
    }

    /**
     * a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_final_spin_aligned_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_final_spin_aligned", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param mass_final_msun the input mass_final_msun
     * @param spin_final the input spin_final
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_qnm_frequency_hz(String modeKey, double mass_final_msun, double spin_final) {
        return Native.plain("remnant_qnm_frequency_hz", true, null, modeKey, new double[] {mass_final_msun, spin_final});
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
     *
     * @param settings the settings, or null for the default settings
     * @param modeKey the key of a quasinormal mode set
     * @param mass_final_msun the input mass_final_msun
     * @param spin_final the input spin_final
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_qnm_frequency_hz(Settings settings, String modeKey, double mass_final_msun, double spin_final) {
        return Native.plain("remnant_qnm_frequency_hz", true, settings, modeKey, new double[] {mass_final_msun, spin_final});
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With standard deviations.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param mass_final_msun the input mass_final_msun with its standard deviation
     * @param spin_final the input spin_final with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_frequency_hz_u(String modeKey, Measured mass_final_msun, Measured spin_final) {
        return Native.uncertain("remnant_qnm_frequency_hz", true, null, modeKey, new Measured[] {mass_final_msun, spin_final});
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param modeKey the key of a quasinormal mode set
     * @param mass_final_msun the input mass_final_msun with its standard deviation
     * @param spin_final the input spin_final with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_frequency_hz_u(Settings settings, String modeKey, Measured mass_final_msun, Measured spin_final) {
        return Native.uncertain("remnant_qnm_frequency_hz", true, settings, modeKey, new Measured[] {mass_final_msun, spin_final});
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a correlation matrix.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_frequency_hz_propagate(String modeKey, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_qnm_frequency_hz", true, null, modeKey, values, stdDevs, correlation);
    }

    /**
     * f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param modeKey the key of a quasinormal mode set
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_frequency_hz_propagate(Settings settings, String modeKey, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_qnm_frequency_hz", true, settings, modeKey, values, stdDevs, correlation);
    }

    /**
     * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param spin_final the input spin_final
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_qnm_quality_factor(String modeKey, double spin_final) {
        return Native.plain("remnant_qnm_quality_factor", false, null, modeKey, new double[] {spin_final});
    }

    /**
     * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With standard deviations.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param spin_final the input spin_final with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_quality_factor_u(String modeKey, Measured spin_final) {
        return Native.uncertain("remnant_qnm_quality_factor", false, null, modeKey, new Measured[] {spin_final});
    }

    /**
     * Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With a correlation matrix.
     *
     * @param modeKey the key of a quasinormal mode set
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_qnm_quality_factor_propagate(String modeKey, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_qnm_quality_factor", false, null, modeKey, values, stdDevs, correlation);
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
     *
     * @param mass_ratio the input mass_ratio
     * @param spin1 the input spin1
     * @param spin2 the input spin2
     * @param tilt1_rad the input tilt1_rad
     * @param tilt2_rad the input tilt2_rad
     * @param delta_phi_rad the input delta_phi_rad
     * @param phase_rad the input phase_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_recoil_speed_km_s(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad) {
        return Native.plain("remnant_recoil_speed_km_s", true, null, null, new double[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad});
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio
     * @param spin1 the input spin1
     * @param spin2 the input spin2
     * @param tilt1_rad the input tilt1_rad
     * @param tilt2_rad the input tilt2_rad
     * @param delta_phi_rad the input delta_phi_rad
     * @param phase_rad the input phase_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double remnant_recoil_speed_km_s(Settings settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad) {
        return Native.plain("remnant_recoil_speed_km_s", true, settings, null, new double[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad});
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With standard deviations.
     *
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1 the input spin1 with its standard deviation
     * @param spin2 the input spin2 with its standard deviation
     * @param tilt1_rad the input tilt1_rad with its standard deviation
     * @param tilt2_rad the input tilt2_rad with its standard deviation
     * @param delta_phi_rad the input delta_phi_rad with its standard deviation
     * @param phase_rad the input phase_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_recoil_speed_km_s_u(Measured mass_ratio, Measured spin1, Measured spin2, Measured tilt1_rad, Measured tilt2_rad, Measured delta_phi_rad, Measured phase_rad) {
        return Native.uncertain("remnant_recoil_speed_km_s", true, null, null, new Measured[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad});
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_ratio the input mass_ratio with its standard deviation
     * @param spin1 the input spin1 with its standard deviation
     * @param spin2 the input spin2 with its standard deviation
     * @param tilt1_rad the input tilt1_rad with its standard deviation
     * @param tilt2_rad the input tilt2_rad with its standard deviation
     * @param delta_phi_rad the input delta_phi_rad with its standard deviation
     * @param phase_rad the input phase_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_recoil_speed_km_s_u(Settings settings, Measured mass_ratio, Measured spin1, Measured spin2, Measured tilt1_rad, Measured tilt2_rad, Measured delta_phi_rad, Measured phase_rad) {
        return Native.uncertain("remnant_recoil_speed_km_s", true, settings, null, new Measured[] {mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad});
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_recoil_speed_km_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_recoil_speed_km_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain remnant_recoil_speed_km_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("remnant_recoil_speed_km_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * E - e sin E = m. Units: radians.
     *
     * @param mean_anomaly_rad the input mean_anomaly_rad
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_eccentric_anomaly_rad(double mean_anomaly_rad, double eccentricity) {
        return Native.plain("orbit_eccentric_anomaly_rad", false, null, null, new double[] {mean_anomaly_rad, eccentricity});
    }

    /**
     * E - e sin E = m. Units: radians. With standard deviations.
     *
     * @param mean_anomaly_rad the input mean_anomaly_rad with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_eccentric_anomaly_rad_u(Measured mean_anomaly_rad, Measured eccentricity) {
        return Native.uncertain("orbit_eccentric_anomaly_rad", false, null, null, new Measured[] {mean_anomaly_rad, eccentricity});
    }

    /**
     * E - e sin E = m. Units: radians. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_eccentric_anomaly_rad_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_eccentric_anomaly_rad", false, null, null, values, stdDevs, correlation);
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
     *
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_orbital_period_yr(double mass_msun, double semi_major_axis_au) {
        return Native.plain("orbit_orbital_period_yr", true, null, null, new double[] {mass_msun, semi_major_axis_au});
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_orbital_period_yr(Settings settings, double mass_msun, double semi_major_axis_au) {
        return Native.plain("orbit_orbital_period_yr", true, settings, null, new double[] {mass_msun, semi_major_axis_au});
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_orbital_period_yr_u(Measured mass_msun, Measured semi_major_axis_au) {
        return Native.uncertain("orbit_orbital_period_yr", true, null, null, new Measured[] {mass_msun, semi_major_axis_au});
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_orbital_period_yr_u(Settings settings, Measured mass_msun, Measured semi_major_axis_au) {
        return Native.uncertain("orbit_orbital_period_yr", true, settings, null, new Measured[] {mass_msun, semi_major_axis_au});
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_orbital_period_yr_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_orbital_period_yr", true, null, null, values, stdDevs, correlation);
    }

    /**
     * P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_orbital_period_yr_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_orbital_period_yr", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
     *
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_radial_velocity_km_s(double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_radial_velocity_km_s", true, null, null, new double[] {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_radial_velocity_km_s(Settings settings, double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_radial_velocity_km_s", true, settings, null, new double[] {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_radial_velocity_km_s_u(Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_radial_velocity_km_s", true, null, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_radial_velocity_km_s_u(Settings settings, Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_radial_velocity_km_s", true, settings, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_radial_velocity_km_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_radial_velocity_km_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_radial_velocity_km_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_radial_velocity_km_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
     *
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_relativistic_redshift(double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad) {
        return Native.plain("orbit_relativistic_redshift", true, null, null, new double[] {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad});
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_relativistic_redshift(Settings settings, double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad) {
        return Native.plain("orbit_relativistic_redshift", true, settings, null, new double[] {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad});
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_relativistic_redshift_u(Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_relativistic_redshift", true, null, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad});
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_relativistic_redshift_u(Settings settings, Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_relativistic_redshift", true, settings, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad});
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_relativistic_redshift_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_relativistic_redshift", true, null, null, values, stdDevs, correlation);
    }

    /**
     * z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_relativistic_redshift_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_relativistic_redshift", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
     *
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_roemer_delay_s(double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_roemer_delay_s", true, null, null, new double[] {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
     *
     * @param settings the settings, or null for the default settings
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_roemer_delay_s(Settings settings, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_roemer_delay_s", true, settings, null, new double[] {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With standard deviations.
     *
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_roemer_delay_s_u(Measured semi_major_axis_au, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_roemer_delay_s", true, null, null, new Measured[] {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_roemer_delay_s_u(Settings settings, Measured semi_major_axis_au, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_roemer_delay_s", true, settings, null, new Measured[] {semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_roemer_delay_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_roemer_delay_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_roemer_delay_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_roemer_delay_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
     *
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_schwarzschild_precession_rad(double mass_msun, double semi_major_axis_au, double eccentricity) {
        return Native.plain("orbit_schwarzschild_precession_rad", true, null, null, new double[] {mass_msun, semi_major_axis_au, eccentricity});
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param semi_major_axis_au the input semi_major_axis_au
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_schwarzschild_precession_rad(Settings settings, double mass_msun, double semi_major_axis_au, double eccentricity) {
        return Native.plain("orbit_schwarzschild_precession_rad", true, settings, null, new double[] {mass_msun, semi_major_axis_au, eccentricity});
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_schwarzschild_precession_rad_u(Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity) {
        return Native.uncertain("orbit_schwarzschild_precession_rad", true, null, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity});
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param semi_major_axis_au the input semi_major_axis_au with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_schwarzschild_precession_rad_u(Settings settings, Measured mass_msun, Measured semi_major_axis_au, Measured eccentricity) {
        return Native.uncertain("orbit_schwarzschild_precession_rad", true, settings, null, new Measured[] {mass_msun, semi_major_axis_au, eccentricity});
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_schwarzschild_precession_rad_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_schwarzschild_precession_rad", true, null, null, values, stdDevs, correlation);
    }

    /**
     * d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_schwarzschild_precession_rad_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_schwarzschild_precession_rad", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
     *
     * @param mass_msun the input mass_msun
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_shapiro_delay_s(double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_shapiro_delay_s", true, null, null, new double[] {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_shapiro_delay_s(Settings settings, double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_shapiro_delay_s", true, settings, null, new double[] {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With standard deviations.
     *
     * @param mass_msun the input mass_msun with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_shapiro_delay_s_u(Measured mass_msun, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_shapiro_delay_s", true, null, null, new Measured[] {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With standard deviations.
     *
     * @param settings the settings, or null for the default settings
     * @param mass_msun the input mass_msun with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_shapiro_delay_s_u(Settings settings, Measured mass_msun, Measured eccentricity, Measured inclination_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_shapiro_delay_s", true, settings, null, new Measured[] {mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_shapiro_delay_s_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_shapiro_delay_s", true, null, null, values, stdDevs, correlation);
    }

    /**
     * delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a correlation matrix.
     *
     * @param settings the settings, or null for the default settings
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_shapiro_delay_s_propagate(Settings settings, double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_shapiro_delay_s", true, settings, null, values, stdDevs, correlation);
    }

    /**
     * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians.
     *
     * @param semi_major_axis_arcsec the input semi_major_axis_arcsec
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param node_rad the input node_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_sky_offset_east_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_sky_offset_east_arcsec", false, null, null, new double[] {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With standard deviations.
     *
     * @param semi_major_axis_arcsec the input semi_major_axis_arcsec with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param node_rad the input node_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_sky_offset_east_arcsec_u(Measured semi_major_axis_arcsec, Measured eccentricity, Measured inclination_rad, Measured node_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_sky_offset_east_arcsec", false, null, null, new Measured[] {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_sky_offset_east_arcsec_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_sky_offset_east_arcsec", false, null, null, values, stdDevs, correlation);
    }

    /**
     * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians.
     *
     * @param semi_major_axis_arcsec the input semi_major_axis_arcsec
     * @param eccentricity the input eccentricity
     * @param inclination_rad the input inclination_rad
     * @param node_rad the input node_rad
     * @param pericentre_rad the input pericentre_rad
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_sky_offset_north_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad) {
        return Native.plain("orbit_sky_offset_north_arcsec", false, null, null, new double[] {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With standard deviations.
     *
     * @param semi_major_axis_arcsec the input semi_major_axis_arcsec with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @param inclination_rad the input inclination_rad with its standard deviation
     * @param node_rad the input node_rad with its standard deviation
     * @param pericentre_rad the input pericentre_rad with its standard deviation
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_sky_offset_north_arcsec_u(Measured semi_major_axis_arcsec, Measured eccentricity, Measured inclination_rad, Measured node_rad, Measured pericentre_rad, Measured eccentric_anomaly_rad) {
        return Native.uncertain("orbit_sky_offset_north_arcsec", false, null, null, new Measured[] {semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad});
    }

    /**
     * north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_sky_offset_north_arcsec_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_sky_offset_north_arcsec", false, null, null, values, stdDevs, correlation);
    }

    /**
     * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians.
     *
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad
     * @param eccentricity the input eccentricity
     * @return the value
     * @throws BlackholeException when the library rejects an input
     */
    public static double orbit_true_anomaly_rad(double eccentric_anomaly_rad, double eccentricity) {
        return Native.plain("orbit_true_anomaly_rad", false, null, null, new double[] {eccentric_anomaly_rad, eccentricity});
    }

    /**
     * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With standard deviations.
     *
     * @param eccentric_anomaly_rad the input eccentric_anomaly_rad with its standard deviation
     * @param eccentricity the input eccentricity with its standard deviation
     * @return the value, its standard deviation and a warning
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_true_anomaly_rad_u(Measured eccentric_anomaly_rad, Measured eccentricity) {
        return Native.uncertain("orbit_true_anomaly_rad", false, null, null, new Measured[] {eccentric_anomaly_rad, eccentricity});
    }

    /**
     * f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With a correlation matrix.
     *
     * @param values the values of the inputs
     * @param stdDevs their standard deviations
     * @param correlation the correlation matrix, or null for no correlation
     * @return the result with its gradient
     * @throws BlackholeException when the library rejects an input
     */
    public static Uncertain orbit_true_anomaly_rad_propagate(double[] values, double[] stdDevs, double[][] correlation) {
        return Native.propagate("orbit_true_anomaly_rad", false, null, null, values, stdDevs, correlation);
    }

}
