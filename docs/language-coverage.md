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
