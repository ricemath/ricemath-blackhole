/* Smoke test of the C library. Compiled as C99 and run by tools/gate.sh. */
#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include <string.h>
#include "ricemath_blackhole.h"

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "smoke.c:%d: %s\n", __LINE__, #c); return 1; } } while (0)
#define S(x) ((const uint8_t *)(x)), strlen(x)

int main(void) {
    size_t size = 0, align = 0, n = 0, needed = 0;
    rm_blackhole_detail d;
    rm_blackhole_measured m;
    uint64_t fp = 0;
    void *block;
    rm_blackhole_settings *s;
    const char *text = "blackhole:\n  constants.speed_of_light: 3e8\n";
    char *out;

    CHECK(rm_blackhole_settings_size(&size) == RM_BLACKHOLE_OK && size > 0);
    CHECK(rm_blackhole_settings_align(&align) == RM_BLACKHOLE_OK && align > 0);
    CHECK(rm_blackhole_settings_size(NULL) == RM_BLACKHOLE_NULL_POINTER);

    /* A block of the caller; malloc is aligned for any type. */
    block = malloc(size);
    CHECK(block != NULL);
    s = (rm_blackhole_settings *)block;
    CHECK(rm_blackhole_settings_default(s, NULL) == RM_BLACKHOLE_OK);
    CHECK(rm_blackhole_settings_default(NULL, &d) == RM_BLACKHOLE_NULL_POINTER);

    CHECK(rm_blackhole_settings_get(s, S("constants.speed_of_light"), &m, NULL) == RM_BLACKHOLE_OK);
    CHECK(m.value == 299792458.0 && m.std_dev == 0.0);

    CHECK(rm_blackhole_settings_apply_yaml(s, S(text), &n, &d) == RM_BLACKHOLE_OK && n == 1);
    CHECK(rm_blackhole_settings_get(s, S("constants.speed_of_light"), &m, NULL) == RM_BLACKHOLE_OK);
    CHECK(m.value == 3e8);

    /* An error leaves the settings as they were and fills the detail. */
    CHECK(rm_blackhole_settings_apply_yaml(s, S("blackhole:\n  constants.gravity: 1\n"), &n, &d)
          == RM_BLACKHOLE_CONFIG_UNKNOWN_KEY);
    CHECK(d.kind == RM_BLACKHOLE_CONFIG_UNKNOWN_KEY && d.line == 2 && d.reason_len > 0);
    CHECK(rm_blackhole_settings_get(s, S("constants.speed_of_light"), &m, NULL) == RM_BLACKHOLE_OK);
    CHECK(m.value == 3e8);

    CHECK(rm_blackhole_settings_set_fraction(s, S("constants.gravitational_constant"), 1, 3, NULL)
          == RM_BLACKHOLE_OK);
    CHECK(rm_blackhole_settings_validate(s, NULL) == RM_BLACKHOLE_OK);

    /* Written text: ask for the size, then read it back into a new block. */
    CHECK(rm_blackhole_settings_yaml(s, NULL, 0, &needed, NULL) == RM_BLACKHOLE_BUFFER_TOO_SMALL);
    out = (char *)malloc(needed + 1);
    CHECK(out != NULL);
    CHECK(rm_blackhole_settings_yaml(s, (uint8_t *)out, needed + 1, &n, NULL) == RM_BLACKHOLE_OK);
    CHECK(n == needed && strlen(out) == needed);
    {
        void *block2 = malloc(size);
        rm_blackhole_settings *s2 = (rm_blackhole_settings *)block2;
        uint64_t fp2 = 0;
        CHECK(block2 != NULL);
        CHECK(rm_blackhole_settings_default(s2, NULL) == RM_BLACKHOLE_OK);
        CHECK(rm_blackhole_settings_apply_yaml(s2, (const uint8_t *)out, needed, &n, &d) == RM_BLACKHOLE_OK);
        CHECK(rm_blackhole_settings_fingerprint(s, &fp, NULL) == RM_BLACKHOLE_OK);
        CHECK(rm_blackhole_settings_fingerprint(s2, &fp2, NULL) == RM_BLACKHOLE_OK);
        CHECK(fp == fp2);
        free(block2);
    }

    {
        size_t count = 0;
        rm_blackhole_info info;
        CHECK(rm_blackhole_settings_info_count(&count) == RM_BLACKHOLE_OK && count > 0);
        CHECK(rm_blackhole_settings_info(0, &info, NULL) == RM_BLACKHOLE_OK && info.key_len > 0);
        CHECK(rm_blackhole_settings_info(count, &info, &d) == RM_BLACKHOLE_BAD_ARGUMENT);
    }

    /* The functions of kerr, accretion, winds and subgrid: the plain call and the _with call. The
       default block gives the plain result; a bad input gives a status and leaves `r` as it was. */
#define PLAIN(f, ...) do { r = -1.0; CHECK(rm_blackhole_##f(__VA_ARGS__, &r, NULL) == RM_BLACKHOLE_OK); \
                           CHECK(r >= 0.0 || r < 0.0); } while (0)
