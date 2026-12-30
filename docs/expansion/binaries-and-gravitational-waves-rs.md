# Expansion note: BLACKHOLE-BINARIES-AND-GRAVITATIONAL-WAVES-RS

The document `docs/sources/arxiv-2110.09254.pdf` (sha256 in `PROVENANCE.md`) was read again: Eq. 5 gives the terms
`0.27 e^10`, `0.33 e^20`, `0.2 e^1000` with `(1 - e^2)^(7/2)`, and the text gives a fit error below 3 % for
eccentricities from 0 to 0.99999. This equals the planner record `mandel21_merger_time_fit` (form, each coefficient,
each exponent), so the set is shipped. The other functions are derived from their definitions (`read: none`,
`locator: missing`). All eight functions of the work list exist; nothing is left out.

## New signatures

Module `binary` (`Result<f64, Error>`; each has `_u` and `_propagate`; the two with settings also `_with`):

- `binary::chirp_mass_msun(mass1_msun, mass2_msun)`
- `binary::eccentricity_enhancement(eccentricity)`
- `binary::merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)` (with `_with`)
- `binary::stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)` (with `_with`)

Module `gw`:

- `gw::gw_frequency_hz(orbital_period_yr, redshift)` (with `_with`)
- `gw::strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc)` (with `_with`)
- `gw::background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)`
- `gw::hellings_downs(separation_rad)`

The forms that use no setting take no `settings` argument (`spec/uncertainty.md` section 2). New set kind
`EccentricMergerTime` with the set `mandel21_merger_time_fit`; new setting `eccentric_merger_time` (nine slots:
`coefficient_1..3`, `exponent_1..3`, `scatter`, `valid_min.eccentricity`, `valid_max.eccentricity`; nine lines in
`spec/calibrations/shipped.tsv`). `named_set_value` and `set_named` know the kind. The batch forms are not written.

## Measured accuracy

- Values and exact derivatives equal the mpmath generator `tools/oracle/binary.py` (50 digits, 33 rows in
  `tests/data/binary.tsv`) within 1e-12 (values) and 1e-8 (derivatives).
- `eccentricity_enhancement` equals the numerical average over the true anomaly within 1e-12 (four eccentricities).
- For two masses of 1e8 solar masses, `a = 0.01` pc, `e = 0`, `merger_time_yr` is between 2.90e6 and 2.92e6 yr.
- Against the exact integral (Eq. 1 of the document; six eccentricities from 0.05 to 0.99) the fit differs by less than 3 %.
- The identity with the chirp mass and the observed frequency at `e = 0` holds to 1e-10; the decay time scale is `4 T_c`;
  the mass exchange, the density halving and the two uses of the strain amplitude agree to 1e-12.
- `hellings_downs` is 1/4 at pi, its mean over the sphere is 0 (1e-5), and it equals the Legendre series to 1e-6.
- A Monte Carlo check with a fixed seed (20000 draws) for each module agrees with the propagated standard deviation
  within 4 %.

## Notes

- The coefficients of a set are treated as independent; the shipped standard deviations are 0 (the paper prints none).
- At `e = 0` `merger_time_yr` does not use the set, and the derivative with respect to `e` is 0 there.
- The records `mandel21_circular_merger_time` and `mandel21_high_e_limit` were not requested as sets; they are not built.
