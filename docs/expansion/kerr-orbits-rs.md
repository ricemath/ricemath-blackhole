# Kerr radii, orbits and frequencies (BLACKHOLE-KERR-ORBITS-RS)

Module `kerr` (`src/kerr.rs`). All ten functions of the task are written; nothing is left out.
No setting and no calibration set is added. Each equation is derived from the definition of the function
(citation: method by name, `read: none`, `locator: missing`); no fitted constant is used.

## New signatures

Each function has the plain call, `_u` and `_propagate`. `_with` exists for the four functions that use constants.
`_propagate` is `(values: &[f64; N], std_devs: &[f64; N], correlation: Option<&[[f64; N]; N]>)`, with `settings`
first for the four functions with `_with`.

- `gravitational_radius(mass_msun) -> Result<f64, Error>`, `gravitational_radius_with(&Settings, mass_msun)`,
  `gravitational_radius_u(&Settings, Measured)`, `gravitational_radius_propagate` (N = 1)
- `horizon_radius_rg(spin)`, `horizon_radius_rg_u(Measured)`, `horizon_radius_rg_propagate` (N = 1)
- `isco_radius_rg(spin)`, `isco_radius_rg_u(Measured)`, `isco_radius_rg_propagate` (N = 1)
- `photon_orbit_radius_rg(spin)`, `photon_orbit_radius_rg_u(Measured)`, `photon_orbit_radius_rg_propagate` (N = 1)
- `orbit_specific_energy(spin, radius_rg)`, `orbit_specific_energy_u(Measured, Measured)`,
  `orbit_specific_energy_propagate` (N = 2)
- `isco_efficiency(spin)`, `isco_efficiency_u(Measured)`, `isco_efficiency_propagate` (N = 1)
- `orbital_frequency_hz(mass_msun, spin, radius_rg)`, `_with(&Settings, ...)`, `_u(&Settings, Measured x3)`,
  `_propagate(&Settings, ...)` (N = 3)
- `radial_epicyclic_frequency_hz(...)`, `_with`, `_u`, `_propagate` (same shape, N = 3)
- `vertical_epicyclic_frequency_hz(...)`, `_with`, `_u`, `_propagate` (same shape, N = 3)
- `spin_from_isco_efficiency(efficiency)`, `spin_from_isco_efficiency_u(Measured)`,
  `spin_from_isco_efficiency_propagate` (N = 1)

## Measured accuracy

Reference values: `tools/oracle/kerr.py` (mpmath, 50 digits) writes `tests/data/kerr.tsv` (595 rows). Tests:
`tests/kerr.rs`.

- Values: relative difference below 1e-14 for `isco_radius_rg` (also at spins of 1e-3, 1e-6, 1e-9 of both signs,
  where the Newton step restores the digits), below 1e-12 for the other functions.
- `radial_epicyclic_frequency_hz` loses digits under the root close to the ISCO. The test allows 1e-9 in value
  (1e-6 at spin 0.99 and above, where the ISCO is a near double root) for a radius of 1.001 times the ISCO.
- `spin_from_isco_efficiency` has an absolute error of a few 1e-16 near spin 0.
- Derivatives: relative difference below 1e-9 (1e-5 for the radial epicyclic frequency at spin 0.99 and above
  near the ISCO); close to a stationary point (the energy at the ISCO) an absolute rounding error of the size
  of the value over the input is allowed.
- Monte Carlo (fixed seed, 20000 samples): the standard deviations of `isco_radius_rg`, `isco_efficiency`
  and `orbital_frequency_hz` (correlated mass and radius) agree with `_u` and `_propagate` within 3 %.

## Choices

- The photon orbit radius at spin 1 is set to exactly 1 and the ISCO at spin 1 is exactly 1, so a radius check at
  spin 1 is the same on both.
- At the ISCO the radial epicyclic frequency is exactly 0 (a radius equal to the result of `isco_radius_rg`).
- A derivative that is infinite gives `UncertainError::Unavailable` when its input has a standard deviation above 0.
  For an exact input the gradient entry is 0 (the gradient never holds an infinite value).
- The efficiency range of `spin_from_isco_efficiency` has a slack of 8 machine epsilons at both ends, so that
  `isco_efficiency(1.0)` and `isco_efficiency(-1.0)` are accepted; the result is kept in -1 to 1.
