<!-- user-page -->
# Excel functions for black hole formulas

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

This package gives Excel (Office.js) custom functions for the formulas of black hole theory: Kerr orbits,
accretion, winds, sub-grid models, tidal disruption, binaries, gravitational waves, merger remnants and orbits.
The functions are in the namespace `RICEMATH.BLACKHOLE`. The numbers come from the Rust library
`ricemath-blackhole`, built as WebAssembly, through the JavaScript package in `wasm/js/`.

## Install from the source folder

You need Node 22.18 or newer, `tsc` and the built file `blackhole.wasm` (`sh wasm/build.sh` writes it).

1. Build the wasm file with `sh wasm/build.sh`. The last line of the output is the path of the file.
2. Check the types: `tsc -p excel/tsconfig.json`.
3. Run the tests: `node excel/test/run.ts <wasm file> .`
4. Load `excel/generated/manifest.xml` in Excel. The file `excel/generated/functions.json` describes the functions.
   In the page of the functions, call `useWasm(...)` with the bytes of the wasm file, then `register()`.

## Example

```ts
import { readFileSync } from "node:fs";
import { FUNCTIONS, useWasm } from "./src/index.ts";

useWasm(() => readFileSync("blackhole.wasm"));
console.log(await FUNCTIONS.KERR_ISCO_RADIUS_RG(0.5));
console.log(await FUNCTIONS.KERR_GRAVITATIONAL_RADIUS_U(10, 0.5));
try {
  await FUNCTIONS.KERR_ISCO_RADIUS_RG(2);
} catch (e) {
  console.log((e as Error).message);
}
```

Output:

```text
4.233002529530825
[ [ 14766.25038050125, 738.3125190250624, '' ] ]
#NUM! OutOfRange: argument `spin` is outside its range (spin)
```

In a cell, type `=RICEMATH.BLACKHOLE.KERR_ISCO_RADIUS_RG(0.5)`.

## Ranges

If an input is a range, the function gives an array of the same size. Each cell of the array is a result or an error.
Two ranges in one call must have the same size.

## How to read an error

An error is `#NUM!` when an input is outside its range or the result is not finite. It is `#VALUE!` for each other
error: a text where a number is needed, a standard deviation that is negative, a settings text that is not valid.
The message has the kind of the error and the name of the input, for example `argument spin is outside its range`.
An error in one function does not stop Excel or the other functions.

## How to give an uncertainty

A function that ends with `_U` takes the value of each input, then the standard deviation of each input, in the
same order. It gives one row of three cells: `value`, `std_dev` and `note`. `note` is empty, `nearLimit` or
`outsideCalibration`. Two more inputs are optional: `correlation` (a square range, one row and one column for each
input) and `settings`. A standard deviation of 0 means the input is exact.
Example: `=RICEMATH.BLACKHOLE.KERR_GRAVITATIONAL_RADIUS_U(10, 0.5)`.

## Settings

A function that uses a constant of a paper takes an optional last input `settings`: YAML text in the form of
`blackhole:` followed by lines `  constants.speed_of_light: 3e8`. Without it the function uses the default settings.

| Function | What it does |
|---|---|
| `SETTINGS()` | The default settings, as YAML text. |
| `SETTINGS_DEFAULT()` | The built-in settings as YAML text, independent of `SETTINGS_SET_DEFAULT`. |
| `SETTINGS_APPLY_YAML(text, settings)` | Applies YAML to a copy of the settings and returns the new YAML text. |
| `SETTINGS_GET(key, settings)` | One row: value and standard deviation of the numeric setting. |
| `SETTINGS_SET(key, value, std_dev, settings)` | Sets a numeric value in a copy and returns YAML text; omitted `std_dev` is zero. |
| `SETTINGS_SET_FRACTION(key, numerator, denominator, settings)` | Sets an exact fraction in a copy and returns YAML text. Both integers must be exactly representable in a cell. |
| `SETTINGS_SET_NAMED(key, set_key, settings)` | Selects a named calibration or constants set in a copy and returns YAML text. |
| `SETTINGS_FINGERPRINT(settings)` | The unsigned 64-bit fingerprint as decimal text, preserving every digit. |
| `SETTINGS_VALIDATE(settings)` | `TRUE` for valid settings; invalid settings give an error. |
| `SETTINGS_FROM_YAML(text)` | Settings from the text of a settings file. Excel cannot read a file, so give its text. |
| `SETTINGS_FROM_ENV(text)` | Settings from lines `NAME=value` of the variables `RICEMATH_BLACKHOLE_*`. Excel cannot read the environment, so give the lines. |
| `SETTINGS_SET_DEFAULT(text)` | Sets the default settings for the next calls. An empty text sets the library defaults. |
| `SETTINGS_YAML(settings)` | Writes settings as YAML text. |
| `DESCRIBE_SETTINGS(settings)` | A table with the key, value and standard deviation of each setting. |