#define BOTH(f, ...) do { double r2 = -2.0; PLAIN(f, __VA_ARGS__); \
                          CHECK(rm_blackhole_##f##_with(s0, __VA_ARGS__, &r2, NULL) == RM_BLACKHOLE_OK); \
                          CHECK(r2 == r); } while (0)
#define BAD(f, ...) do { r = 7.5; CHECK(rm_blackhole_##f(__VA_ARGS__, &r, NULL) != RM_BLACKHOLE_OK); \
                         CHECK(r == 7.5); } while (0)
    {
        double r = 0.0, nan = NAN;
        void *b0 = malloc(size);
        rm_blackhole_settings *s0 = (rm_blackhole_settings *)b0;
        CHECK(b0 != NULL);
        CHECK(rm_blackhole_settings_default(s0, NULL) == RM_BLACKHOLE_OK);

        BOTH(kerr_gravitational_radius, 10.0);
        PLAIN(kerr_horizon_radius_rg, 0.5);
        PLAIN(kerr_isco_radius_rg, 0.5);
        PLAIN(kerr_photon_orbit_radius_rg, 0.5);
        PLAIN(kerr_orbit_specific_energy, 0.5, 8.0);
        PLAIN(kerr_isco_efficiency, 0.5);
        BOTH(kerr_orbital_frequency_hz, 10.0, 0.5, 8.0);
        BOTH(kerr_radial_epicyclic_frequency_hz, 10.0, 0.5, 8.0);
        BOTH(kerr_vertical_epicyclic_frequency_hz, 10.0, 0.5, 8.0);
        PLAIN(kerr_spin_from_isco_efficiency, 0.1);
        BAD(kerr_isco_radius_rg, nan);

        BOTH(accretion_eddington_luminosity_erg_s, 10.0);
        BOTH(accretion_eddington_accretion_rate_msun_yr, 10.0);
        BOTH(accretion_thin_disc_flux, 10.0, 1.0e-8, 20.0, 6.0);
        BOTH(accretion_thin_disc_temperature, 10.0, 1.0e-8, 20.0, 6.0);
        BOTH(accretion_disc_viscous_time_yr, 1.0e6, 100.0, 0.1, 0.01);
        BOTH(accretion_toomre_q_gas, 1.0e4, 1.0e-3, 10.0);
        BOTH(accretion_bondi_radius, 1.0e6, 1.0e5);
        PLAIN(accretion_bondi_eigenvalue, 1.4);
        BOTH(accretion_bondi_accretion_rate_msun_yr, 1.0e6, 1.0e-20, 1.0e5, 1.4);
        BOTH(accretion_bondi_hoyle_lyttleton_rate_msun_yr, 1.0e6, 1.0e-20, 1.0e5, 1.0e4);
        BAD(accretion_bondi_radius, -1.0, 1.0e5);

        BOTH(winds_momentum_driven_critical_mass_msun, 200.0, 0.16);
        BOTH(winds_energy_driven_shell_speed_km_s, 200.0, 1.0, 1.0);
        BOTH(winds_energy_driven_outflow_speed_km_s, 200.0, 1.0, 1.0, 1.4);
        BAD(winds_momentum_driven_critical_mass_msun, nan, 0.16);

        BOTH(subgrid_capped_bondi_rate_msun_yr, 1.0e6, 1.0e-20, 1.0e5, 0.0, 1.0);
        PLAIN(subgrid_rotation_limited_accretion_factor, 1.0e6, 1.0e3, 1.0);
        BOTH(subgrid_density_boost_factor, 1.0);
        BOTH(subgrid_thermal_feedback_power_erg_s, 1.0);
        BOTH(subgrid_black_hole_growth_rate_msun_yr, 2.0);
        BAD(subgrid_density_boost_factor, nan);

        /* The functions of tde, binary, gw, remnant and orbit. */
        BOTH(tde_tidal_radius, 1.0e6, 1.0, 1.0);
        BOTH(tde_tidal_radius_rg, 1.0e6, 1.0, 1.0);
        BOTH(tde_penetration_factor, 1.0e6, 1.0, 1.0, 1.0e11);
        BOTH(tde_hills_mass_msun, 1.0, 1.0);
        BOTH(tde_debris_energy_spread, 1.0e6, 1.0, 1.0);
        BOTH(tde_fallback_time_yr, 1.0e6, 1.0, 1.0);
        BOTH(tde_peak_fallback_rate_msun_yr, 1.0e6, 1.0, 1.0);
        BOTH(tde_fallback_rate_msun_yr, 0.1, 1.0e6, 1.0, 1.0);
        BOTH(tde_peak_fallback_eddington_ratio, 1.0e6, 1.0, 1.0);
        BOTH(tde_super_eddington_end_time_yr, 1.0e6, 1.0, 1.0);
        BAD(tde_tidal_radius, nan, 1.0, 1.0);

        PLAIN(binary_chirp_mass_msun, 1.0e8, 1.0e8);
        PLAIN(binary_eccentricity_enhancement, 0.5);
        BOTH(binary_merger_time_yr, 1.0e8, 1.0e8, 0.01, 0.5);
        BOTH(binary_stellar_hardening_time_yr, 0.01, 100.0, 200.0, 15.0);
        BAD(binary_chirp_mass_msun, nan, 1.0e8);

        BOTH(gw_gw_frequency_hz, 1.0, 0.0);
        BOTH(gw_strain_amplitude_face_on, 1.0e8, 1.0e-8, 100.0);
        PLAIN(gw_background_characteristic_strain, 1.0e-8, 1.0e-15, 3.1688e-8, -0.6666666666666666);
        PLAIN(gw_hellings_downs, 1.0);
        BAD(gw_hellings_downs, nan);

        BOTH(remnant_final_spin_aligned, 1.0, 0.5, 0.3);
        BOTH(remnant_final_spin, 0.5, 0.5, 0.3, 0.8, 1.9, 0.6);
        BOTH(remnant_final_mass_fraction, 0.5, 0.5, 0.3);
        BOTH(remnant_recoil_speed_km_s, 0.5, 0.7, 0.4, 0.8, 1.9, 0.6, 0.3);
        BAD(remnant_final_spin_aligned, nan, 0.5, 0.3);
        {
            const uint8_t *mode = (const uint8_t *)"berti06_l2_m2_n0";
            const uint8_t *wrong = (const uint8_t *)"no_such_mode";
            double q = 0.0;
            CHECK(rm_blackhole_remnant_qnm_frequency_hz(mode, 16, 10.0, 0.5, &r, NULL) == RM_BLACKHOLE_OK);
            CHECK(rm_blackhole_remnant_qnm_frequency_hz_with(s0, mode, 16, 10.0, 0.5, &q, NULL) == RM_BLACKHOLE_OK);
            CHECK(q == r);
            CHECK(rm_blackhole_remnant_qnm_quality_factor(mode, 16, 0.5, &q, NULL) == RM_BLACKHOLE_OK);
            r = 7.5;
            CHECK(rm_blackhole_remnant_qnm_frequency_hz(wrong, 12, 10.0, 0.5, &r, NULL) == RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
            CHECK(rm_blackhole_remnant_qnm_frequency_hz_with(s0, wrong, 12, 10.0, 0.5, &r, NULL) == RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
            CHECK(rm_blackhole_remnant_qnm_quality_factor(wrong, 12, 0.5, &r, NULL) == RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
            CHECK(r == 7.5);
        }

        BOTH(orbit_orbital_period_yr, 4.0e6, 1000.0);
        PLAIN(orbit_eccentric_anomaly_rad, 1.0, 0.5);
        PLAIN(orbit_true_anomaly_rad, 1.0, 0.5);
        PLAIN(orbit_sky_offset_north_arcsec, 0.1, 0.5, 1.2, 0.7, 0.9, 1.0);
        PLAIN(orbit_sky_offset_east_arcsec, 0.1, 0.5, 1.2, 0.7, 0.9, 1.0);
        BOTH(orbit_radial_velocity_km_s, 4.0e6, 1000.0, 0.5, 1.2, 0.9, 1.0);
        BOTH(orbit_schwarzschild_precession_rad, 4.0e6, 1000.0, 0.5);
        BOTH(orbit_relativistic_redshift, 4.0e6, 1000.0, 0.5, 1.0);
        BOTH(orbit_roemer_delay_s, 1000.0, 0.5, 1.2, 0.9, 1.0);
        BOTH(orbit_shapiro_delay_s, 4.0e6, 0.5, 1.2, 0.9, 1.0);
        BAD(orbit_orbital_period_yr, nan, 1000.0);

        /* The calls with uncertainty: _u, _propagate, a warning field and a status that is not OK. */
        {
            rm_blackhole_measured spin = { 0.999, 0.01 };
            rm_blackhole_uncertain u;
            double values[1] = { 0.5 }, sds[1] = { 0.01 }, grad[1] = { 0.0 };
            double plain_r = 0.0;
            memset(&u, 0, sizeof u);
            CHECK(rm_blackhole_kerr_isco_radius_rg_u(spin, &u, &d) == RM_BLACKHOLE_OK);
            CHECK(u.warning_kind == RM_BLACKHOLE_WARNING_NEAR_LIMIT && u.warning_input_len == 4);
            CHECK(rm_blackhole_kerr_isco_radius_rg_propagate(values, sds, NULL, grad, &u, &d) == RM_BLACKHOLE_OK);
            CHECK(rm_blackhole_kerr_isco_radius_rg(0.5, &plain_r, NULL) == RM_BLACKHOLE_OK);
            CHECK(u.value == plain_r && u.std_dev > 0.0 && grad[0] < 0.0 && u.warning_kind == RM_BLACKHOLE_WARNING_NONE);
            spin.std_dev = -1.0;
            CHECK(rm_blackhole_kerr_isco_radius_rg_u(spin, &u, &d) == RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV);
        }
        /* A changed setting changes a _with result. */
        {
            double plain_r = 0.0, with_r = 0.0;
            CHECK(rm_blackhole_settings_set(s0, S("constants.speed_of_light"), 3.0e8, 0.0, NULL) == RM_BLACKHOLE_OK);
            CHECK(rm_blackhole_kerr_gravitational_radius(10.0, &plain_r, NULL) == RM_BLACKHOLE_OK);
            CHECK(rm_blackhole_kerr_gravitational_radius_with(s0, 10.0, &with_r, NULL) == RM_BLACKHOLE_OK);
            CHECK(with_r != plain_r);
        }
        /* A wrong key of a calibration set gives the status of an unknown set. */
        CHECK(rm_blackhole_settings_set_named(s0, S("constants"), S("no_such_set"), &d) == RM_BLACKHOLE_CONFIG_UNKNOWN_SET);
        free(b0);
    }

    free(out);
    free(block);
    puts("smoke.c: ok");
    return 0;
}
