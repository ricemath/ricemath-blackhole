# Language coverage

Each language folder of this library should offer the same functions as the C header
`capi/include/ricemath_blackhole.h`. A language may use another spelling (for example
`BondiRadius` in Go or `Accretion_Bondi_Radius` in Ada). Some functions are not written
in every language yet. They are in `tools/language_gaps/LANGUAGE.txt`, one function per line,
sorted. Each list only becomes shorter; a language with no gaps has no file.
A function that a language can never have is in the table below with the technical reason.
`tools/check_language_functions.py` checks all of this in the gate.

`tools/language_gaps/LANGUAGE.txt`: change only the file of your language, with
`python3 -I tools/check_language_functions.py --write`.
After a merge conflict in `tools/language_gaps.txt` or in this folder: take the version of the base
(when the base does not have the file, `git rm` it), then run the same command.
Never join both sides: this brings back lines of finished functions.
The command only takes lines away that the sources prove.

| language | function | reason |
| --- | --- | --- |
| wasm | *_f32 | the forms of this language come with its own task |
| wasm | *_ratio | the forms of this language come with its own task |
| wasm | *_i64 | the forms of this language come with its own task |
| python | *_f32 | the forms of this language come with its own task |
| python | *_ratio | the forms of this language come with its own task |
| python | *_i64 | the forms of this language come with its own task |
| go | *_f32 | the forms of this language come with its own task |
| go | *_ratio | the forms of this language come with its own task |
| go | *_i64 | the forms of this language come with its own task |
| ada | *_f32 | the forms of this language come with its own task |
| ada | *_ratio | the forms of this language come with its own task |
| ada | *_i64 | the forms of this language come with its own task |
| r | *_f32 | the forms of this language come with its own task |
| r | *_ratio | the forms of this language come with its own task |
| r | *_i64 | the forms of this language come with its own task |
| java | *_f32 | the forms of this language come with its own task |
| java | *_ratio | the forms of this language come with its own task |
| java | *_i64 | the forms of this language come with its own task |
| csharp | *_f32 | the forms of this language come with its own task |
| csharp | *_ratio | the forms of this language come with its own task |
| csharp | *_i64 | the forms of this language come with its own task |
| fortran | *_f32 | the forms of this language come with its own task |
| fortran | *_ratio | the forms of this language come with its own task |
| fortran | *_i64 | the forms of this language come with its own task |
| perl | *_f32 | the forms of this language come with its own task |
| perl | *_ratio | the forms of this language come with its own task |
| perl | *_i64 | the forms of this language come with its own task |
| matlab | *_f32 | the forms of this language come with its own task |
| matlab | *_ratio | the forms of this language come with its own task |
| matlab | *_i64 | the forms of this language come with its own task |
| excel | *_f32 | the forms of this language come with its own task |
| excel | *_ratio | the forms of this language come with its own task |
| excel | *_i64 | the forms of this language come with its own task |
| excel-xll | *_f32 | the forms of this language come with its own task |
| excel-xll | *_ratio | the forms of this language come with its own task |
| excel-xll | *_i64 | the forms of this language come with its own task |
| ada | batch_gw_frequency_hz_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_horizon_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_isco_efficiency | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_isco_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_orbital_frequency_hz_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_photon_orbit_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_strain_amplitude_face_on_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | settings_info | Settings_Describe gives all descriptions in one array, so an index call is not needed |
| ada | settings_info_count | Settings_Describe gives all descriptions in one array, so a count call is not needed |
| ada | settings_set_fraction | Settings_Apply_Yaml accepts a fraction as text (a/b), so Ada needs no second call for it |
| excel | accretion_bondi_accretion_rate_msun_yr_with | the name is ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR with the optional settings argument |
| excel | accretion_bondi_hoyle_lyttleton_rate_msun_yr_with | the name is ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR with the optional settings argument |
| excel | accretion_bondi_radius_with | the name is ACCRETION_BONDI_RADIUS with the optional settings argument |
| excel | accretion_disc_viscous_time_yr_with | the name is ACCRETION_DISC_VISCOUS_TIME_YR with the optional settings argument |
| excel | accretion_eddington_accretion_rate_msun_yr_with | the name is ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR with the optional settings argument |
| excel | accretion_eddington_luminosity_erg_s_with | the name is ACCRETION_EDDINGTON_LUMINOSITY_ERG_S with the optional settings argument |
| excel | accretion_thin_disc_flux_with | the name is ACCRETION_THIN_DISC_FLUX with the optional settings argument |
| excel | accretion_thin_disc_temperature_with | the name is ACCRETION_THIN_DISC_TEMPERATURE with the optional settings argument |
| excel | accretion_toomre_q_gas_with | the name is ACCRETION_TOOMRE_Q_GAS with the optional settings argument |
| excel | batch_gw_frequency_hz_with | the name is GW_GW_FREQUENCY_HZ with range inputs and the optional settings argument |
| excel | batch_horizon_radius_rg | the name is KERR_HORIZON_RADIUS_RG with range inputs |
| excel | batch_isco_efficiency | the name is KERR_ISCO_EFFICIENCY with range inputs |
| excel | batch_isco_radius_rg | the name is KERR_ISCO_RADIUS_RG with range inputs |
| excel | batch_orbital_frequency_hz_with | the name is KERR_ORBITAL_FREQUENCY_HZ with range inputs and the optional settings argument |
| excel | batch_photon_orbit_radius_rg | the name is KERR_PHOTON_ORBIT_RADIUS_RG with range inputs |
| excel | batch_strain_amplitude_face_on_with | the name is GW_STRAIN_AMPLITUDE_FACE_ON with range inputs and the optional settings argument |
| excel | binary_merger_time_yr_with | the name is BINARY_MERGER_TIME_YR with the optional settings argument |
| excel | binary_stellar_hardening_time_yr_with | the name is BINARY_STELLAR_HARDENING_TIME_YR with the optional settings argument |
| excel | gw_gw_frequency_hz_with | the name is GW_GW_FREQUENCY_HZ with the optional settings argument |
| excel | gw_strain_amplitude_face_on_with | the name is GW_STRAIN_AMPLITUDE_FACE_ON with the optional settings argument |
| excel | kerr_gravitational_radius_with | the name is KERR_GRAVITATIONAL_RADIUS with the optional settings argument |
| excel | kerr_orbital_frequency_hz_with | the name is KERR_ORBITAL_FREQUENCY_HZ with the optional settings argument |
| excel | kerr_radial_epicyclic_frequency_hz_with | the name is KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ with the optional settings argument |
| excel | kerr_vertical_epicyclic_frequency_hz_with | the name is KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ with the optional settings argument |
| excel | orbit_orbital_period_yr_with | the name is ORBIT_ORBITAL_PERIOD_YR with the optional settings argument |
| excel | orbit_radial_velocity_km_s_with | the name is ORBIT_RADIAL_VELOCITY_KM_S with the optional settings argument |
| excel | orbit_relativistic_redshift_with | the name is ORBIT_RELATIVISTIC_REDSHIFT with the optional settings argument |
| excel | orbit_roemer_delay_s_with | the name is ORBIT_ROEMER_DELAY_S with the optional settings argument |
| excel | orbit_schwarzschild_precession_rad_with | the name is ORBIT_SCHWARZSCHILD_PRECESSION_RAD with the optional settings argument |
| excel | orbit_shapiro_delay_s_with | the name is ORBIT_SHAPIRO_DELAY_S with the optional settings argument |
| excel | remnant_final_mass_fraction_with | the name is REMNANT_FINAL_MASS_FRACTION with the optional settings argument |
| excel | remnant_final_spin_aligned_with | the name is REMNANT_FINAL_SPIN_ALIGNED with the optional settings argument |
| excel | remnant_final_spin_with | the name is REMNANT_FINAL_SPIN with the optional settings argument |
| excel | remnant_qnm_frequency_hz_with | the name is REMNANT_QNM_FREQUENCY_HZ with the optional settings argument |
| excel | remnant_recoil_speed_km_s_with | the name is REMNANT_RECOIL_SPEED_KM_S with the optional settings argument |
| excel | settings_info | the Office.js WebAssembly backend exports no settings metadata accessor; DESCRIBE_SETTINGS exposes numeric values, but cannot access the C metadata records or their count |
| excel | settings_info_count | the Office.js WebAssembly backend exports no settings metadata accessor; DESCRIBE_SETTINGS exposes numeric values, but cannot access the C metadata records or their count |
| excel | subgrid_black_hole_growth_rate_msun_yr_with | the name is SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR with the optional settings argument |
| excel | subgrid_capped_bondi_rate_msun_yr_with | the name is SUBGRID_CAPPED_BONDI_RATE_MSUN_YR with the optional settings argument |
| excel | subgrid_density_boost_factor_with | the name is SUBGRID_DENSITY_BOOST_FACTOR with the optional settings argument |
| excel | subgrid_thermal_feedback_power_erg_s_with | the name is SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S with the optional settings argument |
| excel | tde_debris_energy_spread_with | the name is TDE_DEBRIS_ENERGY_SPREAD with the optional settings argument |
| excel | tde_fallback_rate_msun_yr_with | the name is TDE_FALLBACK_RATE_MSUN_YR with the optional settings argument |
| excel | tde_fallback_time_yr_with | the name is TDE_FALLBACK_TIME_YR with the optional settings argument |
| excel | tde_hills_mass_msun_with | the name is TDE_HILLS_MASS_MSUN with the optional settings argument |
| excel | tde_peak_fallback_eddington_ratio_with | the name is TDE_PEAK_FALLBACK_EDDINGTON_RATIO with the optional settings argument |
| excel | tde_peak_fallback_rate_msun_yr_with | the name is TDE_PEAK_FALLBACK_RATE_MSUN_YR with the optional settings argument |
| excel | tde_penetration_factor_with | the name is TDE_PENETRATION_FACTOR with the optional settings argument |
| excel | tde_super_eddington_end_time_yr_with | the name is TDE_SUPER_EDDINGTON_END_TIME_YR with the optional settings argument |
| excel | tde_tidal_radius_rg_with | the name is TDE_TIDAL_RADIUS_RG with the optional settings argument |
| excel | tde_tidal_radius_with | the name is TDE_TIDAL_RADIUS with the optional settings argument |
| excel | winds_energy_driven_outflow_speed_km_s_with | the name is WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S with the optional settings argument |
| excel | winds_energy_driven_shell_speed_km_s_with | the name is WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S with the optional settings argument |
| excel | winds_momentum_driven_critical_mass_msun_with | the name is WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN with the optional settings argument |
| excel-xll | accretion_bondi_accretion_rate_msun_yr_with | the name is BLACKHOLE_ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR |
| excel-xll | accretion_bondi_hoyle_lyttleton_rate_msun_yr_with | the name is BLACKHOLE_ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR |
| excel-xll | accretion_bondi_radius_with | the name is BLACKHOLE_ACCRETION_BONDI_RADIUS |
| excel-xll | accretion_disc_viscous_time_yr_with | the name is BLACKHOLE_ACCRETION_DISC_VISCOUS_TIME_YR |
| excel-xll | accretion_eddington_accretion_rate_msun_yr_with | the name is BLACKHOLE_ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR |
| excel-xll | accretion_eddington_luminosity_erg_s_with | the name is BLACKHOLE_ACCRETION_EDDINGTON_LUMINOSITY_ERG_S |
| excel-xll | accretion_thin_disc_flux_with | the name is BLACKHOLE_ACCRETION_THIN_DISC_FLUX |
| excel-xll | accretion_thin_disc_temperature_with | the name is BLACKHOLE_ACCRETION_THIN_DISC_TEMPERATURE |
| excel-xll | accretion_toomre_q_gas_with | the name is BLACKHOLE_ACCRETION_TOOMRE_Q_GAS |
| excel-xll | binary_merger_time_yr_with | the name is BLACKHOLE_BINARY_MERGER_TIME_YR |
| excel-xll | binary_stellar_hardening_time_yr_with | the name is BLACKHOLE_BINARY_STELLAR_HARDENING_TIME_YR |
| excel-xll | gw_gw_frequency_hz_with | the name is BLACKHOLE_GW_GW_FREQUENCY_HZ |
| excel-xll | gw_strain_amplitude_face_on_with | the name is BLACKHOLE_GW_STRAIN_AMPLITUDE_FACE_ON |
| excel-xll | kerr_gravitational_radius_with | the name is BLACKHOLE_KERR_GRAVITATIONAL_RADIUS |
| excel-xll | kerr_orbital_frequency_hz_with | the name is BLACKHOLE_KERR_ORBITAL_FREQUENCY_HZ |
| excel-xll | kerr_radial_epicyclic_frequency_hz_with | the name is BLACKHOLE_KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ |
| excel-xll | kerr_vertical_epicyclic_frequency_hz_with | the name is BLACKHOLE_KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ |
| excel-xll | orbit_orbital_period_yr_with | the name is BLACKHOLE_ORBIT_ORBITAL_PERIOD_YR |
| excel-xll | orbit_radial_velocity_km_s_with | the name is BLACKHOLE_ORBIT_RADIAL_VELOCITY_KM_S |
| excel-xll | orbit_relativistic_redshift_with | the name is BLACKHOLE_ORBIT_RELATIVISTIC_REDSHIFT |
| excel-xll | orbit_roemer_delay_s_with | the name is BLACKHOLE_ORBIT_ROEMER_DELAY_S |
| excel-xll | orbit_schwarzschild_precession_rad_with | the name is BLACKHOLE_ORBIT_SCHWARZSCHILD_PRECESSION_RAD |
| excel-xll | orbit_shapiro_delay_s_with | the name is BLACKHOLE_ORBIT_SHAPIRO_DELAY_S |
| excel-xll | remnant_final_mass_fraction_with | the name is BLACKHOLE_REMNANT_FINAL_MASS_FRACTION |
| excel-xll | remnant_final_spin_aligned_with | the name is BLACKHOLE_REMNANT_FINAL_SPIN_ALIGNED |
| excel-xll | remnant_final_spin_with | the name is BLACKHOLE_REMNANT_FINAL_SPIN |
| excel-xll | remnant_qnm_frequency_hz_with | the name is BLACKHOLE_REMNANT_QNM_FREQUENCY_HZ |
| excel-xll | remnant_recoil_speed_km_s_with | the name is BLACKHOLE_REMNANT_RECOIL_SPEED_KM_S |
| excel-xll | subgrid_black_hole_growth_rate_msun_yr_with | the name is BLACKHOLE_SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR |
| excel-xll | subgrid_capped_bondi_rate_msun_yr_with | the name is BLACKHOLE_SUBGRID_CAPPED_BONDI_RATE_MSUN_YR |
| excel-xll | subgrid_density_boost_factor_with | the name is BLACKHOLE_SUBGRID_DENSITY_BOOST_FACTOR |
| excel-xll | subgrid_thermal_feedback_power_erg_s_with | the name is BLACKHOLE_SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S |
| excel-xll | tde_debris_energy_spread_with | the name is BLACKHOLE_TDE_DEBRIS_ENERGY_SPREAD |
| excel-xll | tde_fallback_rate_msun_yr_with | the name is BLACKHOLE_TDE_FALLBACK_RATE_MSUN_YR |
| excel-xll | tde_fallback_time_yr_with | the name is BLACKHOLE_TDE_FALLBACK_TIME_YR |
| excel-xll | tde_hills_mass_msun_with | the name is BLACKHOLE_TDE_HILLS_MASS_MSUN |
| excel-xll | tde_peak_fallback_eddington_ratio_with | the name is BLACKHOLE_TDE_PEAK_FALLBACK_EDDINGTON_RATIO |
| excel-xll | tde_peak_fallback_rate_msun_yr_with | the name is BLACKHOLE_TDE_PEAK_FALLBACK_RATE_MSUN_YR |
| excel-xll | tde_penetration_factor_with | the name is BLACKHOLE_TDE_PENETRATION_FACTOR |
| excel-xll | tde_super_eddington_end_time_yr_with | the name is BLACKHOLE_TDE_SUPER_EDDINGTON_END_TIME_YR |
| excel-xll | tde_tidal_radius_rg_with | the name is BLACKHOLE_TDE_TIDAL_RADIUS_RG |
| excel-xll | tde_tidal_radius_with | the name is BLACKHOLE_TDE_TIDAL_RADIUS |
| excel-xll | winds_energy_driven_outflow_speed_km_s_with | the name is BLACKHOLE_WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S |
| excel-xll | winds_energy_driven_shell_speed_km_s_with | the name is BLACKHOLE_WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S |
| excel-xll | winds_momentum_driven_critical_mass_msun_with | the name is BLACKHOLE_WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN |
| go | accretion_bondi_accretion_rate_msun_yr_with | the name is BondiAccretionRateMsunYr |
| go | accretion_bondi_hoyle_lyttleton_rate_msun_yr_with | the name is BondiHoyleLyttletonRateMsunYr |
| go | accretion_bondi_radius_with | the name is BondiRadius |
| go | accretion_disc_viscous_time_yr_with | the name is DiscViscousTimeYr |
| go | accretion_eddington_accretion_rate_msun_yr_with | the name is EddingtonAccretionRateMsunYr |
| go | accretion_eddington_luminosity_erg_s_with | the name is EddingtonLuminosityErgS |
| go | accretion_thin_disc_flux_with | the name is ThinDiscFlux |
| go | accretion_thin_disc_temperature_with | the name is ThinDiscTemperature |
| go | accretion_toomre_q_gas_with | the name is ToomreQGas |
| go | batch_gw_frequency_hz_with | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_horizon_radius_rg | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_isco_efficiency | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_isco_radius_rg | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_orbital_frequency_hz_with | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_photon_orbit_radius_rg | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | batch_strain_amplitude_face_on_with | Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function |
| go | binary_merger_time_yr_with | the name is MergerTimeYr |
| go | binary_stellar_hardening_time_yr_with | the name is StellarHardeningTimeYr |
| go | gw_gw_frequency_hz_with | the name is GwFrequencyHz |
| go | gw_strain_amplitude_face_on_with | the name is StrainAmplitudeFaceOn |
| go | kerr_gravitational_radius_with | the name is GravitationalRadius |
| go | kerr_orbital_frequency_hz_with | the name is OrbitalFrequencyHz |
| go | kerr_radial_epicyclic_frequency_hz_with | the name is RadialEpicyclicFrequencyHz |
| go | kerr_vertical_epicyclic_frequency_hz_with | the name is VerticalEpicyclicFrequencyHz |
| go | orbit_orbital_period_yr_with | the name is OrbitalPeriodYr |
| go | orbit_radial_velocity_km_s_with | the name is RadialVelocityKmS |
| go | orbit_relativistic_redshift_with | the name is RelativisticRedshift |
| go | orbit_roemer_delay_s_with | the name is RoemerDelayS |
| go | orbit_schwarzschild_precession_rad_with | the name is SchwarzschildPrecessionRad |
| go | orbit_shapiro_delay_s_with | the name is ShapiroDelayS |
| go | remnant_final_mass_fraction_with | the name is FinalMassFraction |
| go | remnant_final_spin_aligned_with | the name is FinalSpinAligned |
| go | remnant_final_spin_with | the name is FinalSpin |
| go | remnant_qnm_frequency_hz | the name is QnmFrequencyHz |
| go | remnant_qnm_frequency_hz_propagate | the name is QnmFrequencyHzPropagate |
| go | remnant_qnm_frequency_hz_u | the name is QnmFrequencyHzU |
| go | remnant_qnm_frequency_hz_with | the name is QnmFrequencyHz |
| go | remnant_qnm_quality_factor | the name is QnmQualityFactor |
| go | remnant_qnm_quality_factor_propagate | the name is QnmQualityFactorPropagate |
| go | remnant_qnm_quality_factor_u | the name is QnmQualityFactorU |
| go | remnant_recoil_speed_km_s_with | the name is RecoilSpeedKmS |
| go | settings_apply_yaml | the name is Settings.ApplyYAML |
| go | settings_default | the name is BuiltinSettings |
| go | settings_fingerprint | the name is Settings.Fingerprint |
| go | settings_get | the name is Settings.Get |
| go | settings_info | the name is Info |
| go | settings_info_count | the name is len(Info()) |
| go | settings_set | the name is Settings.Set |
| go | settings_set_fraction | give the quotient of two numbers to Settings.Set; Go has no separate call for an exact fraction |
| go | settings_set_named | the name is Settings.SetNamed |
| go | settings_validate | the name is Settings.Validate |
| go | settings_yaml | the name is Settings.YAML |
| go | subgrid_black_hole_growth_rate_msun_yr_with | the name is BlackHoleGrowthRateMsunYr |
| go | subgrid_capped_bondi_rate_msun_yr_with | the name is CappedBondiRateMsunYr |
| go | subgrid_density_boost_factor_with | the name is DensityBoostFactor |
| go | subgrid_thermal_feedback_power_erg_s_with | the name is ThermalFeedbackPowerErgS |
| go | tde_debris_energy_spread_with | the name is DebrisEnergySpread |
| go | tde_fallback_rate_msun_yr_with | the name is FallbackRateMsunYr |
| go | tde_fallback_time_yr_with | the name is FallbackTimeYr |
| go | tde_hills_mass_msun_with | the name is HillsMassMsun |
| go | tde_peak_fallback_eddington_ratio_with | the name is PeakFallbackEddingtonRatio |
| go | tde_peak_fallback_rate_msun_yr_with | the name is PeakFallbackRateMsunYr |
| go | tde_penetration_factor_with | the name is PenetrationFactor |
| go | tde_super_eddington_end_time_yr_with | the name is SuperEddingtonEndTimeYr |
| go | tde_tidal_radius_rg_with | the name is TidalRadiusRg |
| go | tde_tidal_radius_with | the name is TidalRadius |
| go | winds_energy_driven_outflow_speed_km_s_with | the name is EnergyDrivenOutflowSpeedKmS |
| go | winds_energy_driven_shell_speed_km_s_with | the name is EnergyDrivenShellSpeedKmS |
| go | winds_momentum_driven_critical_mass_msun_with | the name is MomentumDrivenCriticalMassMsun |
| java | accretion_bondi_accretion_rate_msun_yr_with | the name is Blackhole.accretion_bondi_accretion_rate_msun_yr with a Settings first argument |
| java | accretion_bondi_hoyle_lyttleton_rate_msun_yr_with | the name is Blackhole.accretion_bondi_hoyle_lyttleton_rate_msun_yr with a Settings first argument |
| java | accretion_bondi_radius_with | the name is Blackhole.accretion_bondi_radius with a Settings first argument |
| java | accretion_disc_viscous_time_yr_with | the name is Blackhole.accretion_disc_viscous_time_yr with a Settings first argument |
| java | accretion_eddington_accretion_rate_msun_yr_with | the name is Blackhole.accretion_eddington_accretion_rate_msun_yr with a Settings first argument |
| java | accretion_eddington_luminosity_erg_s_with | the name is Blackhole.accretion_eddington_luminosity_erg_s with a Settings first argument |
| java | accretion_thin_disc_flux_with | the name is Blackhole.accretion_thin_disc_flux with a Settings first argument |
| java | accretion_thin_disc_temperature_with | the name is Blackhole.accretion_thin_disc_temperature with a Settings first argument |
| java | accretion_toomre_q_gas_with | the name is Blackhole.accretion_toomre_q_gas with a Settings first argument |
| java | batch_gw_frequency_hz_with | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_horizon_radius_rg | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_isco_efficiency | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_isco_radius_rg | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_orbital_frequency_hz_with | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_photon_orbit_radius_rg | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | batch_strain_amplitude_face_on_with | Java has no batch call: a batch call saves the cost of crossing from C into Rust, and a Java call through the Foreign Function and Memory API has no such need; loop over the plain method |
| java | binary_merger_time_yr_with | the name is Blackhole.binary_merger_time_yr with a Settings first argument |
| java | binary_stellar_hardening_time_yr_with | the name is Blackhole.binary_stellar_hardening_time_yr with a Settings first argument |
| java | gw_gw_frequency_hz_with | the name is Blackhole.gw_gw_frequency_hz with a Settings first argument |
| java | gw_strain_amplitude_face_on_with | the name is Blackhole.gw_strain_amplitude_face_on with a Settings first argument |
| java | kerr_gravitational_radius_with | the name is Blackhole.kerr_gravitational_radius with a Settings first argument |
| java | kerr_orbital_frequency_hz_with | the name is Blackhole.kerr_orbital_frequency_hz with a Settings first argument |
| java | kerr_radial_epicyclic_frequency_hz_with | the name is Blackhole.kerr_radial_epicyclic_frequency_hz with a Settings first argument |
| java | kerr_vertical_epicyclic_frequency_hz_with | the name is Blackhole.kerr_vertical_epicyclic_frequency_hz with a Settings first argument |
| java | orbit_orbital_period_yr_with | the name is Blackhole.orbit_orbital_period_yr with a Settings first argument |
| java | orbit_radial_velocity_km_s_with | the name is Blackhole.orbit_radial_velocity_km_s with a Settings first argument |
| java | orbit_relativistic_redshift_with | the name is Blackhole.orbit_relativistic_redshift with a Settings first argument |
| java | orbit_roemer_delay_s_with | the name is Blackhole.orbit_roemer_delay_s with a Settings first argument |
| java | orbit_schwarzschild_precession_rad_with | the name is Blackhole.orbit_schwarzschild_precession_rad with a Settings first argument |
| java | orbit_shapiro_delay_s_with | the name is Blackhole.orbit_shapiro_delay_s with a Settings first argument |
| java | remnant_final_mass_fraction_with | the name is Blackhole.remnant_final_mass_fraction with a Settings first argument |
| java | remnant_final_spin_aligned_with | the name is Blackhole.remnant_final_spin_aligned with a Settings first argument |
| java | remnant_final_spin_with | the name is Blackhole.remnant_final_spin with a Settings first argument |
| java | remnant_qnm_frequency_hz_with | the name is Blackhole.remnant_qnm_frequency_hz with a Settings first argument |
| java | remnant_recoil_speed_km_s_with | the name is Blackhole.remnant_recoil_speed_km_s with a Settings first argument |
| java | settings_apply_yaml | the name is Settings.applyYaml |
| java | settings_default | the name is Settings.defaults |
| java | settings_fingerprint | the name is Settings.fingerprint |
| java | settings_get | the name is Settings.get |
| java | settings_info | the name is Settings.describe |
| java | settings_info_count | the name is Settings.describe |
| java | settings_set | the name is Settings.set |
| java | settings_set_fraction | the name is Settings.setFraction |
| java | settings_set_named | the name is Settings.setNamed |
| java | settings_validate | the name is Settings.validate |
| java | settings_yaml | the name is Settings.yaml |
| java | subgrid_black_hole_growth_rate_msun_yr_with | the name is Blackhole.subgrid_black_hole_growth_rate_msun_yr with a Settings first argument |
| java | subgrid_capped_bondi_rate_msun_yr_with | the name is Blackhole.subgrid_capped_bondi_rate_msun_yr with a Settings first argument |
| java | subgrid_density_boost_factor_with | the name is Blackhole.subgrid_density_boost_factor with a Settings first argument |
| java | subgrid_thermal_feedback_power_erg_s_with | the name is Blackhole.subgrid_thermal_feedback_power_erg_s with a Settings first argument |
| java | tde_debris_energy_spread_with | the name is Blackhole.tde_debris_energy_spread with a Settings first argument |
| java | tde_fallback_rate_msun_yr_with | the name is Blackhole.tde_fallback_rate_msun_yr with a Settings first argument |
| java | tde_fallback_time_yr_with | the name is Blackhole.tde_fallback_time_yr with a Settings first argument |
| java | tde_hills_mass_msun_with | the name is Blackhole.tde_hills_mass_msun with a Settings first argument |
| java | tde_peak_fallback_eddington_ratio_with | the name is Blackhole.tde_peak_fallback_eddington_ratio with a Settings first argument |
| java | tde_peak_fallback_rate_msun_yr_with | the name is Blackhole.tde_peak_fallback_rate_msun_yr with a Settings first argument |
| java | tde_penetration_factor_with | the name is Blackhole.tde_penetration_factor with a Settings first argument |
| java | tde_super_eddington_end_time_yr_with | the name is Blackhole.tde_super_eddington_end_time_yr with a Settings first argument |
| java | tde_tidal_radius_rg_with | the name is Blackhole.tde_tidal_radius_rg with a Settings first argument |
| java | tde_tidal_radius_with | the name is Blackhole.tde_tidal_radius with a Settings first argument |
| java | winds_energy_driven_outflow_speed_km_s_with | the name is Blackhole.winds_energy_driven_outflow_speed_km_s with a Settings first argument |
| java | winds_energy_driven_shell_speed_km_s_with | the name is Blackhole.winds_energy_driven_shell_speed_km_s with a Settings first argument |
| java | winds_momentum_driven_critical_mass_msun_with | the name is Blackhole.winds_momentum_driven_critical_mass_msun with a Settings first argument |
| matlab | batch_gw_frequency_hz_with | the name is ricemath.blackhole.gw_gw_frequency_hz |
| matlab | batch_horizon_radius_rg | the name is ricemath.blackhole.kerr_horizon_radius_rg |
| matlab | batch_isco_efficiency | the name is ricemath.blackhole.kerr_isco_efficiency |
| matlab | batch_isco_radius_rg | the name is ricemath.blackhole.kerr_isco_radius_rg |
| matlab | batch_orbital_frequency_hz_with | the name is ricemath.blackhole.kerr_orbital_frequency_hz |
| matlab | batch_photon_orbit_radius_rg | the name is ricemath.blackhole.kerr_photon_orbit_radius_rg |
| matlab | batch_strain_amplitude_face_on_with | the name is ricemath.blackhole.gw_strain_amplitude_face_on |
| perl | accretion_bondi_accretion_rate_msun_yr_with | the name is accretion_bondi_accretion_rate_msun_yr with the settings option |
| perl | accretion_bondi_hoyle_lyttleton_rate_msun_yr_with | the name is accretion_bondi_hoyle_lyttleton_rate_msun_yr with the settings option |
| perl | accretion_bondi_radius_with | the name is accretion_bondi_radius with the settings option |
| perl | accretion_disc_viscous_time_yr_with | the name is accretion_disc_viscous_time_yr with the settings option |
| perl | accretion_eddington_accretion_rate_msun_yr_with | the name is accretion_eddington_accretion_rate_msun_yr with the settings option |
| perl | accretion_eddington_luminosity_erg_s_with | the name is accretion_eddington_luminosity_erg_s with the settings option |
| perl | accretion_thin_disc_flux_with | the name is accretion_thin_disc_flux with the settings option |
| perl | accretion_thin_disc_temperature_with | the name is accretion_thin_disc_temperature with the settings option |
| perl | accretion_toomre_q_gas_with | the name is accretion_toomre_q_gas with the settings option |
| perl | binary_merger_time_yr_with | the name is binary_merger_time_yr with the settings option |
| perl | binary_stellar_hardening_time_yr_with | the name is binary_stellar_hardening_time_yr with the settings option |
| perl | gw_gw_frequency_hz_with | the name is gw_gw_frequency_hz with the settings option |
| perl | gw_strain_amplitude_face_on_with | the name is gw_strain_amplitude_face_on with the settings option |
| perl | kerr_gravitational_radius_with | the name is kerr_gravitational_radius with the settings option |
| perl | kerr_orbital_frequency_hz_with | the name is kerr_orbital_frequency_hz with the settings option |
| perl | kerr_radial_epicyclic_frequency_hz_with | the name is kerr_radial_epicyclic_frequency_hz with the settings option |
| perl | kerr_vertical_epicyclic_frequency_hz_with | the name is kerr_vertical_epicyclic_frequency_hz with the settings option |
| perl | orbit_orbital_period_yr_with | the name is orbit_orbital_period_yr with the settings option |
| perl | orbit_radial_velocity_km_s_with | the name is orbit_radial_velocity_km_s with the settings option |
| perl | orbit_relativistic_redshift_with | the name is orbit_relativistic_redshift with the settings option |
| perl | orbit_roemer_delay_s_with | the name is orbit_roemer_delay_s with the settings option |
| perl | orbit_schwarzschild_precession_rad_with | the name is orbit_schwarzschild_precession_rad with the settings option |
| perl | orbit_shapiro_delay_s_with | the name is orbit_shapiro_delay_s with the settings option |
| perl | remnant_final_mass_fraction_with | the name is remnant_final_mass_fraction with the settings option |
| perl | remnant_final_spin_aligned_with | the name is remnant_final_spin_aligned with the settings option |
| perl | remnant_final_spin_with | the name is remnant_final_spin with the settings option |
| perl | remnant_qnm_frequency_hz_with | the name is remnant_qnm_frequency_hz with the settings option |
| perl | remnant_recoil_speed_km_s_with | the name is remnant_recoil_speed_km_s with the settings option |
| perl | subgrid_black_hole_growth_rate_msun_yr_with | the name is subgrid_black_hole_growth_rate_msun_yr with the settings option |
| perl | subgrid_capped_bondi_rate_msun_yr_with | the name is subgrid_capped_bondi_rate_msun_yr with the settings option |
| perl | subgrid_density_boost_factor_with | the name is subgrid_density_boost_factor with the settings option |
| perl | subgrid_thermal_feedback_power_erg_s_with | the name is subgrid_thermal_feedback_power_erg_s with the settings option |
| perl | tde_debris_energy_spread_with | the name is tde_debris_energy_spread with the settings option |
| perl | tde_fallback_rate_msun_yr_with | the name is tde_fallback_rate_msun_yr with the settings option |
| perl | tde_fallback_time_yr_with | the name is tde_fallback_time_yr with the settings option |
| perl | tde_hills_mass_msun_with | the name is tde_hills_mass_msun with the settings option |
| perl | tde_peak_fallback_eddington_ratio_with | the name is tde_peak_fallback_eddington_ratio with the settings option |
| perl | tde_peak_fallback_rate_msun_yr_with | the name is tde_peak_fallback_rate_msun_yr with the settings option |
| perl | tde_penetration_factor_with | the name is tde_penetration_factor with the settings option |
| perl | tde_super_eddington_end_time_yr_with | the name is tde_super_eddington_end_time_yr with the settings option |
| perl | tde_tidal_radius_rg_with | the name is tde_tidal_radius_rg with the settings option |
| perl | tde_tidal_radius_with | the name is tde_tidal_radius with the settings option |
| perl | winds_energy_driven_outflow_speed_km_s_with | the name is winds_energy_driven_outflow_speed_km_s with the settings option |
| perl | winds_energy_driven_shell_speed_km_s_with | the name is winds_energy_driven_shell_speed_km_s with the settings option |
| perl | winds_momentum_driven_critical_mass_msun_with | the name is winds_momentum_driven_critical_mass_msun with the settings option |
| r | batch_gw_frequency_hz_with | the name is gw_gw_frequency_hz |
| r | batch_horizon_radius_rg | the name is kerr_horizon_radius_rg |
| r | batch_isco_efficiency | the name is kerr_isco_efficiency |
| r | batch_isco_radius_rg | the name is kerr_isco_radius_rg |
| r | batch_orbital_frequency_hz_with | the name is kerr_orbital_frequency_hz |
| r | batch_photon_orbit_radius_rg | the name is kerr_photon_orbit_radius_rg |
| r | batch_strain_amplitude_face_on_with | the name is gw_strain_amplitude_face_on |
