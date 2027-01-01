<!-- user-page -->
# ricemath.blackhole for MATLAB and GNU Octave

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

This package gives the functions of the ricemath-blackhole library to MATLAB and GNU Octave: Kerr orbits,
accretion, winds, sub-grid models, tidal disruption, binaries, gravitational waves, remnants and orbits. The
functions call the C library of ricemath-blackhole, so a result has the same bits as the result of the Rust
library. Each function works on arrays, element by element, and can give an uncertain result.

## Install

Build the C library, then build the gateway with `matlab/build.sh`. The script uses `mkoctfile` of GNU Octave and
prints the folder where it wrote `rmb_mex`. Then put two folders on the path: the folder `matlab/` of the
source and the folder that the script printed.

```sh
cargo build --release -p ricemath-blackhole-capi
RMB_CAPI_LIB=target/release/libricemath_blackhole_capi.a sh matlab/build.sh /tmp/rmb
```

```matlab
addpath('matlab'); addpath('/tmp/rmb');
```

## Example

```matlab
v = ricemath.blackhole.kerr_isco_radius_rg([0 0.5 1]);
fprintf('%.4f %.4f %.4f\n', v);
[v, u] = ricemath.blackhole.kerr_isco_radius_rg(0.5, struct('std_dev', 0.01));
fprintf('%.4f +- %.4f\n', v, u.std_dev);
try
  ricemath.blackhole.kerr_isco_radius_rg(2);
catch err
  disp(err.identifier);
  disp(err.message);
end
```

```text
6.0000 4.2330 1.0000
4.2330 +- 0.0391
ricemath:blackhole:OutOfRange
OutOfRange: the argument is outside its range (spin) (element 1)
```

## How to read an error

An error has the identifier `ricemath:blackhole:<kind>`. The message gives the kind, the reason, the name of the
argument in brackets and, for an array, the number of the element that failed. The kinds are `BadArgument`,
`OutOfRange`, `NotFinite`, `BadStdDev`, `BadCorrelation`, `Unavailable`, `UnknownKey`, `UnknownSet`, `BadNumber`,
`NegativeStdDev`, `BadSyntax`, `TooDeep`, `DuplicateKey`, `DuplicateSection`, `NotSupported` and `Io`. An error
does not stop MATLAB or Octave: use `try` and `catch`.

## How to give an uncertainty

The last argument of each function is an optional struct `opts`. With the second output, the function gives the
uncertain result. `opts.std_dev` is a struct with the name of an argument and its standard deviation (a missing
name is 0). A function with one argument also takes a number. The second output has the fields `std_dev` and
`warning` (an empty text, or `NEAR_LIMIT` or `OUTSIDE_CALIBRATION` with the name of the input).

```matlab
[v, u] = ricemath.blackhole.tde_tidal_radius(1e6, 1, 1, struct('std_dev', struct('mass_msun', 1e4)));
```

The function with the ending `_propagate` takes numbers (not arrays) and `opts.correlation`, a square matrix with
one row for each argument. Its second output has the fields `std_dev`, `gradient` and `warning`.

## Settings

A function that uses a constant of a paper reads it from the settings. Give other settings with `opts.settings`:
a settings object, or a cell array of key and value pairs.

| Function | Use |
|---|---|
| `ricemath.blackhole.settings(key, value, ...)` | a copy of the default settings with keys replaced |
| `ricemath.blackhole.settings_from_file(path)` | the defaults with a YAML file applied |
| `ricemath.blackhole.settings_from_env()` | the defaults with the variables `RICEMATH_BLACKHOLE_*` applied |
| `ricemath.blackhole.set_default_settings(s)` | the settings that all calls use from now on |
| `ricemath.blackhole.settings_set(s, key, value)` | a number, `[value std_dev]`, or the name of a set |
| `ricemath.blackhole.settings_get(s, key)` | `[value std_dev]` |
| `ricemath.blackhole.settings_validate(s)` | validate settings; raise an error for invalid settings |
| `ricemath.blackhole.settings_yaml(s)` | the settings as YAML text |
| `ricemath.blackhole.describe_settings(s)` | the key, value, unit, citation and meaning of each setting |

