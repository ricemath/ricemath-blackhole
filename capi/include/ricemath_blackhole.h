/* Written by tools/gen_capi.py from capi/src/lib.rs. Do not edit. */
#ifndef RICEMATH_BLACKHOLE_H
#define RICEMATH_BLACKHOLE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Success.
 */
#define RM_BLACKHOLE_OK 0
/*
 * A required pointer is null.
 */
#define RM_BLACKHOLE_NULL_POINTER 1
/*
 * An internal error (a panic was caught, or a kind that this version does not know).
 */
#define RM_BLACKHOLE_INTERNAL 2
/*
 * An argument is not valid for the call (text that is not UTF-8, a block with a wrong alignment, an index).
 */
#define RM_BLACKHOLE_BAD_ARGUMENT 3
/*
 * The caller buffer is too small; the needed size is written.
 */
#define RM_BLACKHOLE_BUFFER_TOO_SMALL 4
/*
 * `Error::OutOfRange`.
 */
#define RM_BLACKHOLE_ERROR_OUT_OF_RANGE 10
/*
 * `Error::NotFinite`.
 */
#define RM_BLACKHOLE_ERROR_NOT_FINITE 11
/*
 * `UncertainError::BadStdDev`.
 */
#define RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV 20
/*
 * `UncertainError::BadCorrelation`.
 */
#define RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION 21
/*
 * `UncertainError::Unavailable`.
 */
#define RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE 22
/*
 * `ConfigErrorKind::UnknownKey`.
 */
#define RM_BLACKHOLE_CONFIG_UNKNOWN_KEY 30
/*
 * `ConfigErrorKind::UnknownSet`.
 */
#define RM_BLACKHOLE_CONFIG_UNKNOWN_SET 31
/*
 * `ConfigErrorKind::BadNumber`.
 */
#define RM_BLACKHOLE_CONFIG_BAD_NUMBER 32
/*
 * `ConfigErrorKind::OutOfRange`.
 */
#define RM_BLACKHOLE_CONFIG_OUT_OF_RANGE 33
/*
 * `ConfigErrorKind::NegativeStdDev`.
 */
#define RM_BLACKHOLE_CONFIG_NEGATIVE_STD_DEV 34
/*
 * `ConfigErrorKind::BadSyntax`.
 */
#define RM_BLACKHOLE_CONFIG_BAD_SYNTAX 35
/*
 * `ConfigErrorKind::TooDeep`.
 */
#define RM_BLACKHOLE_CONFIG_TOO_DEEP 36
/*
 * `ConfigErrorKind::DuplicateKey`.
 */
#define RM_BLACKHOLE_CONFIG_DUPLICATE_KEY 37
/*
 * `ConfigErrorKind::DuplicateSection`.
 */
#define RM_BLACKHOLE_CONFIG_DUPLICATE_SECTION 38
/*
 * `ConfigErrorKind::NotSupported`.
 */
#define RM_BLACKHOLE_CONFIG_NOT_SUPPORTED 39
/*
 * The kind of a warning: none.
 */
#define RM_BLACKHOLE_WARNING_NONE 0
/*
 * The kind of a warning: `WarningKind::NearLimit`.
 */
#define RM_BLACKHOLE_WARNING_NEAR_LIMIT 1
/*
 * The kind of a warning: `WarningKind::OutsideCalibration`.
 */
#define RM_BLACKHOLE_WARNING_OUTSIDE_CALIBRATION 2

typedef struct rm_blackhole_settings rm_blackhole_settings;

typedef struct rm_blackhole_measured {
    /*
     * The value.
     */
    double value;
    /*
     * The standard deviation.
     */
    double std_dev;
} rm_blackhole_measured;

typedef struct rm_blackhole_uncertain {
    /*
     * The value.
     */
    double value;
    /*
     * The standard deviation.
     */
    double std_dev;
    /*
     * The kind of the warning (`RM_BLACKHOLE_WARNING_*`).
     */
    int32_t warning_kind;
    /*
     * The name of the input of the warning.
     */
    const uint8_t* warning_input;
    /*
     * The length of `warning_input` in bytes.
     */
    size_t warning_input_len;
} rm_blackhole_uncertain;

typedef struct rm_blackhole_budget {
    /*
     * The value.
     */
    double value;
    /*
     * The part from the inputs.
     */
    double from_inputs;
    /*
     * The part from the settings.
     */
    double from_settings;
    /*
     * The scatter.
     */
    double scatter;
    /*
     * The total.
     */
    double total;
    /*
     * The kind of the warning (`RM_BLACKHOLE_WARNING_*`).
     */
    int32_t warning_kind;
    /*
     * The name of the input of the warning.
     */
    const uint8_t* warning_input;
    /*
     * The length of `warning_input` in bytes.
     */
    size_t warning_input_len;
} rm_blackhole_budget;

