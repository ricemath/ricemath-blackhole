<!-- user-page -->
# ricemath_blackhole (Fortran)

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Fortran module for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid models, tidal disruption,
binaries, gravitational waves, remnants and orbits. The functions call the C library of ricemath-blackhole, so
a Fortran result has the same value as the Rust result. The module is `ricemath_blackhole`. It needs
gfortran (Fortran 2018) and the Fortran package manager `fpm`.

## Install

Build the C library, then build the package from the folder `fortran/` of the source folder:

```sh
cargo build --release -p ricemath-blackhole-capi
cd fortran
fpm build --link-flag "-L../target/release"
```

The file `fpm.toml` links the static file `libricemath_blackhole_capi.a`. To use the module in a program,
add `use ricemath_blackhole`. The package gives the module `ricemath_blackhole` and the Fortran modules that it needs.

## Use

A function has the name of its module and its function: `kerr_isco_radius_rg`, `accretion_eddington_luminosity_erg_s`.
Each function has these forms under one name:

- Real arguments (`real(dp)`) give a real result.
- Arguments of the type `measured` (a value and a standard deviation) give a result of the type `uncertain`.
- The name with `_propagate` gives the result and the gradient for a vector of values.

A function that uses a constant of a paper has the optional argument `settings`. A function of the module
`remnant` that uses a quasinormal mode has the text argument `mode_key` first, for example `berti06_l2_m2_n0`.
The kind `dp` is `real(c_double)`. All arguments use SI units, or the unit that the name of the argument gives
(`mass_msun`, `radius_rg`).

```fortran
program readme_example
  use ricemath_blackhole
  implicit none
  type(settings_t) :: s
  type(uncertain) :: r
  real(dp) :: lum
  integer :: stat
  character(len=120) :: errmsg

  ! A plain call: the radius of the innermost stable circular orbit of a black hole with spin 0.5.
  print "(a,f10.6)", "isco radius (r_g): ", kerr_isco_radius_rg(0.5_dp)

  ! A call with an uncertainty: the spin is 0.5 with a standard deviation of 0.01.
  r = kerr_isco_radius_rg(measured(0.5_dp, 0.01_dp))
  print "(a,f10.6,a,f10.6)", "isco radius (r_g): ", r%value, " +- ", r%std_dev

  ! A call with a settings value: another speed of light, for the example only.
  s = settings_defaults()
  call settings_set(s, "constants.speed_of_light", 3.0e8_dp)
  lum = accretion_eddington_luminosity_erg_s(1.0e8_dp, settings=s)
  print "(a,es12.5)", "eddington luminosity (erg/s): ", lum

  ! An error: the spin must lie between -1 and 1.
  r = kerr_isco_radius_rg(measured(2.0_dp, 0.0_dp), stat=stat, errmsg=errmsg)
  print "(a,i0)", "stat: ", stat
  print "(a)", trim(errmsg)
end program readme_example
```

The output of this program is:

```text
isco radius (r_g):   4.233003
isco radius (r_g):   4.233003 +-   0.039148
eddington luminosity (erg/s):  1.25794E+46
stat: 10
OutOfRange (spin): the argument is outside its range
```

## Errors

Each function has the optional arguments `stat` and `errmsg`. After a good call `stat` is 0. After an error `stat`
is the status of the C library, the result is not a number (nan), and `errmsg` is the kind, the name of the
argument in brackets, and the reason. The program does not stop. The function `error_kind_name(stat)` gives the
kind as text. The constants of the statuses are `rmb_error_out_of_range` (10), `rmb_error_not_finite` (11),
`rmb_uncertain_bad_std_dev` (20), `rmb_uncertain_bad_correlation` (21), `rmb_uncertain_unavailable` (22) and
`rmb_config_unknown_key` (30) up to `rmb_config_not_supported` (39).
When the call has no `stat`, an error stops the program with the message.

## Uncertainty

Give an input as `measured(value, std_dev)`. The standard deviation is 0 or more. The result is `uncertain` with
`value`, `std_dev`, `warning_kind` (`rmb_warning_none`, `rmb_warning_near_limit` or `rmb_warning_outside_calibration`)
and `warning_input` (the name of the input that caused the warning). The inputs are independent. To give the
correlation of the inputs, add the argument `correlation`, a square matrix with one row for each input.
The `_propagate` form takes the vectors `values` and `std_devs`, the optional `correlation`, and gives
the `gradient` of the result for each input. See `spec/uncertainty.md`.

## Settings

A constant of a paper is a setting. `settings_defaults()` gives the built-in settings. `settings_package()` gives a
copy of the settings of the package. They are: the built-in settings, then the file that the variable
`RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`, read at the first call. No other file is read.
The C library parses the text.