At load time the default settings are the defaults of the library, then the file that the variable
`RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`.

## Batch calls

The array forms below provide the batch operations. They preserve the input shape and accept scalar
broadcasting. The `_with` settings are given as `opts.settings`. A bad element raises an error naming its
index; these calls return an array on success rather than the C batch status and partially filled output.

| C header function | MATLAB array function |
|---|---|
| `batch_gw_frequency_hz_with` | `ricemath.blackhole.gw_gw_frequency_hz` |
| `batch_horizon_radius_rg` | `ricemath.blackhole.kerr_horizon_radius_rg` |
| `batch_isco_efficiency` | `ricemath.blackhole.kerr_isco_efficiency` |
| `batch_isco_radius_rg` | `ricemath.blackhole.kerr_isco_radius_rg` |
| `batch_orbital_frequency_hz_with` | `ricemath.blackhole.kerr_orbital_frequency_hz` |
| `batch_photon_orbit_radius_rg` | `ricemath.blackhole.kerr_photon_orbit_radius_rg` |
| `batch_strain_amplitude_face_on_with` | `ricemath.blackhole.gw_strain_amplitude_face_on` |

## Functions

The name of a function is the module and the function, for example `ricemath.blackhole.kerr_isco_radius_rg`.
The inputs have the units in their names; a name with no unit is in SI or has no dimension. A function that
has a `_propagate` form has the file with this ending.