The `settings` argument is optional. Edits return a new YAML value and leave the input and worksheet default intact.
`SETTINGS_DEFAULT` always returns the built-in defaults. Formula exports ending in `_with` in C use the base
worksheet name with the optional `settings` argument. The seven C batch exports use the corresponding
worksheet function with range inputs; see the naming rows in [language coverage](../docs/language-coverage.md).

`settings_info` and `settings_info_count` are unavailable through this package because the WebAssembly backend
has no export for the C settings metadata records or their count. `DESCRIBE_SETTINGS` gives numeric values
and standard deviations; it does not provide the citation records.

The text is read by the parser of the C library. A text that is not valid gives `#VALUE!` with the kind of the error.

## Functions

Units: an input with no unit in its name is in SI units or has no dimension. Each other unit is in the name.

<!-- functions:start -->

### Module `kerr`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `KERR_GRAVITATIONAL_RADIUS` and `KERR_GRAVITATIONAL_RADIUS_U` | mass_msun | mass in solar masses; result in metres | `G M / c^2` in metres | mass above 0 |
| `KERR_HORIZON_RADIUS_RG` and `KERR_HORIZON_RADIUS_RG_U` | spin | spin has no unit; result in G M / c^2 | `1 + sqrt((1 - a)(1 + a))` | spin -1 to 1 |
| `KERR_ISCO_EFFICIENCY` and `KERR_ISCO_EFFICIENCY_U` | spin | spin has no unit; result has no unit | radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included | spin -1 to 1 |
| `KERR_ISCO_RADIUS_RG` and `KERR_ISCO_RADIUS_RG_U` | spin | spin has no unit; result in G M / c^2 | innermost stable circular orbit | spin -1 to 1 |
| `KERR_ORBIT_SPECIFIC_ENERGY` and `KERR_ORBIT_SPECIFIC_ENERGY_U` | spin, radius_rg | spin has no unit; radius in G M / c^2; result in units of the rest-mass energy | energy per unit of rest-mass energy (above 1 is unbound) | radius above the photon orbit |
| `KERR_ORBITAL_FREQUENCY_HZ` and `KERR_ORBITAL_FREQUENCY_HZ_U` | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | frequency for a distant observer, in hertz | radius above the photon orbit |
| `KERR_PHOTON_ORBIT_RADIUS_RG` and `KERR_PHOTON_ORBIT_RADIUS_RG_U` | spin | spin has no unit; result in G M / c^2 | circular photon orbit | spin -1 to 1 |
| `KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ` and `KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ_U` | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | radial epicyclic frequency; 0 at the ISCO | radius at or above the ISCO |
| `KERR_SPIN_FROM_ISCO_EFFICIENCY` and `KERR_SPIN_FROM_ISCO_EFFICIENCY_U` | efficiency | efficiency has no unit; result is the spin | inverse of `isco_efficiency`, closed form | `1 - sqrt(25/27)` to `1 - sqrt(1/3)` |
| `KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ` and `KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ_U` | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | vertical epicyclic frequency | radius above the photon orbit |

### Module `accretion`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR` and `ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR_U` | mass_msun, density, sound_speed, adiabatic_index | mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year | `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole | as above |
| `ACCRETION_BONDI_EIGENVALUE` and `ACCRETION_BONDI_EIGENVALUE_U` | adiabatic_index | no unit | factor lambda of the largest steady spherical inflow | 1 to 5/3 |
| `ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR` and `ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR_U` | mass_msun, density, sound_speed, relative_speed | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue | speed 0 or more |
| `ACCRETION_BONDI_RADIUS` and `ACCRETION_BONDI_RADIUS_U` | mass_msun, sound_speed | mass in solar masses; sound speed in m/s; result in metres | `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives | both above 0 |
| `ACCRETION_DISC_VISCOUS_TIME_YR` and `ACCRETION_DISC_VISCOUS_TIME_YR_U` | mass_msun, radius_rg, viscosity_alpha, aspect_ratio | mass in solar masses; radius in G M / c^2; result in Julian years | `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time | alpha and aspect ratio above 0, at most 1 |
| `ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR` and `ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR_U` | mass_msun | mass in solar masses; result in solar masses for each year | Eddington luminosity over `eddington_rate_efficiency c^2` | mass above 0 |
| `ACCRETION_EDDINGTON_LUMINOSITY_ERG_S` and `ACCRETION_EDDINGTON_LUMINOSITY_ERG_S_U` | mass_msun | mass in solar masses; result in erg/s | `4 pi G M m_p c mu_e / sigma_T` in erg/s | mass above 0 |
| `ACCRETION_THIN_DISC_FLUX` and `ACCRETION_THIN_DISC_FLUX_U` | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2 | energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction | rate 0 or more, inner radius 1 or more, radius at least the inner radius |
| `ACCRETION_THIN_DISC_TEMPERATURE` and `ACCRETION_THIN_DISC_TEMPERATURE_U` | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | as thin_disc_flux; result in K | effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0 | as the flux |
| `ACCRETION_TOOMRE_Q_GAS` and `ACCRETION_TOOMRE_Q_GAS_U` | sound_speed, epicyclic_frequency, surface_density | sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit | `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances | each above 0 |

### Module `winds`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S` and `WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S_U` | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index | sigma in km/s; result in km/s | v_out = (gamma + 1)/2 times the shell speed | |
| `WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S` and `WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S_U` | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio | sigma in km/s; result in km/s | v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g | |
| `WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN` and `WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN_U` | velocity_dispersion_km_s, gas_fraction | sigma in km/s; result in solar masses | M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e) | |

