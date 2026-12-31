# Validation report

Made by `tools/validation_report.py`; do not edit. Each row is a public function checked
against expected values from a reference program that shares no code with the crate.
The difference is relative (absolute when the expected value is 0).

| Function | Points | Source | Largest difference | Limit of the test |
| --- | ---: | --- | ---: | ---: |
| `background_characteristic_strain` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 0.00e+00 | 1e-12 |
| `black_hole_growth_rate_msun_yr` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 2.06e-16 | 1e-12 |
| `bondi_accretion_rate_msun_yr` | 24 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 6.07e-16 | 1e-11 |
| `bondi_eigenvalue` | 9 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 1.98e-16 | 1e-11 |
| `bondi_hoyle_lyttleton_rate_msun_yr` | 24 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 4.29e-16 | 1e-11 |
| `bondi_radius` | 3 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 1.18e-16 | 1e-11 |
| `capped_bondi_rate_msun_yr` | 4 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 3.13e-16 | 1e-12 |
| `chirp_mass_msun` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 1.14e-15 | 1e-12 |
| `debris_energy_spread` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 3.62e-16 | 1e-12 |
| `density_boost_factor` | 4 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 1.82e-16 | 1e-12 |
| `disc_viscous_time_yr` | 36 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 3.06e-16 | 1e-11 |
| `eccentric_anomaly_rad` | 9 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 2.05e-16 | 1e-12 |
| `eccentricity_enhancement` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 3.66e-16 | 1e-12 |
| `eddington_accretion_rate_msun_yr` | 3 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 2.00e-16 | 1e-11 |
| `eddington_luminosity_erg_s` | 3 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 2.02e-16 | 1e-11 |
| `energy_driven_outflow_speed_km_s` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 1.84e-16 | 1e-12 |
| `energy_driven_shell_speed_km_s` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 0.00e+00 | 1e-12 |
| `fallback_rate_msun_yr` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 4.08e-16 | 1e-12 |
| `fallback_time_yr` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 5.05e-16 | 1e-12 |
| `final_mass_fraction` | 6 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 0.00e+00 | 1e-12 |
| `final_spin` | 4 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 1.43e-16 | 1e-12 |
| `final_spin_aligned` | 4 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 3.04e-16 | 1e-12 |
| `gravitational_radius` | 3 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 1.54e-16 | 1e-12 |
| `gw_frequency_hz` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 0.00e+00 | 1e-12 |
| `hellings_downs` | 4 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 4.31e-16 | 1e-12 |
| `hills_mass_msun` | 3 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 2.28e-16 | 1e-12 |
| `horizon_radius_rg` | 16 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 0.00e+00 | 1e-12 |
| `isco_efficiency` | 16 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 3.78e-15 | 1e-12 |
| `isco_radius_rg` | 16 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 3.36e-15 | 1e-14 |
| `merger_time_yr` | 11 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 1.81e-15 | 1e-12 |
| `momentum_driven_critical_mass_msun` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 1.63e-16 | 1e-12 |
| `orbit_specific_energy` | 64 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 2.48e-16 | 1e-12 |
| `orbital_frequency_hz` | 192 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 2.70e-16 | 1e-12 |
| `orbital_period_yr` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 0.00e+00 | 1e-12 |
| `peak_fallback_eddington_ratio` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 1.95e-16 | 1e-12 |
| `peak_fallback_rate_msun_yr` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 4.39e-16 | 1e-12 |
| `penetration_factor` | 3 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 1.96e-16 | 1e-12 |
| `photon_orbit_radius_rg` | 16 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 2.07e-16 | 1e-12 |
| `qnm_frequency_hz` | 21 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 5.30e-16 | 1e-12 |
| `qnm_quality_factor` | 14 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 2.16e-16 | 1e-12 |
| `radial_epicyclic_frequency_hz` | 64 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 1.38e-07 | 1e-06 |
| `radial_velocity_km_s` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 1.49e-15 | 1e-12 |
| `recoil_speed_km_s` | 4 | `tools/oracle/remnant.py -> tests/data/remnant.tsv` | 3.26e-16 | 1e-12 |
| `relativistic_redshift` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 0.00e+00 | 1e-12 |
| `roemer_delay_s` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 1.33e-16 | 1e-12 |
| `rotation_limited_accretion_factor` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 2.17e-16 | 1e-12 |
| `schwarzschild_precession_rad` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 2.19e-16 | 1e-12 |
| `shapiro_delay_s` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 5.36e-16 | 1e-12 |
| `sky_offset_east_arcsec` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 1.78e-16 | 1e-12 |
| `sky_offset_north_arcsec` | 3 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 1.82e-15 | 1e-12 |
| `spin_from_isco_efficiency` | 16 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 1.00e+00 | 1e+01 |
| `stellar_hardening_time_yr` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 0.00e+00 | 1e-12 |
| `strain_amplitude_face_on` | 3 | `tools/oracle/binary.py -> tests/data/binary.tsv` | 5.91e-15 | 1e-12 |
| `super_eddington_end_time_yr` | 3 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 2.06e-16 | 1e-12 |
| `thermal_feedback_power_erg_s` | 3 | `tools/oracle/winds.py -> tests/data/winds.tsv` | 1.46e-16 | 1e-12 |
| `thin_disc_flux` | 108 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 6.48e-16 | 1e-11 |
| `thin_disc_temperature` | 108 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 2.11e-16 | 1e-11 |
| `tidal_radius` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 1.35e-16 | 1e-12 |
| `tidal_radius_rg` | 4 | `tools/oracle/tde.py -> tests/data/tde.tsv` | 3.47e-16 | 1e-12 |
| `toomre_q_gas` | 3 | `tools/oracle/accretion.py -> tests/data/accretion.tsv` | 0.00e+00 | 1e-11 |
| `true_anomaly_rad` | 5 | `tools/oracle/orbit.py -> tests/data/orbit.tsv` | 0.00e+00 | 1e-12 |
| `vertical_epicyclic_frequency_hz` | 192 | `tools/oracle/kerr.py -> tests/data/kerr.tsv` | 4.45e-16 | 1e-12 |

## Functions with no test data against an independent source

- `batch_kernel`: returns the name of the active batch kernel, no number: checked in tests/batch.rs and tests/batch_simd.rs
- `force_scalar_kernel`: switches the batch kernel, no number: checked in tests/batch_simd.rs
- `gw_frequency_hz_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `horizon_radius_rg_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `isco_efficiency_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `isco_radius_rg_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `linear_from_log10`: exact conversion with exp10 (libm): checked by round trip and fixed values in tests/config_text.rs
- `log10_from_linear`: exact conversion with log10 (libm): checked by round trip and fixed values in tests/config_text.rs
- `named_set_value`: reads a shipped calibration field, no computation: compared with fixed values in tests/binary.rs and tests/remnant.rs
- `orbital_frequency_hz_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `photon_orbit_radius_rg_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
- `strain_amplitude_face_on_batch`: batch form: compared bit for bit with the scalar fixture rows in tests/batch.rs