typedef struct rm_blackhole_detail {
    /*
     * The status that the call returned.
     */
    int32_t kind;
    /*
     * The name of the argument that is wrong.
     */
    const uint8_t* argument;
    /*
     * The length of `argument` in bytes.
     */
    size_t argument_len;
    /*
     * The reason.
     */
    const uint8_t* reason;
    /*
     * The length of `reason` in bytes.
     */
    size_t reason_len;
    /*
     * The line of the config text (first line 1; 0 for a call that is not a text).
     */
    uint32_t line;
    /*
     * The first byte of the wrong text.
     */
    uint32_t start;
    /*
     * The byte after the wrong text.
     */
    uint32_t end;
} rm_blackhole_detail;

typedef struct rm_blackhole_info {
    /*
     * The key.
     */
    const uint8_t* key;
    /*
     * The length of `key`.
     */
    size_t key_len;
    /*
     * The unit, `-` for none.
     */
    const uint8_t* unit;
    /*
     * The length of `unit`.
     */
    size_t unit_len;
    /*
     * The citation.
     */
    const uint8_t* citation;
    /*
     * The length of `citation`.
     */
    size_t citation_len;
    /*
     * The locator in the citation.
     */
    const uint8_t* locator;
    /*
     * The length of `locator`.
     */
    size_t locator_len;
    /*
     * The description.
     */
    const uint8_t* text;
    /*
     * The length of `text`.
     */
    size_t text_len;
    /*
     * 1 when the default is exact, else 0.
     */
    int32_t exact;
} rm_blackhole_info;

/*
 * Gives the size in bytes of the settings block.
 */
int32_t rm_blackhole_settings_size(size_t* out);

/*
 * Gives the alignment in bytes of the settings block.
 */
int32_t rm_blackhole_settings_align(size_t* out);

/*
 * Writes the default settings into the block of the caller.
 */
int32_t rm_blackhole_settings_default(rm_blackhole_settings* settings, rm_blackhole_detail* detail);

/*
 * Reads a value and its standard deviation by key (`constants.speed_of_light`). With `_sd` at the end of
 * the key, the value is that standard deviation.
 */
int32_t rm_blackhole_settings_get(const rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, rm_blackhole_measured* out, rm_blackhole_detail* detail);

/*
 * Sets a value and its standard deviation by key. With `_sd` at the end of the key it sets only the
 * standard deviation, to `value`.
 */
int32_t rm_blackhole_settings_set(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, double value, double std_dev, rm_blackhole_detail* detail);

/*
 * Sets a value to the fraction `num / den` (an exact number).
 */
int32_t rm_blackhole_settings_set_fraction(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, int64_t num, int64_t den, rm_blackhole_detail* detail);

/*
 * Sets a field to a named set (for example `constants` to `codata2022_iau2015`).
 */
int32_t rm_blackhole_settings_set_named(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, const uint8_t* set_key, size_t set_key_len, rm_blackhole_detail* detail);

/*
 * Applies config text (the YAML subset). It writes the number of lines applied to `applied`.
 */
int32_t rm_blackhole_settings_apply_yaml(rm_blackhole_settings* settings, const uint8_t* text_ptr, size_t text_len, size_t* applied, rm_blackhole_detail* detail);

/*
 * Applies the text of a `.env` file. It writes the number of lines applied to `applied`.
 */
int32_t rm_blackhole_settings_apply_env_text(rm_blackhole_settings* settings, const uint8_t* text_ptr, size_t text_len, size_t* applied, rm_blackhole_detail* detail);

/*
 * Applies one environment variable. `used` gets 1 when the name is for this library, else 0.
 */
int32_t rm_blackhole_settings_apply_env_var(rm_blackhole_settings* settings, const uint8_t* name, size_t name_len, const uint8_t* value, size_t value_len, int32_t* used, rm_blackhole_detail* detail);

/*
 * Writes the settings as config text into the buffer of the caller, with an end byte 0 after it.
 * `needed` gets the length of the text without the end byte. When `cap` is below `needed + 1`, the
 * buffer is not changed and the status is `RM_BLACKHOLE_BUFFER_TOO_SMALL` (call with `buf` null and
 * `cap` 0 to ask for the size).
 */
int32_t rm_blackhole_settings_yaml(const rm_blackhole_settings* settings, uint8_t* buf, size_t cap, size_t* needed, rm_blackhole_detail* detail);

/*
 * Gives the fingerprint (FNV-1a, 64 bit) of the written settings.
 */
int32_t rm_blackhole_settings_fingerprint(const rm_blackhole_settings* settings, uint64_t* out, rm_blackhole_detail* detail);

/*
 * Checks each value of the settings against its range.
 */
int32_t rm_blackhole_settings_validate(const rm_blackhole_settings* settings, rm_blackhole_detail* detail);

/*
 * Gives the number of settings that `rm_blackhole_settings_info` describes.
 */
