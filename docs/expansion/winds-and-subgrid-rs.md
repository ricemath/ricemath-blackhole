# Expansion note: BLACKHOLE-WINDS-AND-SUBGRID-RS

The six documents are in `docs/sources/` (sha256 and terms in `PROVENANCE.md`). The calibration numbers were read
again in Booth & Schaye 2009 (Eq. 4, Eq. 6, Table 1), Dubois et al. 2012 (Section 2.1.2) and Springel, Di Matteo &
Hernquist 2005 (Eqs. 33, 34 and the text): each reading equals its planner record. The forms of a, b and c were
derived from the definitions of the functions; the rounded numbers of the papers (925 and 1230 km/s at sigma = 200 km/s;
Zubovas & King 2012 Eq. 8, King & Pounds 2015 Eqs. 48 and 50) were found in the text and agree with the tests.
Eagle (Schaye et al. 2015): the factor `(c_s/V_phi)^3 / C_visc` and the values of `C_visc` for the simulations are in
the text (Ref-L100N1504 uses 2 pi); the function has no default.

## New signatures

All in `Result<f64, Error>`. Each has `_with(settings, ...)`, `_u(settings, Measured...)` and
`_propagate(settings, values, std_devs, correlation)`, except `rotation_limited_accretion_factor` (no setting).

- `winds::momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction)`
- `winds::energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)`
- `winds::energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)`
- `subgrid::density_boost_factor(hydrogen_density_cm3)`
- `subgrid::capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor)`
- `subgrid::rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter)`
- `subgrid::thermal_feedback_power_erg_s(accretion_rate_msun_yr)`
- `subgrid::black_hole_growth_rate_msun_yr(accretion_rate_msun_yr)`

New types: `DensityBoost` (`threshold_density_cm3`, `slope`; sets `bs09_boost`, `dubois12_boost`) and `ThermalFeedback`
(`radiative_efficiency`, `coupling_efficiency`; sets `bs09_feedback`, `sdh05_feedback`). New settings:
`radiative_efficiency` (1/10, exact), `density_boost` (default `bs09_boost`), `thermal_feedback` (default `bs09_feedback`).
`named_set_value` and `Settings::set_named` know the new kinds; `spec/calibrations/shipped.tsv` has 8 lines.

## Measured accuracy

Values agree with `tools/oracle/winds.py` (mpmath, 50 digits) to 1e-12 relative; derivatives to 1e-8.
The shell speed at sigma = 200 km/s is 928.1 km/s (rounded: 925); the outflow speed is 1237.5 km/s (rounded: 1230);
both are within 2 %. Monte Carlo checks (fixed seed, 20000 draws) agree with the propagated standard deviation within
4 % for the winds, the subgrid rate and the feedback power. The density boost is 1 at and below `n*` and continuous there.

## Left out

Nothing from the work list. Two readings of note: `sdh05_feedback` eps_f is "characteristically ~ 0.05" in the paper
(shipped as 0.05); `bs09_boost` slope 2 is the fiducial beta of the paper, which also runs other values.