| Function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `kerr_gravitational_radius` (and `_propagate`) | mass_msun | mass in solar masses; result in metres | `G M / c^2` in metres | mass above 0 |
| `kerr_horizon_radius_rg` (and `_propagate`) | spin | spin has no unit; result in G M / c^2 | `1 + sqrt((1 - a)(1 + a))` | spin -1 to 1 |
| `kerr_isco_efficiency` (and `_propagate`) | spin | spin has no unit; result has no unit | radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included | spin -1 to 1 |
| `kerr_isco_radius_rg` (and `_propagate`) | spin | spin has no unit; result in G M / c^2 | innermost stable circular orbit | spin -1 to 1 |
| `kerr_orbit_specific_energy` (and `_propagate`) | spin, radius_rg | spin has no unit; radius in G M / c^2; result in units of the rest-mass energy | energy per unit of rest-mass energy (above 1 is unbound) | radius above the photon orbit |
| `kerr_orbital_frequency_hz` (and `_propagate`) | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | frequency for a distant observer, in hertz | radius above the photon orbit |
| `kerr_photon_orbit_radius_rg` (and `_propagate`) | spin | spin has no unit; result in G M / c^2 | circular photon orbit | spin -1 to 1 |
| `kerr_radial_epicyclic_frequency_hz` (and `_propagate`) | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | radial epicyclic frequency; 0 at the ISCO | radius at or above the ISCO |
| `kerr_spin_from_isco_efficiency` (and `_propagate`) | efficiency | efficiency has no unit; result is the spin | inverse of `isco_efficiency`, closed form | `1 - sqrt(25/27)` to `1 - sqrt(1/3)` |
| `kerr_vertical_epicyclic_frequency_hz` (and `_propagate`) | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | vertical epicyclic frequency | radius above the photon orbit |
| `accretion_bondi_accretion_rate_msun_yr` (and `_propagate`) | mass_msun, density, sound_speed, adiabatic_index | mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year | `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole | as above |
| `accretion_bondi_eigenvalue` (and `_propagate`) | adiabatic_index | no unit | factor lambda of the largest steady spherical inflow | 1 to 5/3 |
| `accretion_bondi_hoyle_lyttleton_rate_msun_yr` (and `_propagate`) | mass_msun, density, sound_speed, relative_speed | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue | speed 0 or more |
| `accretion_bondi_radius` (and `_propagate`) | mass_msun, sound_speed | mass in solar masses; sound speed in m/s; result in metres | `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives | both above 0 |
| `accretion_disc_viscous_time_yr` (and `_propagate`) | mass_msun, radius_rg, viscosity_alpha, aspect_ratio | mass in solar masses; radius in G M / c^2; result in Julian years | `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time | alpha and aspect ratio above 0, at most 1 |
| `accretion_eddington_accretion_rate_msun_yr` (and `_propagate`) | mass_msun | mass in solar masses; result in solar masses for each year | Eddington luminosity over `eddington_rate_efficiency c^2` | mass above 0 |
| `accretion_eddington_luminosity_erg_s` (and `_propagate`) | mass_msun | mass in solar masses; result in erg/s | `4 pi G M m_p c mu_e / sigma_T` in erg/s | mass above 0 |
| `accretion_thin_disc_flux` (and `_propagate`) | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2 | energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction | rate 0 or more, inner radius 1 or more, radius at least the inner radius |
| `accretion_thin_disc_temperature` (and `_propagate`) | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | as thin_disc_flux; result in K | effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0 | as the flux |
| `accretion_toomre_q_gas` (and `_propagate`) | sound_speed, epicyclic_frequency, surface_density | sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit | `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances | each above 0 |
| `winds_energy_driven_outflow_speed_km_s` (and `_propagate`) | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index | sigma in km/s; result in km/s | the shell speed times `(gamma + 1) / 2`, in km/s; the index has no default, 5/3 is a monatomic gas | as above; index 1 to 5/3 |
| `winds_energy_driven_shell_speed_km_s` (and `_propagate`) | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio | sigma in km/s; result in km/s | `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, `eta` = `radiative_efficiency`, `q = f_c / f_g` | each above 0 |
| `winds_momentum_driven_critical_mass_msun` (and `_propagate`) | velocity_dispersion_km_s, gas_fraction | sigma in km/s; result in solar masses | `f_g kappa sigma^4 / (pi G^2)` in solar masses, `kappa = sigma_T / (m_p mu_e)` | sigma above 0; gas fraction above 0, at most 1 |
| `subgrid_black_hole_growth_rate_msun_yr` (and `_propagate`) | accretion_rate_msun_yr | solar masses for each year | `(1 - eps_r) Mdot` in solar masses for each year, `eps_r` of the set `thermal_feedback` | rate 0 or larger |
| `subgrid_capped_bondi_rate_msun_yr` (and `_propagate`) | mass_msun, density, sound_speed, relative_speed, boost_factor | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | the smaller of `boost_factor` times the Bondi-Hoyle-Lyttleton rate and the Eddington accretion rate, in solar masses for each year; density in kg/m^3, speeds in m/s | each above 0; `relative_speed` 0 or larger |
| `subgrid_density_boost_factor` (and `_propagate`) | hydrogen_density_cm3 | n in hydrogen atoms for each cm^3; no unit for the result | 1 at and below the threshold `n*`, else `(n / n*)^slope`, with the set `density_boost` (default `bs09_boost`); continuous at `n*`, derivative not (seam) | density above 0, in hydrogen atoms for each cm^3 |
| `subgrid_rotation_limited_accretion_factor` (and `_propagate`) | sound_speed, rotation_speed, viscosity_parameter | speeds in one unit; no unit for the result | `min(1, (c_s / V_phi)^3 / C_visc)`; `C_visc` has no default (record `eagle_parameters` lists the values of three simulations) | each above 0 |
| `subgrid_thermal_feedback_power_erg_s` (and `_propagate`) | accretion_rate_msun_yr | Mdot in solar masses for each year; result in erg/s | `eps_f eps_r Mdot c^2` in erg/s, set `thermal_feedback` (default `bs09_feedback`); `Mdot` is the flow to the hole before the radiated part is taken off | rate 0 or larger, in solar masses for each year |
| `tde_debris_energy_spread` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in J/kg | `k G M R / r_t^2` in J/kg; it does not depend on the penetration factor | each above 0 |
| `tde_fallback_rate_msun_yr` (and `_propagate`) | time_yr, mass_msun, star_mass_msun, star_radius_rsun | time in years, star arguments as tidal_radius; result in solar masses for each year | the peak times `(t / t_fb)^(-n)`; 0 before `t_fb` | each above 0 |
| `tde_fallback_time_yr` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in Julian years | `2 pi G M / (2 d_eps)^(3/2)` in years | each above 0 |
| `tde_hills_mass_msun` (and `_propagate`) | star_mass_msun, star_radius_rsun | star mass in solar masses, radius in solar radii; result in solar masses | the black hole mass at which `r_t = x G M / c^2`, `x` = `hills_critical_radius_rg`, in solar masses; a Newtonian estimate with no spin | each above 0 |
| `tde_peak_fallback_eddington_ratio` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | the peak over `L_Edd / (q c^2)` | each above 0 |
| `tde_peak_fallback_rate_msun_yr` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in solar masses for each year | `(n - 1) w m / t_fb` in solar masses for each year | each above 0 |
| `tde_penetration_factor` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius | star arguments as tidal_radius; pericentre_radius in metres; result has no unit | `r_t / r_p`, `r_p` in metres; some papers (for example Lodato, King and Pringle 2009) use the inverse ratio | each above 0 |
| `tde_super_eddington_end_time_yr` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in years | `t_fb` times the ratio to the power `1/n`, in years | each above 0; ratio of the peak at least 1, else `OutOfRange(mass_msun)` |
| `tde_tidal_radius` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | masses in solar masses, radius in solar radii; result in metres | `R (eta^2 M / m)^(1/3)` in metres | each above 0 |
| `tde_tidal_radius_rg` (and `_propagate`) | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | `r_t c^2 / (G M)` | each above 0 |
| `binary_chirp_mass_msun` (and `_propagate`) | mass1_msun, mass2_msun | masses and result in solar masses | `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses; a detector measures this times `(1 + z)` | each mass above 0, else `OutOfRange` |
| `binary_eccentricity_enhancement` (and `_propagate`) | eccentricity | no unit | `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)`, the orbit average of the radiated power per power of the circular orbit with the same `a`; `da/dt = -(64/5) G^3 m1 m2 M F / (c^5 a^3)` | `0 <= e < 1`, else `OutOfRange(eccentricity)` |
| `binary_merger_time_yr` (and `_propagate`) | mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity | masses in solar masses, a in parsec; result in years | `T = T_c (1 + sum of three terms c e^n) (1 - e^2)^(7/2)` in years, `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`; at `e = 0` it is `T_c` and does not use the set | masses and `a` above 0, `0 <= e < 1`; warning `outside_calibration` above `e = 0.99999` |
| `binary_stellar_hardening_time_yr` (and `_propagate`) | semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate | a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years | `a / abs(da/dt) = sigma / (G rho H a)` in years, `H` defined by `d(1/a)/dt = G rho H / sigma`, no default for `H` | each above 0 |
| `gw_background_characteristic_strain` (and `_propagate`) | frequency_hz, amplitude, reference_frequency_hz, spectral_exponent | frequencies in hertz; amplitude and result have no unit | `h_c = A (f / f_ref)^alpha` | frequencies and amplitude above 0, exponent any finite number |
| `gw_gw_frequency_hz` (and `_propagate`) | orbital_period_yr, redshift | period in years (frame of the source), result in hertz | `2 / (P (1 + z))` in hertz, the second harmonic; `P` in the frame of the source | period above 0, redshift at least 0 |
| `gw_hellings_downs` (and `_propagate`) | separation_rad | angle in radians; result has no unit | `1/2 - x/4 + (3/2) x ln(x)`, `x = sin^2(angle / 2)` | angle from 0 to pi |
| `gw_strain_amplitude_face_on` (and `_propagate`) | chirp_mass_msun, gw_frequency_hz, distance_mpc | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit | `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)`, each polarisation of a circular binary seen face-on | each above 0 |
| `remnant_final_mass_fraction` (and `_propagate`) | mass_ratio, spin1_parallel, spin2_parallel | dimensionless | `M_f / (m1 + m2) = 1 - E_rad / M`; here `at` has the denominator `(1 + q)^2` | as `final_spin_aligned` |
| `remnant_final_spin` (and `_propagate`) | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad | dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less) | the length of `chit + nu l L`, at most 1 | spins 0 to 1, tilts 0 to pi, `delta_phi_rad` any finite number |
| `remnant_final_spin_aligned` (and `_propagate`) | mass_ratio, spin1_parallel, spin2_parallel | dimensionless; negative is opposite to L | the final spin with a sign (negative: opposite to `L`); `at = (chi1 + q^2 chi2) / (1 + q^2)`; 1 with its sign when the formula gives a length above 1 | `q` in (0, 1], spins -1 to 1 |
| `remnant_qnm_frequency_hz` (and `_propagate`) | mode_key, mass_final_msun, spin_final | mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz | `f = F c^3 / (2 pi G M_f)` in hertz, `F = f1 + f2 (1 - j)^f3` | mass above 0, `0 <= spin_final < 1`; warning `outside_calibration` above 0.99 |
| `remnant_qnm_quality_factor` (and `_propagate`) | mode_key, spin_final | dimensionless | `Q = q1 + q2 (1 - j)^q3`; the damping time of the amplitude is `Q / (pi f)` | `0 <= spin_final < 1`; no `_with` form (no constant) |
| `remnant_recoil_speed_km_s` (and `_propagate`) | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad | km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L) | the recoil speed in km/s; `phase_rad` is the angle `Theta` of the paper: it is not known for a real merger, so the user draws it (the paper takes it uniform from 0 to pi); pi/2 removes the part along `L` | as `final_spin`; `phase_rad` any finite number |
| `orbit_eccentric_anomaly_rad` (and `_propagate`) | mean_anomaly_rad, eccentricity | radians | the solution `E` of `E - e sin E = m`; `E - m` is periodic in `m` | `m` finite, `0 <= e < 1` |
| `orbit_orbital_period_yr` (and `_propagate`) | mass_msun, semi_major_axis_au | mass in solar masses, a in au; result in Julian years | `2 pi sqrt(a^3 / (G M))` in years; `M` is the sum of both masses when the second body is not light | both above 0 |
| `orbit_radial_velocity_km_s` (and `_propagate`) | mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer | `dz/dt = K (cos(w + f) + e cos w)` in km/s, positive away from the observer; Newtonian, no light travel time | see the module text |
| `orbit_relativistic_redshift` (and `_propagate`) | mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad | mass in solar masses, a in au; result has no dimension | `(G M / c^2) (2/r - 1/(2a))`, no dimension, always positive; `c` times it is added to the radial velocity | as above, `E` finite |
| `orbit_roemer_delay_s` (and `_propagate`) | semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | a in au, angles in radians; result in seconds | `z / c` in seconds at emission; positive when the star is farther away than the hole | see the module text |
| `orbit_schwarzschild_precession_rad` (and `_propagate`) | mass_msun, semi_major_axis_au, eccentricity | mass in solar masses, a in au; result in radians | `6 pi G M / (c^2 a (1 - e^2))` radians per orbit, first post-Newtonian order, no spin | mass, `a` above 0, `0 <= e < 1` |
| `orbit_shapiro_delay_s` (and `_propagate`) | mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, angles in radians; result in seconds | `-(2 G M / c^3) ln((r - z) / a)` in seconds, relative to a point with `r - z = a`; it can be negative; first order | `NotFinite` when `r - z` is 0 or less |
| `orbit_sky_offset_east_arcsec` (and `_propagate`) | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | east offset (right ascension times cos(declination)), same arguments | same |
| `orbit_sky_offset_north_arcsec` (and `_propagate`) | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | north offset in arcseconds | `a` above 0, `0 <= e < 1`, `0 <= i <= pi`, other angles finite |
| `orbit_true_anomaly_rad` (and `_propagate`) | eccentric_anomaly_rad, eccentricity | radians | `f`, in the same turn as `E` | `E` finite, `0 <= e < 1` |