int32_t rm_blackhole_settings_info_count(size_t* out);

/*
 * Gives the key, unit, citation, locator and text of the setting at `index`.
 */
int32_t rm_blackhole_settings_info(size_t index, rm_blackhole_info* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::gravitational_radius` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_gravitational_radius(double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::gravitational_radius_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_gravitational_radius_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::horizon_radius_rg` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_horizon_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::isco_radius_rg` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_isco_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::photon_orbit_radius_rg` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_photon_orbit_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::orbit_specific_energy` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_orbit_specific_energy(double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::isco_efficiency` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_isco_efficiency(double spin, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::orbital_frequency_hz` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_orbital_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::orbital_frequency_hz_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_orbital_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::radial_epicyclic_frequency_hz` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::radial_epicyclic_frequency_hz_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::vertical_epicyclic_frequency_hz` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::vertical_epicyclic_frequency_hz_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `kerr::spin_from_isco_efficiency` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_kerr_spin_from_isco_efficiency(double efficiency, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::eddington_luminosity_erg_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_eddington_luminosity_erg_s(double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::eddington_luminosity_erg_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::eddington_accretion_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr(double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::eddington_accretion_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::thin_disc_flux` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_thin_disc_flux(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::thin_disc_flux_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_thin_disc_flux_with(const rm_blackhole_settings* settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::thin_disc_temperature` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_thin_disc_temperature(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::thin_disc_temperature_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_thin_disc_temperature_with(const rm_blackhole_settings* settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::disc_viscous_time_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_disc_viscous_time_yr(double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::disc_viscous_time_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_disc_viscous_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::toomre_q_gas` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_toomre_q_gas(double sound_speed, double epicyclic_frequency, double surface_density, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::toomre_q_gas_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_toomre_q_gas_with(const rm_blackhole_settings* settings, double sound_speed, double epicyclic_frequency, double surface_density, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_radius` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_radius(double mass_msun, double sound_speed, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_radius_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_radius_with(const rm_blackhole_settings* settings, double mass_msun, double sound_speed, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_eigenvalue` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_eigenvalue(double adiabatic_index, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_accretion_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr(double mass_msun, double density, double sound_speed, double adiabatic_index, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_accretion_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double adiabatic_index, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_hoyle_lyttleton_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double* out, rm_blackhole_detail* detail);

/*
 * The call of `accretion::bondi_hoyle_lyttleton_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double relative_speed, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::momentum_driven_critical_mass_msun` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun(double velocity_dispersion_km_s, double gas_fraction, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::momentum_driven_critical_mass_msun_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double gas_fraction, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::energy_driven_shell_speed_km_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::energy_driven_shell_speed_km_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::energy_driven_outflow_speed_km_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index, double* out, rm_blackhole_detail* detail);

/*
 * The call of `winds::energy_driven_outflow_speed_km_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::capped_bondi_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::capped_bondi_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::rotation_limited_accretion_factor` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor(double sound_speed, double rotation_speed, double viscosity_parameter, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::density_boost_factor` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_density_boost_factor(double hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::density_boost_factor_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_density_boost_factor_with(const rm_blackhole_settings* settings, double hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::thermal_feedback_power_erg_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s(double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::thermal_feedback_power_erg_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_with(const rm_blackhole_settings* settings, double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::black_hole_growth_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr(double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

/*
 * The call of `subgrid::black_hole_growth_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with(const rm_blackhole_settings* settings, double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::tidal_radius` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_tidal_radius(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::tidal_radius_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_tidal_radius_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::tidal_radius_rg` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_tidal_radius_rg(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::tidal_radius_rg_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_tidal_radius_rg_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::penetration_factor` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_penetration_factor(double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::penetration_factor_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_penetration_factor_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::hills_mass_msun` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_hills_mass_msun(double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::hills_mass_msun_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_hills_mass_msun_with(const rm_blackhole_settings* settings, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::debris_energy_spread` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_debris_energy_spread(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::debris_energy_spread_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_debris_energy_spread_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::fallback_time_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_fallback_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::fallback_time_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_fallback_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::peak_fallback_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::peak_fallback_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::fallback_rate_msun_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_fallback_rate_msun_yr(double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::fallback_rate_msun_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_fallback_rate_msun_yr_with(const rm_blackhole_settings* settings, double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::peak_fallback_eddington_ratio` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_peak_fallback_eddington_ratio(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::peak_fallback_eddington_ratio_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::super_eddington_end_time_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_super_eddington_end_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `tde::super_eddington_end_time_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_tde_super_eddington_end_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::chirp_mass_msun` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_chirp_mass_msun(double mass1_msun, double mass2_msun, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::eccentricity_enhancement` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_eccentricity_enhancement(double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::merger_time_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_merger_time_yr(double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::merger_time_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_merger_time_yr_with(const rm_blackhole_settings* settings, double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::stellar_hardening_time_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_stellar_hardening_time_yr(double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate, double* out, rm_blackhole_detail* detail);

/*
 * The call of `binary::stellar_hardening_time_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_binary_stellar_hardening_time_yr_with(const rm_blackhole_settings* settings, double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::gw_frequency_hz` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_gw_frequency_hz(double orbital_period_yr, double redshift, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::gw_frequency_hz_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_gw_frequency_hz_with(const rm_blackhole_settings* settings, double orbital_period_yr, double redshift, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::strain_amplitude_face_on` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_strain_amplitude_face_on(double chirp_mass_msun, double gw_frequency_hz, double distance_mpc, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::strain_amplitude_face_on_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_strain_amplitude_face_on_with(const rm_blackhole_settings* settings, double chirp_mass_msun, double gw_frequency_hz, double distance_mpc, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::background_characteristic_strain` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_background_characteristic_strain(double frequency_hz, double amplitude, double reference_frequency_hz, double spectral_exponent, double* out, rm_blackhole_detail* detail);

/*
 * The call of `gw::hellings_downs` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_gw_hellings_downs(double separation_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_spin_aligned` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_spin_aligned(double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_spin_aligned_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_spin_aligned_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_spin` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_spin(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_spin_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_spin_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_mass_fraction` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_mass_fraction(double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::final_mass_fraction_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_final_mass_fraction_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::recoil_speed_km_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_recoil_speed_km_s(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::recoil_speed_km_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_remnant_recoil_speed_km_s_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::orbital_period_yr` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_orbital_period_yr(double mass_msun, double semi_major_axis_au, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::orbital_period_yr_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_orbital_period_yr_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::eccentric_anomaly_rad` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_eccentric_anomaly_rad(double mean_anomaly_rad, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::true_anomaly_rad` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_true_anomaly_rad(double eccentric_anomaly_rad, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::sky_offset_north_arcsec` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_sky_offset_north_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::sky_offset_east_arcsec` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_sky_offset_east_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::radial_velocity_km_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_radial_velocity_km_s(double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::radial_velocity_km_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_radial_velocity_km_s_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::schwarzschild_precession_rad` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_schwarzschild_precession_rad(double mass_msun, double semi_major_axis_au, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::schwarzschild_precession_rad_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_schwarzschild_precession_rad_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::relativistic_redshift` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_relativistic_redshift(double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::relativistic_redshift_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_relativistic_redshift_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::roemer_delay_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_roemer_delay_s(double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::roemer_delay_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_roemer_delay_s_with(const rm_blackhole_settings* settings, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::shapiro_delay_s` with the default settings. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_shapiro_delay_s(double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `orbit::shapiro_delay_s_with` with the settings block of the caller. The result goes to `out`; after an error `out` is unchanged.
 * The units are in the argument names.
 */
int32_t rm_blackhole_orbit_shapiro_delay_s_with(const rm_blackhole_settings* settings, double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::qnm_frequency_hz` with the default settings. The mode is a calibration set by its
 * key (a text, for example `berti06_l2_m2_n0`); a wrong key gives the status of an unknown set. The result
 * goes to `out`; after an error `out` is unchanged. The units are in the argument names.
 */
int32_t rm_blackhole_remnant_qnm_frequency_hz(const uint8_t* mode_key, size_t mode_key_len, double mass_final_msun, double spin_final, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::qnm_frequency_hz_with` with the settings block of the caller. The mode is a
 * calibration set by its key; a wrong key gives the status of an unknown set. The result goes to `out`;
 * after an error `out` is unchanged. The units are in the argument names.
 */
int32_t rm_blackhole_remnant_qnm_frequency_hz_with(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, double mass_final_msun, double spin_final, double* out, rm_blackhole_detail* detail);

/*
 * The call of `remnant::qnm_quality_factor`. The mode is a calibration set by its key; a wrong key gives
 * the status of an unknown set. The result goes to `out`; after an error `out` is unchanged.
 */
int32_t rm_blackhole_remnant_qnm_quality_factor(const uint8_t* mode_key, size_t mode_key_len, double spin_final, double* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::bondi_accretion_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, density, sound_speed, adiabatic_index.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::bondi_accretion_rate_msun_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, density, sound_speed, adiabatic_index. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::bondi_eigenvalue_u`: one measured number (value and standard deviation) for each
 * input, in this order: adiabatic_index.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_bondi_eigenvalue_u(rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::bondi_eigenvalue_propagate`: 1 values and 1 standard deviations, in this order:
 * adiabatic_index. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_bondi_eigenvalue_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::bondi_hoyle_lyttleton_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, density, sound_speed, relative_speed.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured relative_speed, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::bondi_hoyle_lyttleton_rate_msun_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, density, sound_speed, relative_speed. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::bondi_radius_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, sound_speed.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_bondi_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured sound_speed, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::bondi_radius_propagate`: 2 values and 2 standard deviations, in this order:
 * mass_msun, sound_speed. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_bondi_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::disc_viscous_time_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, radius_rg, viscosity_alpha, aspect_ratio.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_disc_viscous_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured radius_rg, rm_blackhole_measured viscosity_alpha, rm_blackhole_measured aspect_ratio, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::disc_viscous_time_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, radius_rg, viscosity_alpha, aspect_ratio. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_disc_viscous_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::eddington_accretion_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::eddington_accretion_rate_msun_yr_propagate`: 1 values and 1 standard deviations, in this order:
 * mass_msun. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::eddington_luminosity_erg_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::eddington_luminosity_erg_s_propagate`: 1 values and 1 standard deviations, in this order:
 * mass_msun. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::thin_disc_flux_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_thin_disc_flux_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_measured radius_rg, rm_blackhole_measured inner_radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::thin_disc_flux_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_thin_disc_flux_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::thin_disc_temperature_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_thin_disc_temperature_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_measured radius_rg, rm_blackhole_measured inner_radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::thin_disc_temperature_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_thin_disc_temperature_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `accretion::toomre_q_gas_u`: one measured number (value and standard deviation) for each
 * input, in this order: sound_speed, epicyclic_frequency, surface_density.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_accretion_toomre_q_gas_u(const rm_blackhole_settings* settings, rm_blackhole_measured sound_speed, rm_blackhole_measured epicyclic_frequency, rm_blackhole_measured surface_density, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `accretion::toomre_q_gas_propagate`: 3 values and 3 standard deviations, in this order:
 * sound_speed, epicyclic_frequency, surface_density. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_accretion_toomre_q_gas_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `binary::chirp_mass_msun_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass1_msun, mass2_msun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_binary_chirp_mass_msun_u(rm_blackhole_measured mass1_msun, rm_blackhole_measured mass2_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `binary::chirp_mass_msun_propagate`: 2 values and 2 standard deviations, in this order:
 * mass1_msun, mass2_msun. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_binary_chirp_mass_msun_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `binary::eccentricity_enhancement_u`: one measured number (value and standard deviation) for each
 * input, in this order: eccentricity.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_binary_eccentricity_enhancement_u(rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `binary::eccentricity_enhancement_propagate`: 1 values and 1 standard deviations, in this order:
 * eccentricity. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_binary_eccentricity_enhancement_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `binary::merger_time_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_binary_merger_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass1_msun, rm_blackhole_measured mass2_msun, rm_blackhole_measured semi_major_axis_pc, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `binary::merger_time_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_binary_merger_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `binary::stellar_hardening_time_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_binary_stellar_hardening_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured semi_major_axis_pc, rm_blackhole_measured stellar_density_msun_pc3, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured hardening_rate, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `binary::stellar_hardening_time_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_binary_stellar_hardening_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `gw::background_characteristic_strain_u`: one measured number (value and standard deviation) for each
 * input, in this order: frequency_hz, amplitude, reference_frequency_hz, spectral_exponent.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_gw_background_characteristic_strain_u(rm_blackhole_measured frequency_hz, rm_blackhole_measured amplitude, rm_blackhole_measured reference_frequency_hz, rm_blackhole_measured spectral_exponent, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `gw::background_characteristic_strain_propagate`: 4 values and 4 standard deviations, in this order:
 * frequency_hz, amplitude, reference_frequency_hz, spectral_exponent. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_gw_background_characteristic_strain_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `gw::gw_frequency_hz_u`: one measured number (value and standard deviation) for each
 * input, in this order: orbital_period_yr, redshift.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_gw_gw_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured orbital_period_yr, rm_blackhole_measured redshift, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `gw::gw_frequency_hz_propagate`: 2 values and 2 standard deviations, in this order:
 * orbital_period_yr, redshift. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_gw_gw_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `gw::hellings_downs_u`: one measured number (value and standard deviation) for each
 * input, in this order: separation_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_gw_hellings_downs_u(rm_blackhole_measured separation_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `gw::hellings_downs_propagate`: 1 values and 1 standard deviations, in this order:
 * separation_rad. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_gw_hellings_downs_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `gw::strain_amplitude_face_on_u`: one measured number (value and standard deviation) for each
 * input, in this order: chirp_mass_msun, gw_frequency_hz, distance_mpc.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_gw_strain_amplitude_face_on_u(const rm_blackhole_settings* settings, rm_blackhole_measured chirp_mass_msun, rm_blackhole_measured gw_frequency_hz, rm_blackhole_measured distance_mpc, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `gw::strain_amplitude_face_on_propagate`: 3 values and 3 standard deviations, in this order:
 * chirp_mass_msun, gw_frequency_hz, distance_mpc. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_gw_strain_amplitude_face_on_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::gravitational_radius_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_gravitational_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::gravitational_radius_propagate`: 1 values and 1 standard deviations, in this order:
 * mass_msun. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_gravitational_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::horizon_radius_rg_u`: one measured number (value and standard deviation) for each
 * input, in this order: spin.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_horizon_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::horizon_radius_rg_propagate`: 1 values and 1 standard deviations, in this order:
 * spin. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_horizon_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::isco_efficiency_u`: one measured number (value and standard deviation) for each
 * input, in this order: spin.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_isco_efficiency_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::isco_efficiency_propagate`: 1 values and 1 standard deviations, in this order:
 * spin. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_isco_efficiency_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::isco_radius_rg_u`: one measured number (value and standard deviation) for each
 * input, in this order: spin.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_isco_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::isco_radius_rg_propagate`: 1 values and 1 standard deviations, in this order:
 * spin. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_isco_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::orbit_specific_energy_u`: one measured number (value and standard deviation) for each
 * input, in this order: spin, radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_orbit_specific_energy_u(rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::orbit_specific_energy_propagate`: 2 values and 2 standard deviations, in this order:
 * spin, radius_rg. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_orbit_specific_energy_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::orbital_frequency_hz_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, spin, radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_orbital_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::orbital_frequency_hz_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, spin, radius_rg. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_orbital_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::photon_orbit_radius_rg_u`: one measured number (value and standard deviation) for each
 * input, in this order: spin.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_photon_orbit_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::photon_orbit_radius_rg_propagate`: 1 values and 1 standard deviations, in this order:
 * spin. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_photon_orbit_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::radial_epicyclic_frequency_hz_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, spin, radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::radial_epicyclic_frequency_hz_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, spin, radius_rg. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::spin_from_isco_efficiency_u`: one measured number (value and standard deviation) for each
 * input, in this order: efficiency.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_spin_from_isco_efficiency_u(rm_blackhole_measured efficiency, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::spin_from_isco_efficiency_propagate`: 1 values and 1 standard deviations, in this order:
 * efficiency. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_spin_from_isco_efficiency_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `kerr::vertical_epicyclic_frequency_hz_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, spin, radius_rg.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `kerr::vertical_epicyclic_frequency_hz_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, spin, radius_rg. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::eccentric_anomaly_rad_u`: one measured number (value and standard deviation) for each
 * input, in this order: mean_anomaly_rad, eccentricity.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_eccentric_anomaly_rad_u(rm_blackhole_measured mean_anomaly_rad, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::eccentric_anomaly_rad_propagate`: 2 values and 2 standard deviations, in this order:
 * mean_anomaly_rad, eccentricity. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_eccentric_anomaly_rad_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::orbital_period_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, semi_major_axis_au.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_orbital_period_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::orbital_period_yr_propagate`: 2 values and 2 standard deviations, in this order:
 * mass_msun, semi_major_axis_au. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_orbital_period_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::radial_velocity_km_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_radial_velocity_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::radial_velocity_km_s_propagate`: 6 values and 6 standard deviations, in this order:
 * mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad. `correlation` is a matrix of 6 by 6 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 6 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_radial_velocity_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::relativistic_redshift_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_relativistic_redshift_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::relativistic_redshift_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_relativistic_redshift_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::roemer_delay_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_roemer_delay_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::roemer_delay_s_propagate`: 5 values and 5 standard deviations, in this order:
 * semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad. `correlation` is a matrix of 5 by 5 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 5 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_roemer_delay_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::schwarzschild_precession_rad_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, semi_major_axis_au, eccentricity.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_schwarzschild_precession_rad_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::schwarzschild_precession_rad_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, semi_major_axis_au, eccentricity. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_schwarzschild_precession_rad_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::shapiro_delay_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_shapiro_delay_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::shapiro_delay_s_propagate`: 5 values and 5 standard deviations, in this order:
 * mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad. `correlation` is a matrix of 5 by 5 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 5 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_shapiro_delay_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::sky_offset_east_arcsec_u`: one measured number (value and standard deviation) for each
 * input, in this order: semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_sky_offset_east_arcsec_u(rm_blackhole_measured semi_major_axis_arcsec, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured node_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::sky_offset_east_arcsec_propagate`: 6 values and 6 standard deviations, in this order:
 * semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad. `correlation` is a matrix of 6 by 6 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 6 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_sky_offset_east_arcsec_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::sky_offset_north_arcsec_u`: one measured number (value and standard deviation) for each
 * input, in this order: semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_sky_offset_north_arcsec_u(rm_blackhole_measured semi_major_axis_arcsec, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured node_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::sky_offset_north_arcsec_propagate`: 6 values and 6 standard deviations, in this order:
 * semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad. `correlation` is a matrix of 6 by 6 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 6 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_sky_offset_north_arcsec_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `orbit::true_anomaly_rad_u`: one measured number (value and standard deviation) for each
 * input, in this order: eccentric_anomaly_rad, eccentricity.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_orbit_true_anomaly_rad_u(rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `orbit::true_anomaly_rad_propagate`: 2 values and 2 standard deviations, in this order:
 * eccentric_anomaly_rad, eccentricity. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_orbit_true_anomaly_rad_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::final_mass_fraction_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_ratio, spin1_parallel, spin2_parallel.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_remnant_final_mass_fraction_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1_parallel, rm_blackhole_measured spin2_parallel, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::final_mass_fraction_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_ratio, spin1_parallel, spin2_parallel. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_remnant_final_mass_fraction_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::final_spin_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_remnant_final_spin_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1, rm_blackhole_measured spin2, rm_blackhole_measured tilt1_rad, rm_blackhole_measured tilt2_rad, rm_blackhole_measured delta_phi_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::final_spin_propagate`: 6 values and 6 standard deviations, in this order:
 * mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad. `correlation` is a matrix of 6 by 6 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 6 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_remnant_final_spin_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::final_spin_aligned_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_ratio, spin1_parallel, spin2_parallel.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_remnant_final_spin_aligned_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1_parallel, rm_blackhole_measured spin2_parallel, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::final_spin_aligned_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_ratio, spin1_parallel, spin2_parallel. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_remnant_final_spin_aligned_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::recoil_speed_km_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_remnant_recoil_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1, rm_blackhole_measured spin2, rm_blackhole_measured tilt1_rad, rm_blackhole_measured tilt2_rad, rm_blackhole_measured delta_phi_rad, rm_blackhole_measured phase_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::recoil_speed_km_s_propagate`: 7 values and 7 standard deviations, in this order:
 * mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad. `correlation` is a matrix of 7 by 7 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 7 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_remnant_recoil_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `subgrid::black_hole_growth_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: accretion_rate_msun_yr.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `subgrid::black_hole_growth_rate_msun_yr_propagate`: 1 values and 1 standard deviations, in this order:
 * accretion_rate_msun_yr. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `subgrid::capped_bondi_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, density, sound_speed, relative_speed, boost_factor.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured relative_speed, rm_blackhole_measured boost_factor, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `subgrid::capped_bondi_rate_msun_yr_propagate`: 5 values and 5 standard deviations, in this order:
 * mass_msun, density, sound_speed, relative_speed, boost_factor. `correlation` is a matrix of 5 by 5 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 5 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `subgrid::density_boost_factor_u`: one measured number (value and standard deviation) for each
 * input, in this order: hydrogen_density_cm3.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_subgrid_density_boost_factor_u(const rm_blackhole_settings* settings, rm_blackhole_measured hydrogen_density_cm3, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `subgrid::density_boost_factor_propagate`: 1 values and 1 standard deviations, in this order:
 * hydrogen_density_cm3. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_subgrid_density_boost_factor_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `subgrid::rotation_limited_accretion_factor_u`: one measured number (value and standard deviation) for each
 * input, in this order: sound_speed, rotation_speed, viscosity_parameter.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_u(rm_blackhole_measured sound_speed, rm_blackhole_measured rotation_speed, rm_blackhole_measured viscosity_parameter, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `subgrid::rotation_limited_accretion_factor_propagate`: 3 values and 3 standard deviations, in this order:
 * sound_speed, rotation_speed, viscosity_parameter. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `subgrid::thermal_feedback_power_erg_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: accretion_rate_msun_yr.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `subgrid::thermal_feedback_power_erg_s_propagate`: 1 values and 1 standard deviations, in this order:
 * accretion_rate_msun_yr. `correlation` is a matrix of 1 by 1 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 1 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::debris_energy_spread_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_debris_energy_spread_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::debris_energy_spread_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_debris_energy_spread_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::fallback_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: time_yr, mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured time_yr, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::fallback_rate_msun_yr_propagate`: 4 values and 4 standard deviations, in this order:
 * time_yr, mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_fallback_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::fallback_time_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_fallback_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::fallback_time_yr_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_fallback_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::hills_mass_msun_u`: one measured number (value and standard deviation) for each
 * input, in this order: star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_hills_mass_msun_u(const rm_blackhole_settings* settings, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::hills_mass_msun_propagate`: 2 values and 2 standard deviations, in this order:
 * star_mass_msun, star_radius_rsun. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_hills_mass_msun_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::peak_fallback_eddington_ratio_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::peak_fallback_eddington_ratio_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::peak_fallback_rate_msun_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::peak_fallback_rate_msun_yr_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::penetration_factor_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_penetration_factor_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_measured pericentre_radius, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::penetration_factor_propagate`: 4 values and 4 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_penetration_factor_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::super_eddington_end_time_yr_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_super_eddington_end_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::super_eddington_end_time_yr_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_super_eddington_end_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::tidal_radius_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_tidal_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::tidal_radius_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_tidal_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `tde::tidal_radius_rg_u`: one measured number (value and standard deviation) for each
 * input, in this order: mass_msun, star_mass_msun, star_radius_rsun.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_tde_tidal_radius_rg_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `tde::tidal_radius_rg_propagate`: 3 values and 3 standard deviations, in this order:
 * mass_msun, star_mass_msun, star_radius_rsun. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_tde_tidal_radius_rg_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `winds::energy_driven_outflow_speed_km_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured eddington_ratio, rm_blackhole_measured gas_fraction_ratio, rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `winds::energy_driven_outflow_speed_km_s_propagate`: 4 values and 4 standard deviations, in this order:
 * velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index. `correlation` is a matrix of 4 by 4 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 4 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `winds::energy_driven_shell_speed_km_s_u`: one measured number (value and standard deviation) for each
 * input, in this order: velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured eddington_ratio, rm_blackhole_measured gas_fraction_ratio, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `winds::energy_driven_shell_speed_km_s_propagate`: 3 values and 3 standard deviations, in this order:
 * velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio. `correlation` is a matrix of 3 by 3 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 3 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `winds::momentum_driven_critical_mass_msun_u`: one measured number (value and standard deviation) for each
 * input, in this order: velocity_dispersion_km_s, gas_fraction.
 * The value, the standard deviation and the warning (a field, never an error) go to `out`;
 * after an error `out` is unchanged. A standard deviation that is negative, infinite or NaN gives
 * RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV with the name of the input in the detail. An output that is
 * not available gives RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE with the reason in the detail.
 */
int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured gas_fraction, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `winds::momentum_driven_critical_mass_msun_propagate`: 2 values and 2 standard deviations, in this order:
 * velocity_dispersion_km_s, gas_fraction. `correlation` is a matrix of 2 by 2 doubles, row by row, or null for none.
 * The gradient (the partial derivative for each input, 2 doubles) goes to the caller buffer
 * `gradient`. The value, the standard deviation and the warning go to `out`. After an error
 * `out` and `gradient` are unchanged. The errors are those of the `_u` form, and a correlation
 * matrix that is refused gives RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION.
 */
int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::qnm_frequency_hz` with the settings block of the caller. The mode is a
 * calibration set by its key (a text: pointer and length). The result goes to `out`; after an error `out`
 * is unchanged.
 */
int32_t rm_blackhole_remnant_qnm_frequency_hz_u(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, rm_blackhole_measured mass_final_msun, rm_blackhole_measured spin_final, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::qnm_frequency_hz`: two values, two standard deviations, an optional
 * 2 by 2 correlation matrix (row by row, null for none) and a buffer of 2 doubles for the gradient.
 */
int32_t rm_blackhole_remnant_qnm_frequency_hz_propagate(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_u` form of `remnant::qnm_quality_factor` (the mode is a calibration set by its key).
 */
int32_t rm_blackhole_remnant_qnm_quality_factor_u(const uint8_t* mode_key, size_t mode_key_len, rm_blackhole_measured spin_final, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The `_propagate` form of `remnant::qnm_quality_factor`: one value, one standard deviation, an optional
 * 1 by 1 correlation matrix (null for none) and a buffer of 1 double for the gradient.
 */
int32_t rm_blackhole_remnant_qnm_quality_factor_propagate(const uint8_t* mode_key, size_t mode_key_len, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

/*
 * The batch call of `kerr::horizon_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_horizon_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `kerr::isco_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_isco_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `kerr::photon_orbit_radius_rg` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_photon_orbit_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `kerr::isco_efficiency` for `len` values of `spin`. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_isco_efficiency(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `kerr::orbital_frequency_hz_with` for `len` rows of `mass_msun`, `spin` and `radius_rg`,
 * with the settings block of the caller. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_orbital_frequency_hz_with(const rm_blackhole_settings* settings, const double* mass_msun, const double* spin, const double* radius_rg, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `gw::gw_frequency_hz_with` for `len` rows of `orbital_period_yr` and `redshift`,
 * with the settings block of the caller. Results go to `out` (`out_len` must equal `len`).
 * An invalid element gets NaN and the first one gives its status, with its index in `detail->start`.
 */
int32_t rm_blackhole_batch_gw_frequency_hz_with(const rm_blackhole_settings* settings, const double* orbital_period_yr, const double* redshift, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

/*
 * The batch call of `gw::strain_amplitude_face_on_with` for `len` rows of `chirp_mass_msun`,
 * `gw_frequency_hz` and `distance_mpc`, with the settings block of the caller. Results go to `out`
 * (`out_len` must equal `len`). An invalid element gets NaN and the first one gives its status, with its
 * index in `detail->start`.
 */
int32_t rm_blackhole_batch_strain_amplitude_face_on_with(const rm_blackhole_settings* settings, const double* chirp_mass_msun, const double* gw_frequency_hz, const double* distance_mpc, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

#ifdef __cplusplus
}
#endif

#endif
