# Post-Newtonian terms of orbits near a black hole (Rust)

Module `orbit`. Each function has `name`, `name_u` and `name_propagate`; `name_with` exists for each function that
uses a constant of the settings. No batch function, no `_budget` form, no new setting and no new calibration set (so
`docs/pages/settings.md` and `docs/pages/calibrations.md` are unchanged).

## New signatures

- `orbital_period_yr(mass_msun, semi_major_axis_au) -> Result<f64, Error>`
- `eccentric_anomaly_rad(mean_anomaly_rad, eccentricity) -> Result<f64, Error>`
- `true_anomaly_rad(eccentric_anomaly_rad, eccentricity) -> Result<f64, Error>`
- `sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad) -> Result<f64, Error>`
- `sky_offset_east_arcsec(` same arguments `) -> Result<f64, Error>`
- `radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad) -> Result<f64, Error>`
- `schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity) -> Result<f64, Error>`
- `relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad) -> Result<f64, Error>`
- `roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad) -> Result<f64, Error>`
- `shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad) -> Result<f64, Error>`

## Sources

No document was fetched. Each function is derived from its definition (`read: none`, `locator: missing`); no
constant was fitted or typed from memory. The constants come from `Settings` (`solar_mass_parameter`,
`astronomical_unit`, `speed_of_light`, `julian_year`).

## Accuracy (tests/orbit.rs, fixtures from tools/oracle/orbit.py, mpmath 50 digits)

- Values agree with the generator to a relative 1e-12; gradients to a relative 1e-8 (the generator differentiates
  numerically; the crate uses exact formulas).
- Kepler's equation: `E - e sin E` returns `m` to 1e-13 (relative to `max(|m|, 1)`) for `e` from 0 to 0.999999 and
  `m` near 0 and pi; `E(m + 2 pi) = E(m) + 2 pi`; `E(0) = 0`, `E(pi) = pi`, `E = m` at `e = 0`. The 100-step limit is
  not reached in any test.
- `radial_velocity_km_s` equals `dz/dt` from `dz/dE` and `dE/dt` (relative 1e-9); `relativistic_redshift` equals
  `G M / (r c^2) + v^2 / (2 c^2)` with `v^2` from the three coordinates (relative 1e-9).
- `schwarzschild_precession_rad` against the exact Schwarzschild orbit: relative difference 1.2 % at
  `a c^2 / (G M) = 1e5` and 0.01 % at 1e7, so it goes to the first order as the ratio grows.
- The sum of the squares of north, east and `c` times the Roemer delay is `r^2`; the two forms of the Shapiro delay
  agree (relative 1e-12); the period of 1 solar mass at 1 au is between 1.0000 and 1.0001 yr.
- Monte Carlo (fixed seed, 20000 draws): standard deviation of the propagated form within 4 % for the radial
  velocity, the eccentric anomaly (correlated inputs) and the north offset.

## Left out

Nothing of the work list. The Shapiro delay is the first order with no bending of the path, and the radial velocity
has no relativistic term and no light travel time, as the task says.
