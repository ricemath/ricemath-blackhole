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