## Release notes

Version 0.1.0: the first release. All functions of the C library, the uncertain results, the `_propagate`
forms and the settings.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## C number forms

- `accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `accretion_thin_disc_flux_f32`: the forms of this language come with its own task
- `accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
- `accretion_thin_disc_flux_i64`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
- `accretion_toomre_q_gas_f32`: the forms of this language come with its own task
- `accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
- `accretion_toomre_q_gas_i64`: the forms of this language come with its own task
- `accretion_bondi_radius_f32`: the forms of this language come with its own task
- `accretion_bondi_radius_ratio`: the forms of this language come with its own task
- `accretion_bondi_radius_i64`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
- `binary_chirp_mass_msun_f32`: the forms of this language come with its own task
- `binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
- `binary_chirp_mass_msun_i64`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
- `binary_merger_time_yr_f32`: the forms of this language come with its own task
- `binary_merger_time_yr_ratio`: the forms of this language come with its own task
- `binary_merger_time_yr_i64`: the forms of this language come with its own task
- `binary_merger_time_yr_with_f32`: the forms of this language come with its own task
- `binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
- `binary_merger_time_yr_with_i64`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
- `gw_gw_frequency_hz_f32`: the forms of this language come with its own task
- `gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
- `gw_gw_frequency_hz_i64`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
- `gw_background_characteristic_strain_f32`: the forms of this language come with its own task
- `gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
- `gw_background_characteristic_strain_i64`: the forms of this language come with its own task
- `gw_hellings_downs_f32`: the forms of this language come with its own task
- `gw_hellings_downs_ratio`: the forms of this language come with its own task
- `gw_hellings_downs_i64`: the forms of this language come with its own task
- `kerr_gravitational_radius_f32`: the forms of this language come with its own task
- `kerr_gravitational_radius_ratio`: the forms of this language come with its own task
- `kerr_gravitational_radius_i64`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
- `kerr_isco_radius_rg_f32`: the forms of this language come with its own task
- `kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_isco_radius_rg_i64`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
- `kerr_isco_efficiency_f32`: the forms of this language come with its own task
- `kerr_isco_efficiency_ratio`: the forms of this language come with its own task
- `kerr_isco_efficiency_i64`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
- `orbit_orbital_period_yr_f32`: the forms of this language come with its own task
- `orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
- `orbit_orbital_period_yr_i64`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
- `orbit_relativistic_redshift_f32`: the forms of this language come with its own task
- `orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
- `orbit_relativistic_redshift_i64`: the forms of this language come with its own task
- `orbit_roemer_delay_s_f32`: the forms of this language come with its own task
- `orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
- `orbit_roemer_delay_s_i64`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
- `remnant_final_spin_aligned_f32`: the forms of this language come with its own task
- `remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
- `remnant_final_spin_aligned_i64`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
- `remnant_final_spin_f32`: the forms of this language come with its own task
- `remnant_final_spin_ratio`: the forms of this language come with its own task
- `remnant_final_spin_i64`: the forms of this language come with its own task
- `remnant_final_spin_with_f32`: the forms of this language come with its own task
- `remnant_final_spin_with_ratio`: the forms of this language come with its own task
- `remnant_final_spin_with_i64`: the forms of this language come with its own task
- `remnant_final_mass_fraction_f32`: the forms of this language come with its own task
- `remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
- `remnant_final_mass_fraction_i64`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
- `subgrid_density_boost_factor_f32`: the forms of this language come with its own task
- `subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
- `subgrid_density_boost_factor_i64`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_tidal_radius_f32`: the forms of this language come with its own task
- `tde_tidal_radius_ratio`: the forms of this language come with its own task
- `tde_tidal_radius_i64`: the forms of this language come with its own task
- `tde_tidal_radius_rg_f32`: the forms of this language come with its own task
- `tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
- `tde_tidal_radius_rg_i64`: the forms of this language come with its own task
- `tde_penetration_factor_f32`: the forms of this language come with its own task
- `tde_penetration_factor_ratio`: the forms of this language come with its own task
- `tde_penetration_factor_i64`: the forms of this language come with its own task
- `tde_hills_mass_msun_f32`: the forms of this language come with its own task
- `tde_hills_mass_msun_ratio`: the forms of this language come with its own task
- `tde_hills_mass_msun_i64`: the forms of this language come with its own task
- `tde_debris_energy_spread_f32`: the forms of this language come with its own task
- `tde_debris_energy_spread_ratio`: the forms of this language come with its own task
- `tde_debris_energy_spread_i64`: the forms of this language come with its own task
- `tde_fallback_time_yr_f32`: the forms of this language come with its own task
- `tde_fallback_time_yr_ratio`: the forms of this language come with its own task
- `tde_fallback_time_yr_i64`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