```fortran
type(settings_t) :: s
s = settings_defaults()
call settings_set(s, "constants.speed_of_light", 3.0e8_dp)
call set_default_settings(s)
```

| Function | Use |
|---|---|
| `settings_defaults()` | the built-in settings |
| `settings_package()` | a copy of the settings of the package |
| `settings_from_file(path)` | the built-in settings, then the YAML file |
| `settings_from_env()` | the built-in settings, then the variables `RICEMATH_BLACKHOLE_*` |
| `settings_apply_yaml(s, text)` | apply YAML text to `s` (optional `applied`, `line`) |
| `settings_apply_env_text(s, text)` | apply the text of a `.env` file to `s` |
| `settings_set(s, key, value, std_dev)` | set one key |
| `settings_set_named(s, key, set_key)` | choose a named set, for example `codata2022_iau2015` |
| `settings_set_fraction(s, key, num, den)` | set an exact fraction |
| `settings_get(s, key)` | the value and standard deviation of a key, as `measured` |
| `settings_yaml(s)` | the settings as YAML text |
| `describe_settings(s)` | one line for each key: key, value, deviation, unit, citation, locator, text |
| `settings_validate(s)`, `settings_fingerprint(s)` | check the ranges; a number that identifies the settings |
| `set_default_settings(s)` | the settings of the package |

The keys are in `docs/pages/settings.md`; the calibration sets are in `docs/pages/calibrations.md`.

## Functions

Each function below has the three forms of "Use". The units of the arguments are in their names.

<!-- functions:start -->

### Module `kerr`