### Module `subgrid`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR` and `SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR_U` | accretion_rate_msun_yr | solar masses for each year | (1 - eps_r) Mdot | |
| `SUBGRID_CAPPED_BONDI_RATE_MSUN_YR` and `SUBGRID_CAPPED_BONDI_RATE_MSUN_YR_U` | mass_msun, density, sound_speed, relative_speed, boost_factor | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate) | |
| `SUBGRID_DENSITY_BOOST_FACTOR` and `SUBGRID_DENSITY_BOOST_FACTOR_U` | hydrogen_density_cm3 | n in hydrogen atoms for each cm^3; no unit for the result | 1 for n <= n*, else (n / n*)^slope | |
| `SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR` and `SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR_U` | sound_speed, rotation_speed, viscosity_parameter | speeds in one unit; no unit for the result | min(1, (c_s / V_phi)^3 / C_visc) | |
| `SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S` and `SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S_U` | accretion_rate_msun_yr | Mdot in solar masses for each year; result in erg/s | eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off | |

### Module `tde`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `TDE_DEBRIS_ENERGY_SPREAD` and `TDE_DEBRIS_ENERGY_SPREAD_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in J/kg | d_eps = k G M R / r_t^2 | |
| `TDE_FALLBACK_RATE_MSUN_YR` and `TDE_FALLBACK_RATE_MSUN_YR_U` | time_yr, mass_msun, star_mass_msun, star_radius_rsun | time in years, star arguments as tidal_radius; result in solar masses for each year | h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0 | |
| `TDE_FALLBACK_TIME_YR` and `TDE_FALLBACK_TIME_YR_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in Julian years | t_fb = 2 pi G M / (2 d_eps)^(3/2) | |
| `TDE_HILLS_MASS_MSUN` and `TDE_HILLS_MASS_MSUN_U` | star_mass_msun, star_radius_rsun | star mass in solar masses, radius in solar radii; result in solar masses | G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m) | |
| `TDE_PEAK_FALLBACK_EDDINGTON_RATIO` and `TDE_PEAK_FALLBACK_EDDINGTON_RATIO_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T | |
| `TDE_PEAK_FALLBACK_RATE_MSUN_YR` and `TDE_PEAK_FALLBACK_RATE_MSUN_YR_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in solar masses for each year | (n - 1) w m / t_fb | |
| `TDE_PENETRATION_FACTOR` and `TDE_PENETRATION_FACTOR_U` | mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius | star arguments as tidal_radius; pericentre_radius in metres; result has no unit | beta = r_t / r_p | |
| `TDE_SUPER_EDDINGTON_END_TIME_YR` and `TDE_SUPER_EDDINGTON_END_TIME_YR_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in years | t_edd = t_fb ratio^(1/n) | |
| `TDE_TIDAL_RADIUS` and `TDE_TIDAL_RADIUS_U` | mass_msun, star_mass_msun, star_radius_rsun | masses in solar masses, radius in solar radii; result in metres | r_t = R (eta^2 M / m)^(1/3) | |
| `TDE_TIDAL_RADIUS_RG` and `TDE_TIDAL_RADIUS_RG_U` | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | r_t c^2 / (G M) | |

### Module `binary`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `BINARY_CHIRP_MASS_MSUN` and `BINARY_CHIRP_MASS_MSUN_U` | mass1_msun, mass2_msun | masses and result in solar masses | Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5) | |
| `BINARY_ECCENTRICITY_ENHANCEMENT` and `BINARY_ECCENTRICITY_ENHANCEMENT_U` | eccentricity | no unit | F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2) | |
| `BINARY_MERGER_TIME_YR` and `BINARY_MERGER_TIME_YR_U` | mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity | masses in solar masses, a in parsec; result in years | T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M) | |
| `BINARY_STELLAR_HARDENING_TIME_YR` and `BINARY_STELLAR_HARDENING_TIME_YR_U` | semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate | a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years | a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma | |

