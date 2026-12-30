# Thin disc, Bondi flow and accretion time scales (BLACKHOLE-ACCRETION-FLOWS-RS)

Module `accretion` (`src/accretion.rs`). All ten functions of the task are written; nothing is left out.
Four settings are added (`electron_mean_molecular_weight`, `eddington_rate_efficiency`, `bondi_radius_factor`,
`bondi_hoyle_factor`), each with its line in `spec/settings.tsv`. No calibration set is added. Each equation is
derived from the definition of the function (method by name, `read: none`, `locator: missing`). The three
source documents were not fetched (offline run): their rows in `PROVENANCE.md` have `missing` for date and sha256.
The outcome of this: the settings cite the planner records, not a reading of the papers.

## New signatures

Each function has the plain call, `_with(&Settings, ...)`, `_u(&Settings, Measured ...)` and
`_propagate(&Settings, &[f64; N], &[f64; N], Option<&[[f64; N]; N]>)`. `bondi_eigenvalue` uses no setting and has no
`_with`; its `_u` and `_propagate` take no `settings`.

- `eddington_luminosity_erg_s(mass_msun)` (N = 1)
- `eddington_accretion_rate_msun_yr(mass_msun)` (N = 1)
- `thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)` (N = 4)
- `thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)` (N = 4)
- `disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio)` (N = 4)
- `toomre_q_gas(sound_speed, epicyclic_frequency, surface_density)` (N = 3)
- `bondi_radius(mass_msun, sound_speed)` (N = 2)
- `bondi_eigenvalue(adiabatic_index)` (N = 1, no `_with`)
- `bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index)` (N = 4)
- `bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed)` (N = 4)

## Measured accuracy

`tools/oracle/accretion.py` (mpmath, 50 digits, shares no code with the crate) writes `tests/data/accretion.tsv`
(321 rows). `tests/accretion.rs` compares values at relative 1e-11 and derivatives at relative 1e-8 (the oracle
differentiates numerically; the crate uses exact formulas). The flux uses `(r - r_in) / (r (1 + s))` for
`1 - s`, so it keeps its digits near the inner edge. `bondi_eigenvalue` uses a 12-term series below
`gamma - 1 = 0.01`; the series and the closed form agree to better than 3e-10 across the seam (the step of the
true function over the 2e-10 gap is about 2e-10). Checks: the Eddington luminosity of 1 solar mass is between
1.25e38 and 1.27e38 erg/s; rate times efficiency times `c^2` equals the luminosity (1e-12); the integral of the
flux is `G M Mdot / (2 R_in)` (1e-9); the maximum of the temperature is at `49/36 r_in` with `6^6/7^7` of the base
flux; the viscous time with both ends 1 gives the Kepler period; the eigenvalue equals `e^(3/2)/4`, 5/8, 1/2 and 1/4
at 1, 7/5, 3/2 and 5/3; Bondi over Bondi-Hoyle-Lyttleton with speed 0 is the eigenvalue; each setting changes only
its own results; one invalid input for each limited argument; a Monte Carlo check with a fixed seed (20000
samples, 3 % tolerance, correlated mass and rate).

## Left out and notes

- Batch forms: the batch tasks write them.
- The sound speed of `bondi_radius` is the value that the caller gives; the record evaluates it at the Bondi radius
  itself.
- The YAML text written by `Settings::yaml()` lists the set fields and the constants only; the four new flat keys are
  read by `set`, `get` and the parsers but the writer of the parser is not changed (the task says not to change it).
- `docs/sources/` has no document: the three fetches wait for the input service.
