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
