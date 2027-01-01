/* Written by tools/gen_php.py from capi/include/ricemath_blackhole.h. DO NOT EDIT. */

typedef struct rm_blackhole_settings rm_blackhole_settings;

typedef struct rm_blackhole_measured {

    double value;

    double std_dev;
} rm_blackhole_measured;

typedef struct rm_blackhole_uncertain {

    double value;

    double std_dev;

    int32_t warning_kind;

    const uint8_t* warning_input;

    size_t warning_input_len;
} rm_blackhole_uncertain;

typedef struct rm_blackhole_budget {

    double value;

    double from_inputs;

    double from_settings;

    double scatter;

    double total;

    int32_t warning_kind;

    const uint8_t* warning_input;

    size_t warning_input_len;
} rm_blackhole_budget;

typedef struct rm_blackhole_detail {

    int32_t kind;

    const uint8_t* argument;

    size_t argument_len;

    const uint8_t* reason;

    size_t reason_len;

    uint32_t line;

    uint32_t start;

    uint32_t end;
} rm_blackhole_detail;

typedef struct rm_blackhole_info {

    const uint8_t* key;

    size_t key_len;

    const uint8_t* unit;

    size_t unit_len;

    const uint8_t* citation;

    size_t citation_len;

    const uint8_t* locator;

    size_t locator_len;

    const uint8_t* text;

    size_t text_len;

    int32_t exact;
} rm_blackhole_info;

typedef struct rm_ratio {

    int64_t num;

    int64_t den;
} rm_ratio;

int32_t rm_blackhole_settings_size(size_t* out);

int32_t rm_blackhole_settings_align(size_t* out);

