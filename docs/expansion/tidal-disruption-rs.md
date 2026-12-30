# Expansion note: BLACKHOLE-TIDAL-DISRUPTION-RS

The four documents are in `docs/sources/` (sha256 in `PROVENANCE.md`). The code was written from the equations of the
task text; the planner records were not compared with the papers (`read: none`, `locator: missing`). Functions b, f, g,
i and j were derived from their definitions. All ten functions of the work list exist; nothing is left out.

## New signatures

All in `Result<f64, Error>`, in module `tde`. Each has `_with(settings, ...)`, `_u(settings, Measured...)` and
`_propagate(settings, values, std_devs, correlation)`.

- `tde::tidal_radius(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)`
- `tde::hills_mass_msun(star_mass_msun, star_radius_rsun)`
- `tde::debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun)`
- `tde::super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun)`

New settings: `tidal_radius_structure_factor`, `hills_critical_radius_rg`, `debris_energy_spread_factor`,
`bound_debris_fraction`, `fallback_decay_index` (all exact). `electron_mean_molecular_weight` and
`eddington_rate_efficiency` are reused.

## Measured accuracy

- Values and exact derivatives equal the mpmath generator `tools/oracle/tde.py` (50 digits, 37 rows in
  `tests/data/tde.tsv`) within 1e-12 (values) and 1e-8 (derivatives).
- For `M = 1e6`, `m = 1`, `R = 1`: `fallback_time_yr` is within 3 % of the rounded 3.5e6 s of record
  `stone_metzger16_fallback_time`; the Eddington ratio of the peak is between 130 and 138 (the record gives 133);
  `super_eddington_end_time_yr` is within 5 % of the rounded 6.6e7 s of record `stone_metzger16_eddington_duration`.
- The integral of the rate from `t_fb` to infinity equals `w m` to 1e-6 for `n = 5/3` and `n = 1.4`; the Hills mass
  identity holds to 1e-12 also for changed settings; a Monte Carlo check (fixed seed, 20000 draws) agrees with the
  propagated standard deviation within 4 %.

## Notes

- The seam at `t = t_fb` of `fallback_rate_msun_yr_u` and `_propagate` treats the time and `t_fb` as independent when it
  tests the 2-standard-deviation window.
- The functions do not compare `M` with the Hills mass; the results of f to j have no meaning for a star swallowed whole.