### Module `gw`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `GW_BACKGROUND_CHARACTERISTIC_STRAIN` and `GW_BACKGROUND_CHARACTERISTIC_STRAIN_U` | frequency_hz, amplitude, reference_frequency_hz, spectral_exponent | frequencies in hertz; amplitude and result have no unit | h_c = A (f / f_ref)^alpha | |
| `GW_GW_FREQUENCY_HZ` and `GW_GW_FREQUENCY_HZ_U` | orbital_period_yr, redshift | period in years (frame of the source), result in hertz | f = 2 / (P (1 + z)) | |
| `GW_HELLINGS_DOWNS` and `GW_HELLINGS_DOWNS_U` | separation_rad | angle in radians; result has no unit | Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars) | |
| `GW_STRAIN_AMPLITUDE_FACE_ON` and `GW_STRAIN_AMPLITUDE_FACE_ON_U` | chirp_mass_msun, gw_frequency_hz, distance_mpc | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit | h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D) | |

### Module `remnant`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `REMNANT_FINAL_MASS_FRACTION` and `REMNANT_FINAL_MASS_FRACTION_U` | mass_ratio, spin1_parallel, spin2_parallel | dimensionless | M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)) | |
| `REMNANT_FINAL_SPIN` and `REMNANT_FINAL_SPIN_U` | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad | dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less) | chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par | |
| `REMNANT_FINAL_SPIN_ALIGNED` and `REMNANT_FINAL_SPIN_ALIGNED_U` | mass_ratio, spin1_parallel, spin2_parallel | dimensionless; negative is opposite to L | a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign | |
| `REMNANT_QNM_FREQUENCY_HZ` | mode_key, mass_final_msun, spin_final | mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz | f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass | |
| `REMNANT_QNM_QUALITY_FACTOR` | mode_key, spin_final | dimensionless | Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f) | |
| `REMNANT_RECOIL_SPEED_KM_S` and `REMNANT_RECOIL_SPEED_KM_S_U` | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad | km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L) | v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q) | |

### Module `orbit`

| Excel function | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `ORBIT_ECCENTRIC_ANOMALY_RAD` and `ORBIT_ECCENTRIC_ANOMALY_RAD_U` | mean_anomaly_rad, eccentricity | radians | E - e sin E = m | |
| `ORBIT_ORBITAL_PERIOD_YR` and `ORBIT_ORBITAL_PERIOD_YR_U` | mass_msun, semi_major_axis_au | mass in solar masses, a in au; result in Julian years | P = 2 pi sqrt(a^3 / (G M)) | |
| `ORBIT_RADIAL_VELOCITY_KM_S` and `ORBIT_RADIAL_VELOCITY_KM_S_U` | mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer | dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))) | |
| `ORBIT_RELATIVISTIC_REDSHIFT` and `ORBIT_RELATIVISTIC_REDSHIFT_U` | mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad | mass in solar masses, a in au; result has no dimension | z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)) | |
| `ORBIT_ROEMER_DELAY_S` and `ORBIT_ROEMER_DELAY_S_U` | semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | a in au, angles in radians; result in seconds | delay = z / c, z = r sin i sin(w + f) | |
| `ORBIT_SCHWARZSCHILD_PRECESSION_RAD` and `ORBIT_SCHWARZSCHILD_PRECESSION_RAD_U` | mass_msun, semi_major_axis_au, eccentricity | mass in solar masses, a in au; result in radians | d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit | |
| `ORBIT_SHAPIRO_DELAY_S` and `ORBIT_SHAPIRO_DELAY_S_U` | mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, angles in radians; result in seconds | delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)) | |
| `ORBIT_SKY_OFFSET_EAST_ARCSEC` and `ORBIT_SKY_OFFSET_EAST_ARCSEC_U` | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f | |
| `ORBIT_SKY_OFFSET_NORTH_ARCSEC` and `ORBIT_SKY_OFFSET_NORTH_ARCSEC_U` | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E) | |
| `ORBIT_TRUE_ANOMALY_RAD` and `ORBIT_TRUE_ANOMALY_RAD_U` | eccentric_anomaly_rad, eccentricity | radians | f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)) | |
<!-- functions:end -->

`REMNANT_QNM_FREQUENCY_HZ_U` and `REMNANT_QNM_QUALITY_FACTOR_U` are not available because the WebAssembly build has no uncertain form for a function with a mode key.

## Release notes

- 0.1.0: first version. One function for each function of the library, the `_U` form with correlation, the settings functions.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