int32_t rm_blackhole_settings_default(rm_blackhole_settings* settings, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_get(const rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, rm_blackhole_measured* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_set(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, double value, double std_dev, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_set_fraction(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, int64_t num, int64_t den, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_set_named(rm_blackhole_settings* settings, const uint8_t* key, size_t key_len, const uint8_t* set_key, size_t set_key_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_apply_yaml(rm_blackhole_settings* settings, const uint8_t* text_ptr, size_t text_len, size_t* applied, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_apply_env_text(rm_blackhole_settings* settings, const uint8_t* text_ptr, size_t text_len, size_t* applied, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_apply_env_var(rm_blackhole_settings* settings, const uint8_t* name, size_t name_len, const uint8_t* value, size_t value_len, int32_t* used, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_yaml(const rm_blackhole_settings* settings, uint8_t* buf, size_t cap, size_t* needed, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_fingerprint(const rm_blackhole_settings* settings, uint64_t* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_validate(const rm_blackhole_settings* settings, rm_blackhole_detail* detail);

int32_t rm_blackhole_settings_info_count(size_t* out);

int32_t rm_blackhole_settings_info(size_t index, rm_blackhole_info* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius(double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg(double spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy(double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency(double spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with(const rm_blackhole_settings* settings, double mass_msun, double spin, double radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency(double efficiency, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s(double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr(double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_with(const rm_blackhole_settings* settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_with(const rm_blackhole_settings* settings, double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr(double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas(double sound_speed, double epicyclic_frequency, double surface_density, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_with(const rm_blackhole_settings* settings, double sound_speed, double epicyclic_frequency, double surface_density, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius(double mass_msun, double sound_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_with(const rm_blackhole_settings* settings, double mass_msun, double sound_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue(double adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr(double mass_msun, double density, double sound_speed, double adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double relative_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun(double velocity_dispersion_km_s, double gas_fraction, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double gas_fraction, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_with(const rm_blackhole_settings* settings, double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor(double sound_speed, double rotation_speed, double viscosity_parameter, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor(double hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_with(const rm_blackhole_settings* settings, double hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s(double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_with(const rm_blackhole_settings* settings, double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr(double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with(const rm_blackhole_settings* settings, double accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor(double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun(double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_with(const rm_blackhole_settings* settings, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr(double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_with(const rm_blackhole_settings* settings, double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_with(const rm_blackhole_settings* settings, double mass_msun, double star_mass_msun, double star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun(double mass1_msun, double mass2_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement(double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr(double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_with(const rm_blackhole_settings* settings, double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr(double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_with(const rm_blackhole_settings* settings, double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz(double orbital_period_yr, double redshift, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_with(const rm_blackhole_settings* settings, double orbital_period_yr, double redshift, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on(double chirp_mass_msun, double gw_frequency_hz, double distance_mpc, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_with(const rm_blackhole_settings* settings, double chirp_mass_msun, double gw_frequency_hz, double distance_mpc, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain(double frequency_hz, double amplitude, double reference_frequency_hz, double spectral_exponent, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs(double separation_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned(double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction(double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1_parallel, double spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_with(const rm_blackhole_settings* settings, double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr(double mass_msun, double semi_major_axis_au, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad(double mean_anomaly_rad, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad(double eccentric_anomaly_rad, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s(double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad(double mass_msun, double semi_major_axis_au, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift(double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_with(const rm_blackhole_settings* settings, double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s(double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_with(const rm_blackhole_settings* settings, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s(double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_with(const rm_blackhole_settings* settings, double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz(const uint8_t* mode_key, size_t mode_key_len, double mass_final_msun, double spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_with(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, double mass_final_msun, double spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor(const uint8_t* mode_key, size_t mode_key_len, double spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue_u(rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured relative_speed, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured sound_speed, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured radius_rg, rm_blackhole_measured viscosity_alpha, rm_blackhole_measured aspect_ratio, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_measured radius_rg, rm_blackhole_measured inner_radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_measured radius_rg, rm_blackhole_measured inner_radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_u(const rm_blackhole_settings* settings, rm_blackhole_measured sound_speed, rm_blackhole_measured epicyclic_frequency, rm_blackhole_measured surface_density, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun_u(rm_blackhole_measured mass1_msun, rm_blackhole_measured mass2_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement_u(rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass1_msun, rm_blackhole_measured mass2_msun, rm_blackhole_measured semi_major_axis_pc, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured semi_major_axis_pc, rm_blackhole_measured stellar_density_msun_pc3, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured hardening_rate, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain_u(rm_blackhole_measured frequency_hz, rm_blackhole_measured amplitude, rm_blackhole_measured reference_frequency_hz, rm_blackhole_measured spectral_exponent, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured orbital_period_yr, rm_blackhole_measured redshift, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs_u(rm_blackhole_measured separation_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_u(const rm_blackhole_settings* settings, rm_blackhole_measured chirp_mass_msun, rm_blackhole_measured gw_frequency_hz, rm_blackhole_measured distance_mpc, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy_u(rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg_u(rm_blackhole_measured spin, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency_u(rm_blackhole_measured efficiency, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured spin, rm_blackhole_measured radius_rg, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad_u(rm_blackhole_measured mean_anomaly_rad, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured semi_major_axis_au, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec_u(rm_blackhole_measured semi_major_axis_arcsec, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured node_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec_u(rm_blackhole_measured semi_major_axis_arcsec, rm_blackhole_measured eccentricity, rm_blackhole_measured inclination_rad, rm_blackhole_measured node_rad, rm_blackhole_measured pericentre_rad, rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad_u(rm_blackhole_measured eccentric_anomaly_rad, rm_blackhole_measured eccentricity, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1_parallel, rm_blackhole_measured spin2_parallel, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1, rm_blackhole_measured spin2, rm_blackhole_measured tilt1_rad, rm_blackhole_measured tilt2_rad, rm_blackhole_measured delta_phi_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1_parallel, rm_blackhole_measured spin2_parallel, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_ratio, rm_blackhole_measured spin1, rm_blackhole_measured spin2, rm_blackhole_measured tilt1_rad, rm_blackhole_measured tilt2_rad, rm_blackhole_measured delta_phi_rad, rm_blackhole_measured phase_rad, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured density, rm_blackhole_measured sound_speed, rm_blackhole_measured relative_speed, rm_blackhole_measured boost_factor, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_u(const rm_blackhole_settings* settings, rm_blackhole_measured hydrogen_density_cm3, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_u(rm_blackhole_measured sound_speed, rm_blackhole_measured rotation_speed, rm_blackhole_measured viscosity_parameter, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate(const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured accretion_rate_msun_yr, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured time_yr, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_u(const rm_blackhole_settings* settings, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_measured pericentre_radius, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_u(const rm_blackhole_settings* settings, rm_blackhole_measured mass_msun, rm_blackhole_measured star_mass_msun, rm_blackhole_measured star_radius_rsun, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured eddington_ratio, rm_blackhole_measured gas_fraction_ratio, rm_blackhole_measured adiabatic_index, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured eddington_ratio, rm_blackhole_measured gas_fraction_ratio, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_u(const rm_blackhole_settings* settings, rm_blackhole_measured velocity_dispersion_km_s, rm_blackhole_measured gas_fraction, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate(const rm_blackhole_settings* settings, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_u(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, rm_blackhole_measured mass_final_msun, rm_blackhole_measured spin_final, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_propagate(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor_u(const uint8_t* mode_key, size_t mode_key_len, rm_blackhole_measured spin_final, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor_propagate(const uint8_t* mode_key, size_t mode_key_len, const double* values, const double* std_devs, const double* correlation, double* gradient, rm_blackhole_uncertain* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_horizon_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_isco_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_photon_orbit_radius_rg(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_isco_efficiency(const double* spin, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_orbital_frequency_hz_with(const rm_blackhole_settings* settings, const double* mass_msun, const double* spin, const double* radius_rg, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_gw_frequency_hz_with(const rm_blackhole_settings* settings, const double* orbital_period_yr, const double* redshift, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_batch_strain_amplitude_face_on_with(const rm_blackhole_settings* settings, const double* chirp_mass_msun, const double* gw_frequency_hz, const double* distance_mpc, size_t len, double* out, size_t out_len, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_f32(float mass_msun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_ratio(rm_ratio mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_luminosity_erg_s_i64(int64_t mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_f32(float mass_msun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_ratio(rm_ratio mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_eddington_accretion_rate_msun_yr_i64(int64_t mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_f32(float mass_msun, float accretion_rate_msun_yr, float radius_rg, float inner_radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_ratio(rm_ratio mass_msun, rm_ratio accretion_rate_msun_yr, rm_ratio radius_rg, rm_ratio inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_flux_i64(int64_t mass_msun, int64_t accretion_rate_msun_yr, int64_t radius_rg, int64_t inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_f32(float mass_msun, float accretion_rate_msun_yr, float radius_rg, float inner_radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_ratio(rm_ratio mass_msun, rm_ratio accretion_rate_msun_yr, rm_ratio radius_rg, rm_ratio inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_thin_disc_temperature_i64(int64_t mass_msun, int64_t accretion_rate_msun_yr, int64_t radius_rg, int64_t inner_radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_f32(float mass_msun, float radius_rg, float viscosity_alpha, float aspect_ratio, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_ratio(rm_ratio mass_msun, rm_ratio radius_rg, rm_ratio viscosity_alpha, rm_ratio aspect_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_disc_viscous_time_yr_i64(int64_t mass_msun, int64_t radius_rg, int64_t viscosity_alpha, int64_t aspect_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_f32(float sound_speed, float epicyclic_frequency, float surface_density, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_ratio(rm_ratio sound_speed, rm_ratio epicyclic_frequency, rm_ratio surface_density, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_toomre_q_gas_i64(int64_t sound_speed, int64_t epicyclic_frequency, int64_t surface_density, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_f32(float mass_msun, float sound_speed, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_ratio(rm_ratio mass_msun, rm_ratio sound_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_radius_i64(int64_t mass_msun, int64_t sound_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue_f32(float adiabatic_index, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue_ratio(rm_ratio adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_eigenvalue_i64(int64_t adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_f32(float mass_msun, float density, float sound_speed, float adiabatic_index, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_ratio(rm_ratio mass_msun, rm_ratio density, rm_ratio sound_speed, rm_ratio adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_accretion_rate_msun_yr_i64(int64_t mass_msun, int64_t density, int64_t sound_speed, int64_t adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32(float mass_msun, float density, float sound_speed, float relative_speed, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio(rm_ratio mass_msun, rm_ratio density, rm_ratio sound_speed, rm_ratio relative_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64(int64_t mass_msun, int64_t density, int64_t sound_speed, int64_t relative_speed, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun_f32(float mass1_msun, float mass2_msun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun_ratio(rm_ratio mass1_msun, rm_ratio mass2_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_chirp_mass_msun_i64(int64_t mass1_msun, int64_t mass2_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement_f32(float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement_ratio(rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_eccentricity_enhancement_i64(int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_f32(float mass1_msun, float mass2_msun, float semi_major_axis_pc, float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_ratio(rm_ratio mass1_msun, rm_ratio mass2_msun, rm_ratio semi_major_axis_pc, rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_i64(int64_t mass1_msun, int64_t mass2_msun, int64_t semi_major_axis_pc, int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_with_f32(const rm_blackhole_settings* settings, float mass1_msun, float mass2_msun, float semi_major_axis_pc, float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass1_msun, rm_ratio mass2_msun, rm_ratio semi_major_axis_pc, rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_merger_time_yr_with_i64(const rm_blackhole_settings* settings, int64_t mass1_msun, int64_t mass2_msun, int64_t semi_major_axis_pc, int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_f32(float semi_major_axis_pc, float stellar_density_msun_pc3, float velocity_dispersion_km_s, float hardening_rate, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_ratio(rm_ratio semi_major_axis_pc, rm_ratio stellar_density_msun_pc3, rm_ratio velocity_dispersion_km_s, rm_ratio hardening_rate, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_binary_stellar_hardening_time_yr_i64(int64_t semi_major_axis_pc, int64_t stellar_density_msun_pc3, int64_t velocity_dispersion_km_s, int64_t hardening_rate, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_f32(float orbital_period_yr, float redshift, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_ratio(rm_ratio orbital_period_yr, rm_ratio redshift, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_gw_frequency_hz_i64(int64_t orbital_period_yr, int64_t redshift, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_f32(float chirp_mass_msun, float gw_frequency_hz, float distance_mpc, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_ratio(rm_ratio chirp_mass_msun, rm_ratio gw_frequency_hz, rm_ratio distance_mpc, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_strain_amplitude_face_on_i64(int64_t chirp_mass_msun, int64_t gw_frequency_hz, int64_t distance_mpc, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain_f32(float frequency_hz, float amplitude, float reference_frequency_hz, float spectral_exponent, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain_ratio(rm_ratio frequency_hz, rm_ratio amplitude, rm_ratio reference_frequency_hz, rm_ratio spectral_exponent, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_background_characteristic_strain_i64(int64_t frequency_hz, int64_t amplitude, int64_t reference_frequency_hz, int64_t spectral_exponent, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs_f32(float separation_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs_ratio(rm_ratio separation_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_gw_hellings_downs_i64(int64_t separation_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_f32(float mass_msun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_ratio(rm_ratio mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_i64(int64_t mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_with_f32(const rm_blackhole_settings* settings, float mass_msun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_gravitational_radius_with_i64(const rm_blackhole_settings* settings, int64_t mass_msun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg_f32(float spin, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg_ratio(rm_ratio spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_horizon_radius_rg_i64(int64_t spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg_f32(float spin, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg_ratio(rm_ratio spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_radius_rg_i64(int64_t spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg_f32(float spin, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg_ratio(rm_ratio spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_photon_orbit_radius_rg_i64(int64_t spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy_f32(float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy_ratio(rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbit_specific_energy_i64(int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency_f32(float spin, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency_ratio(rm_ratio spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_isco_efficiency_i64(int64_t spin, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_f32(float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_ratio(rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_i64(int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_with_f32(const rm_blackhole_settings* settings, float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_orbital_frequency_hz_with_i64(const rm_blackhole_settings* settings, int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_f32(float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_ratio(rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_i64(int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_f32(const rm_blackhole_settings* settings, float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_i64(const rm_blackhole_settings* settings, int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_f32(float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_ratio(rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_i64(int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_f32(const rm_blackhole_settings* settings, float mass_msun, float spin, float radius_rg, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_msun, rm_ratio spin, rm_ratio radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_i64(const rm_blackhole_settings* settings, int64_t mass_msun, int64_t spin, int64_t radius_rg, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency_f32(float efficiency, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency_ratio(rm_ratio efficiency, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_kerr_spin_from_isco_efficiency_i64(int64_t efficiency, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_f32(float mass_msun, float semi_major_axis_au, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_ratio(rm_ratio mass_msun, rm_ratio semi_major_axis_au, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_orbital_period_yr_i64(int64_t mass_msun, int64_t semi_major_axis_au, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad_f32(float mean_anomaly_rad, float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad_ratio(rm_ratio mean_anomaly_rad, rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_eccentric_anomaly_rad_i64(int64_t mean_anomaly_rad, int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad_f32(float eccentric_anomaly_rad, float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad_ratio(rm_ratio eccentric_anomaly_rad, rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_true_anomaly_rad_i64(int64_t eccentric_anomaly_rad, int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec_f32(float semi_major_axis_arcsec, float eccentricity, float inclination_rad, float node_rad, float pericentre_rad, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec_ratio(rm_ratio semi_major_axis_arcsec, rm_ratio eccentricity, rm_ratio inclination_rad, rm_ratio node_rad, rm_ratio pericentre_rad, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_north_arcsec_i64(int64_t semi_major_axis_arcsec, int64_t eccentricity, int64_t inclination_rad, int64_t node_rad, int64_t pericentre_rad, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec_f32(float semi_major_axis_arcsec, float eccentricity, float inclination_rad, float node_rad, float pericentre_rad, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec_ratio(rm_ratio semi_major_axis_arcsec, rm_ratio eccentricity, rm_ratio inclination_rad, rm_ratio node_rad, rm_ratio pericentre_rad, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_sky_offset_east_arcsec_i64(int64_t semi_major_axis_arcsec, int64_t eccentricity, int64_t inclination_rad, int64_t node_rad, int64_t pericentre_rad, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_f32(float mass_msun, float semi_major_axis_au, float eccentricity, float inclination_rad, float pericentre_rad, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_ratio(rm_ratio mass_msun, rm_ratio semi_major_axis_au, rm_ratio eccentricity, rm_ratio inclination_rad, rm_ratio pericentre_rad, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_radial_velocity_km_s_i64(int64_t mass_msun, int64_t semi_major_axis_au, int64_t eccentricity, int64_t inclination_rad, int64_t pericentre_rad, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_f32(float mass_msun, float semi_major_axis_au, float eccentricity, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_ratio(rm_ratio mass_msun, rm_ratio semi_major_axis_au, rm_ratio eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_schwarzschild_precession_rad_i64(int64_t mass_msun, int64_t semi_major_axis_au, int64_t eccentricity, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_f32(float mass_msun, float semi_major_axis_au, float eccentricity, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_ratio(rm_ratio mass_msun, rm_ratio semi_major_axis_au, rm_ratio eccentricity, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_relativistic_redshift_i64(int64_t mass_msun, int64_t semi_major_axis_au, int64_t eccentricity, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_f32(float semi_major_axis_au, float eccentricity, float inclination_rad, float pericentre_rad, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_ratio(rm_ratio semi_major_axis_au, rm_ratio eccentricity, rm_ratio inclination_rad, rm_ratio pericentre_rad, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_roemer_delay_s_i64(int64_t semi_major_axis_au, int64_t eccentricity, int64_t inclination_rad, int64_t pericentre_rad, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_f32(float mass_msun, float eccentricity, float inclination_rad, float pericentre_rad, float eccentric_anomaly_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_ratio(rm_ratio mass_msun, rm_ratio eccentricity, rm_ratio inclination_rad, rm_ratio pericentre_rad, rm_ratio eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_orbit_shapiro_delay_s_i64(int64_t mass_msun, int64_t eccentricity, int64_t inclination_rad, int64_t pericentre_rad, int64_t eccentric_anomaly_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_f32(float mass_ratio, float spin1_parallel, float spin2_parallel, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_ratio(rm_ratio mass_ratio, rm_ratio spin1_parallel, rm_ratio spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_i64(int64_t mass_ratio, int64_t spin1_parallel, int64_t spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_with_f32(const rm_blackhole_settings* settings, float mass_ratio, float spin1_parallel, float spin2_parallel, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_ratio, rm_ratio spin1_parallel, rm_ratio spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_aligned_with_i64(const rm_blackhole_settings* settings, int64_t mass_ratio, int64_t spin1_parallel, int64_t spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_f32(float mass_ratio, float spin1, float spin2, float tilt1_rad, float tilt2_rad, float delta_phi_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_ratio(rm_ratio mass_ratio, rm_ratio spin1, rm_ratio spin2, rm_ratio tilt1_rad, rm_ratio tilt2_rad, rm_ratio delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_i64(int64_t mass_ratio, int64_t spin1, int64_t spin2, int64_t tilt1_rad, int64_t tilt2_rad, int64_t delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_with_f32(const rm_blackhole_settings* settings, float mass_ratio, float spin1, float spin2, float tilt1_rad, float tilt2_rad, float delta_phi_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_ratio, rm_ratio spin1, rm_ratio spin2, rm_ratio tilt1_rad, rm_ratio tilt2_rad, rm_ratio delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_spin_with_i64(const rm_blackhole_settings* settings, int64_t mass_ratio, int64_t spin1, int64_t spin2, int64_t tilt1_rad, int64_t tilt2_rad, int64_t delta_phi_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_f32(float mass_ratio, float spin1_parallel, float spin2_parallel, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_ratio(rm_ratio mass_ratio, rm_ratio spin1_parallel, rm_ratio spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_i64(int64_t mass_ratio, int64_t spin1_parallel, int64_t spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_with_f32(const rm_blackhole_settings* settings, float mass_ratio, float spin1_parallel, float spin2_parallel, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_ratio, rm_ratio spin1_parallel, rm_ratio spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_final_mass_fraction_with_i64(const rm_blackhole_settings* settings, int64_t mass_ratio, int64_t spin1_parallel, int64_t spin2_parallel, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_f32(float mass_ratio, float spin1, float spin2, float tilt1_rad, float tilt2_rad, float delta_phi_rad, float phase_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_ratio(rm_ratio mass_ratio, rm_ratio spin1, rm_ratio spin2, rm_ratio tilt1_rad, rm_ratio tilt2_rad, rm_ratio delta_phi_rad, rm_ratio phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_i64(int64_t mass_ratio, int64_t spin1, int64_t spin2, int64_t tilt1_rad, int64_t tilt2_rad, int64_t delta_phi_rad, int64_t phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_with_f32(const rm_blackhole_settings* settings, float mass_ratio, float spin1, float spin2, float tilt1_rad, float tilt2_rad, float delta_phi_rad, float phase_rad, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_ratio, rm_ratio spin1, rm_ratio spin2, rm_ratio tilt1_rad, rm_ratio tilt2_rad, rm_ratio delta_phi_rad, rm_ratio phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_recoil_speed_km_s_with_i64(const rm_blackhole_settings* settings, int64_t mass_ratio, int64_t spin1, int64_t spin2, int64_t tilt1_rad, int64_t tilt2_rad, int64_t delta_phi_rad, int64_t phase_rad, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_f32(const uint8_t* mode_key, size_t mode_key_len, float mass_final_msun, float spin_final, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_ratio(const uint8_t* mode_key, size_t mode_key_len, rm_ratio mass_final_msun, rm_ratio spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_i64(const uint8_t* mode_key, size_t mode_key_len, int64_t mass_final_msun, int64_t spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_with_f32(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, float mass_final_msun, float spin_final, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_with_ratio(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, rm_ratio mass_final_msun, rm_ratio spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_frequency_hz_with_i64(const rm_blackhole_settings* settings, const uint8_t* mode_key, size_t mode_key_len, int64_t mass_final_msun, int64_t spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor_f32(const uint8_t* mode_key, size_t mode_key_len, float spin_final, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor_ratio(const uint8_t* mode_key, size_t mode_key_len, rm_ratio spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_remnant_qnm_quality_factor_i64(const uint8_t* mode_key, size_t mode_key_len, int64_t spin_final, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_f32(float mass_msun, float density, float sound_speed, float relative_speed, float boost_factor, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_ratio(rm_ratio mass_msun, rm_ratio density, rm_ratio sound_speed, rm_ratio relative_speed, rm_ratio boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_i64(int64_t mass_msun, int64_t density, int64_t sound_speed, int64_t relative_speed, int64_t boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_f32(const rm_blackhole_settings* settings, float mass_msun, float density, float sound_speed, float relative_speed, float boost_factor, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_ratio(const rm_blackhole_settings* settings, rm_ratio mass_msun, rm_ratio density, rm_ratio sound_speed, rm_ratio relative_speed, rm_ratio boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_i64(const rm_blackhole_settings* settings, int64_t mass_msun, int64_t density, int64_t sound_speed, int64_t relative_speed, int64_t boost_factor, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_f32(float sound_speed, float rotation_speed, float viscosity_parameter, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_ratio(rm_ratio sound_speed, rm_ratio rotation_speed, rm_ratio viscosity_parameter, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_rotation_limited_accretion_factor_i64(int64_t sound_speed, int64_t rotation_speed, int64_t viscosity_parameter, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_f32(float hydrogen_density_cm3, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_ratio(rm_ratio hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_i64(int64_t hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_with_f32(const rm_blackhole_settings* settings, float hydrogen_density_cm3, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_with_ratio(const rm_blackhole_settings* settings, rm_ratio hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_density_boost_factor_with_i64(const rm_blackhole_settings* settings, int64_t hydrogen_density_cm3, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_f32(float accretion_rate_msun_yr, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_ratio(rm_ratio accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_thermal_feedback_power_erg_s_i64(int64_t accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_f32(float accretion_rate_msun_yr, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_ratio(rm_ratio accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_i64(int64_t accretion_rate_msun_yr, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_tidal_radius_rg_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float pericentre_radius, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, rm_ratio pericentre_radius, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_penetration_factor_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, int64_t pericentre_radius, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_f32(float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_ratio(rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_hills_mass_msun_i64(int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_debris_energy_spread_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_time_yr_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_rate_msun_yr_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_f32(float time_yr, float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_ratio(rm_ratio time_yr, rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_i64(int64_t time_yr, int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_with_f32(const rm_blackhole_settings* settings, float time_yr, float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_with_ratio(const rm_blackhole_settings* settings, rm_ratio time_yr, rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_fallback_rate_msun_yr_with_i64(const rm_blackhole_settings* settings, int64_t time_yr, int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_peak_fallback_eddington_ratio_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_f32(float mass_msun, float star_mass_msun, float star_radius_rsun, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_ratio(rm_ratio mass_msun, rm_ratio star_mass_msun, rm_ratio star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_tde_super_eddington_end_time_yr_i64(int64_t mass_msun, int64_t star_mass_msun, int64_t star_radius_rsun, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_f32(float velocity_dispersion_km_s, float gas_fraction, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_ratio(rm_ratio velocity_dispersion_km_s, rm_ratio gas_fraction, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_momentum_driven_critical_mass_msun_i64(int64_t velocity_dispersion_km_s, int64_t gas_fraction, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_f32(float velocity_dispersion_km_s, float eddington_ratio, float gas_fraction_ratio, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_ratio(rm_ratio velocity_dispersion_km_s, rm_ratio eddington_ratio, rm_ratio gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_shell_speed_km_s_i64(int64_t velocity_dispersion_km_s, int64_t eddington_ratio, int64_t gas_fraction_ratio, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_f32(float velocity_dispersion_km_s, float eddington_ratio, float gas_fraction_ratio, float adiabatic_index, float* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_ratio(rm_ratio velocity_dispersion_km_s, rm_ratio eddington_ratio, rm_ratio gas_fraction_ratio, rm_ratio adiabatic_index, double* out, rm_blackhole_detail* detail);

int32_t rm_blackhole_winds_energy_driven_outflow_speed_km_s_i64(int64_t velocity_dispersion_km_s, int64_t eddington_ratio, int64_t gas_fraction_ratio, int64_t adiabatic_index, double* out, rm_blackhole_detail* detail);
