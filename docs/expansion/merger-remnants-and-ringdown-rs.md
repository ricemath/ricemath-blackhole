# Merger remnants and ringdown (Rust)

Module `remnant`. All new functions have the forms `name`, `name_u` and `name_propagate`; `name_with` exists for
each function that uses a setting (all except `qnm_quality_factor`). No batch function and no `_budget` form.

## New signatures

- `final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel) -> Result<f64, Error>`
- `final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad) -> Result<f64, Error>`
- `final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel) -> Result<f64, Error>`
- `recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad) -> Result<f64, Error>`
- `qnm_frequency_hz(mode: &QuasinormalMode, mass_final_msun, spin_final) -> Result<f64, Error>`
- `qnm_quality_factor(mode: &QuasinormalMode, spin_final) -> Result<f64, Error>`

New types: `RemnantSpin`, `RadiatedEnergy`, `Recoil`, `QuasinormalMode`; new settings fields `remnant_spin`,
`radiated_energy`, `recoil`, `quasinormal_mode`. New sets: `barausse09_spin_aligned`,
`bmr12_radiated_energy_equal_mass`, `gerosa_kesden16_kick` and seven modes `berti06_l2_m2_n0` (default),
`_l2_m2_n1`, `_l2_m2_n2`, `_l2_m1_n0`, `_l2_m0_n0`, `_l3_m3_n0`, `_l4_m4_n0` (83 lines in `shipped.tsv`).

## Sources

Each coefficient was read again in the fetched document (`docs/sources/`): the reading equals the planner record
for every number of the ten sets, so all of them are shipped. The forms `gerosa_kesden16_spin`,
`bmr12_radiated_energy_general` and `berti06_qnm_fit_form` were read in the documents and are not named sets.
`E_ISCO` is derived from the definition of a Kerr orbit (`read: none`, `locator: missing`): the radius comes from
Newton steps on `at = (sqrt(r)/3)(4 - sqrt(3 r - 2))` for `|at| < 1/2` and the closed form otherwise.

## Accuracy

- Values and exact derivatives equal the mpmath generator `tools/oracle/remnant.py` (50 digits, fixtures in
  `tests/data/remnant.tsv`): values to 1e-12 relative, derivatives to 1e-8 (the generator differentiates
  numerically; the crate uses forward-mode differentiation of the same code that gives the value).
- `E_ISCO` equals the closed form at 50 digits for ten spins from -0.9 to 0.99 (checked through the limit of a
  very small mass ratio, to 1e-6).
- A fixed-seed Monte Carlo check of `recoil_speed_km_s` agrees with `_propagate` to 4 %.

## Left out

- The other rows of the tables of Berti, Cardoso & Will (2006), as the task says.
- The records `barausse09_spin_generic`, `echeverria89_qnm_220` and the other kick records: not named by the task.
- The records give no covariance of the coefficients; the sets treat them as independent.