- `kerr_gravitational_radius(mass_msun)`: r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. Range: mass_msun > 0. Takes `settings`.
- `kerr_horizon_radius_rg(spin)`: 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. Range: -1 <= spin <= 1.
- `kerr_isco_efficiency(spin)`: 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. Range: -1 <= spin <= 1.
- `kerr_isco_radius_rg(spin)`: r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. Range: -1 <= spin <= 1.
- `kerr_orbit_specific_energy(spin, radius_rg)`: (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. Range: -1 <= spin <= 1; radius above the photon orbit; a value above 1 is an unbound orbit.
- `kerr_orbital_frequency_hz(mass_msun, spin, radius_rg)`: c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. Range: mass_msun > 0; -1 <= spin <= 1; radius above the photon orbit. Takes `settings`.
- `kerr_photon_orbit_radius_rg(spin)`: 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. Range: -1 <= spin <= 1.
- `kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg)`: orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. Range: mass_msun > 0; -1 <= spin <= 1; radius at or above the ISCO. Takes `settings`.
- `kerr_spin_from_isco_efficiency(efficiency)`: r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. Range: 1 - sqrt(25/27) <= efficiency <= 1 - sqrt(1/3).
- `kerr_vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg)`: orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. Range: mass_msun > 0; -1 <= spin <= 1; radius above the photon orbit. Takes `settings`.

### Module `accretion`

- `accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index)`: Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. Range: mass, density, sound_speed > 0; 1 <= adiabatic_index <= 5/3. Takes `settings`.
- `accretion_bondi_eigenvalue(adiabatic_index)`: ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. Range: 1 <= adiabatic_index <= 5/3 (nearest f64).
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed)`: Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Range: mass, density, sound_speed > 0; relative_speed >= 0. Takes `settings`.
- `accretion_bondi_radius(mass_msun, sound_speed)`: R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. Range: mass > 0; sound_speed > 0. Takes `settings`.
- `accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio)`: t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. Range: mass > 0; radius > 0; 0 < alpha <= 1; 0 < aspect_ratio <= 1. Takes `settings`.
- `accretion_eddington_accretion_rate_msun_yr(mass_msun)`: Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. Range: mass_msun > 0. Takes `settings`.
- `accretion_eddington_luminosity_erg_s(mass_msun)`: L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. Range: mass_msun > 0. Takes `settings`.
- `accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)`: F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. Range: mass > 0; rate >= 0; inner_radius_rg >= 1; radius_rg >= inner_radius_rg. Takes `settings`.
- `accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)`: T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. Range: as thin_disc_flux. Takes `settings`.
- `accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density)`: Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. Range: each argument > 0. Takes `settings`.

### Module `winds`

- `winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)`: v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. Range: each of the first three > 0; 1 <= adiabatic_index <= 5/3. Takes `settings`.
- `winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)`: v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. Range: each argument > 0. Takes `settings`.
- `winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction)`: M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. Range: sigma > 0; 0 < gas_fraction <= 1. Takes `settings`.

### Module `subgrid`

- `subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr)`: (1 - eps_r) Mdot. Units: solar masses for each year. Range: Mdot >= 0. Takes `settings`.
- `subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor)`: min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Range: mass, density, sound_speed, boost_factor > 0; relative_speed >= 0. Takes `settings`.
- `subgrid_density_boost_factor(hydrogen_density_cm3)`: 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. Range: n > 0. Takes `settings`.
- `subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter)`: min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. Range: each argument > 0.
- `subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr)`: eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. Range: Mdot >= 0. Takes `settings`.

### Module `tde`

- `tde_debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun)`: d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. Range: each argument > 0. Takes `settings`.
- `tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun)`: h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. Range: each argument > 0; seam at t = t_fb in the _u and _propagate forms. Takes `settings`.
- `tde_fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun)`: t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. Range: each argument > 0. Takes `settings`.
- `tde_hills_mass_msun(star_mass_msun, star_radius_rsun)`: G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. Range: each argument > 0. Takes `settings`.
- `tde_peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun)`: peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. Range: each argument > 0. Takes `settings`.
- `tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun)`: (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. Range: each argument > 0. Takes `settings`.
- `tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)`: beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. Range: each argument > 0. Takes `settings`.
- `tde_super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun)`: t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. Range: each argument > 0; the Eddington ratio of the peak at least 1. Takes `settings`.
- `tde_tidal_radius(mass_msun, star_mass_msun, star_radius_rsun)`: r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. Range: each argument > 0. Takes `settings`.
- `tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun)`: r_t c^2 / (G M). Units: as tidal_radius; result has no unit. Range: each argument > 0. Takes `settings`.

### Module `binary`

- `binary_chirp_mass_msun(mass1_msun, mass2_msun)`: Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. Range: each mass > 0.
- `binary_eccentricity_enhancement(eccentricity)`: F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. Range: 0 <= e < 1.
- `binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)`: T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. Range: masses and a > 0, 0 <= e < 1; warning outside_calibration for e outside the range of the set. Takes `settings`.
- `binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)`: a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. Range: each argument > 0. Takes `settings`.

### Module `gw`

- `gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)`: h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. Range: frequency, amplitude, reference frequency > 0; exponent any finite number.
- `gw_gw_frequency_hz(orbital_period_yr, redshift)`: f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. Range: period > 0, redshift >= 0. Takes `settings`.
- `gw_hellings_downs(separation_rad)`: Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. Range: 0 <= angle <= pi.
- `gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc)`: h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Range: each argument > 0. Takes `settings`.

### Module `remnant`

- `remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel)`: M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. Range: 0 < q <= 1; each parallel spin from -1 to 1. Takes `settings`.
- `remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad)`: chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). Range: 0 < q <= 1; spins 0 to 1; tilts 0 to pi; delta_phi any finite number. Takes `settings`.
- `remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel)`: a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. Range: 0 < q <= 1; each parallel spin from -1 to 1. Takes `settings`.
- `remnant_qnm_frequency_hz(mode_key, mass_final_msun, spin_final)`: f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. Range: mass above 0; 0 <= spin_final < 1; warning outside_calibration above the range of the mode (0.99). Takes `settings`.
- `remnant_qnm_quality_factor(mode_key, spin_final)`: Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. Range: 0 <= spin_final < 1; warning outside_calibration above the range of the mode (0.99).
- `remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad)`: v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). Range: 0 < q <= 1; spins 0 to 1; tilts 0 to pi; delta_phi_rad and phase_rad any finite number. Takes `settings`.

### Module `orbit`

- `orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity)`: E - e sin E = m. Units: radians. Range: m finite, 0 <= e < 1.
- `orbit_orbital_period_yr(mass_msun, semi_major_axis_au)`: P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. Range: mass > 0, a > 0. Takes `settings`.
- `orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)`: dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. Range: mass > 0, a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite. Takes `settings`.
- `orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)`: z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. Range: mass > 0, a > 0, 0 <= e < 1, E finite. Takes `settings`.
- `orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)`: delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite. Takes `settings`.
- `orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity)`: d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. Range: mass > 0, a > 0, 0 <= e < 1. Takes `settings`.
- `orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)`: delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. Range: mass > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite; NotFinite when the argument of the logarithm is 0 or less. Takes `settings`.
- `orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)`: east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
- `orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)`: north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
- `orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity)`: f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. Range: E finite, 0 <= e < 1.

### Batch calls

Call these subroutines with one array per input and a caller-provided `out` array.
All arrays must have the same length; empty arrays are accepted. A length error leaves
`out` unchanged. An invalid element becomes NaN; valid elements are still evaluated.
The first invalid element sets `stat` and `errmsg`, as for scalar calls.
The `_with` calls take optional `settings`; omitting it uses the package settings.

- `call batch_horizon_radius_rg(spin, out, stat, errmsg)`
- `call batch_isco_radius_rg(spin, out, stat, errmsg)`
- `call batch_photon_orbit_radius_rg(spin, out, stat, errmsg)`
- `call batch_isco_efficiency(spin, out, stat, errmsg)`
- `call batch_orbital_frequency_hz_with(mass_msun, spin, radius_rg, out, settings, stat, errmsg)`
- `call batch_gw_frequency_hz_with(orbital_period_yr, redshift, out, settings, stat, errmsg)`
- `call batch_strain_amplitude_face_on_with(chirp_mass_msun, gw_frequency_hz, distance_mpc, out, settings, stat, errmsg)`

<!-- functions:end -->

## Not offered

<!-- C number forms: generated -->

The number forms of the C library (`_f32`, `_ratio`, `_i64`):

- `rm_blackhole_accretion_eddington_luminosity_erg_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_eddington_luminosity_erg_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_eddington_luminosity_erg_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_flux_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_flux_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_flux_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_temperature_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_temperature_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_thin_disc_temperature_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_disc_viscous_time_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_disc_viscous_time_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_disc_viscous_time_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_toomre_q_gas_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_toomre_q_gas_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_toomre_q_gas_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_radius_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_radius_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_radius_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_eigenvalue_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_eigenvalue_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_eigenvalue_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_chirp_mass_msun_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_chirp_mass_msun_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_chirp_mass_msun_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_eccentricity_enhancement_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_eccentricity_enhancement_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_eccentricity_enhancement_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_merger_time_yr_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_stellar_hardening_time_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_stellar_hardening_time_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_binary_stellar_hardening_time_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_gw_frequency_hz_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_gw_frequency_hz_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_gw_frequency_hz_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_strain_amplitude_face_on_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_strain_amplitude_face_on_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_strain_amplitude_face_on_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_background_characteristic_strain_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_background_characteristic_strain_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_background_characteristic_strain_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_hellings_downs_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_hellings_downs_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_gw_hellings_downs_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_gravitational_radius_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_horizon_radius_rg_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_horizon_radius_rg_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_horizon_radius_rg_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_radius_rg_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_radius_rg_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_radius_rg_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_photon_orbit_radius_rg_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_photon_orbit_radius_rg_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_photon_orbit_radius_rg_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbit_specific_energy_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbit_specific_energy_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbit_specific_energy_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_efficiency_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_efficiency_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_isco_efficiency_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_orbital_frequency_hz_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_spin_from_isco_efficiency_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_spin_from_isco_efficiency_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_kerr_spin_from_isco_efficiency_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_orbital_period_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_orbital_period_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_orbital_period_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_eccentric_anomaly_rad_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_eccentric_anomaly_rad_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_eccentric_anomaly_rad_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_true_anomaly_rad_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_true_anomaly_rad_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_true_anomaly_rad_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_north_arcsec_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_north_arcsec_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_north_arcsec_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_east_arcsec_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_east_arcsec_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_sky_offset_east_arcsec_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_radial_velocity_km_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_radial_velocity_km_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_radial_velocity_km_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_schwarzschild_precession_rad_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_schwarzschild_precession_rad_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_schwarzschild_precession_rad_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_relativistic_redshift_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_relativistic_redshift_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_relativistic_redshift_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_roemer_delay_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_roemer_delay_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_roemer_delay_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_shapiro_delay_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_shapiro_delay_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_orbit_shapiro_delay_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_aligned_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_spin_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_final_mass_fraction_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_recoil_speed_km_s_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_frequency_hz_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_quality_factor_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_quality_factor_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_remnant_qnm_quality_factor_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_density_boost_factor_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_rg_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_rg_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_tidal_radius_rg_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_penetration_factor_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_penetration_factor_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_penetration_factor_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_hills_mass_msun_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_hills_mass_msun_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_hills_mass_msun_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_debris_energy_spread_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_debris_energy_spread_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_debris_energy_spread_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_time_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_time_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_time_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_with_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_with_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_fallback_rate_msun_yr_with_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_eddington_ratio_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_eddington_ratio_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_peak_fallback_eddington_ratio_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_super_eddington_end_time_yr_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_super_eddington_end_time_yr_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_tde_super_eddington_end_time_yr_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_i64`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_f32`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_ratio`. Reason: the forms of this language come with its own task.
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_i64`. Reason: the forms of this language come with its own task.
<!-- C number forms: end -->

## Release notes

- First version: all functions of the C library, with settings and uncertain numbers.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
