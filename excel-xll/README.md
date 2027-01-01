# Excel add-in for the ricemath black hole library

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Black hole formulas as Excel worksheet functions, with settable constants and uncertain numbers. The add-in is a
native `.xll` file (Windows, 64-bit Excel). It calls the same C library as the Python, R and JavaScript packages, so
each function has the same name, the same settings and the same errors.
The host test replays each function row of `tests/data/` and fails on any row without a function, or whose call returns an error; rows with a name `check_...` are checks of the reference data for other tests, and are counted apart.

<!-- user-page -->

## What it does

- Each scalar function of the library is a worksheet function. The name is `BLACKHOLE_` and the library name in capitals,
  for example `BLACKHOLE_KERR_ISCO_RADIUS_RG`.
- A name with `_U` gives the result with its standard deviation. A name with `_PROPAGATE` also takes a correlation
  and gives the gradient.
- A function that uses a constant of a paper has an optional last argument, `settings`.
- A wrong input gives the cell error `#VALUE!` or `#NUM!`. The function `BLACKHOLE_LAST_ERROR()` tells you why.

## Install from the source folder

You need Rust with the target `x86_64-pc-windows-gnu`, and the mingw-w64 C compiler (`x86_64-w64-mingw32-gcc`).
Run these commands in the source folder:

```text
CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER=x86_64-w64-mingw32-gcc cargo build --release -p ricemath-blackhole-capi --target x86_64-pc-windows-gnu
x86_64-w64-mingw32-gcc -std=c99 -O2 -shared -Iexcel-xll/src -Icapi/include -o ricemath_blackhole.xll excel-xll/src/xll.c excel-xll/src/core.c excel-xll/src/xlconv.c excel-xll/src/udf_settings.c excel-xll/generated/dispatch.c excel-xll/generated/udf_wrappers.c target/x86_64-pc-windows-gnu/release/libricemath_blackhole_capi.a -lws2_32 -luserenv -lntdll -lbcrypt -ladvapi32 -lkernel32 -lsynchronization -static-libgcc
```

Then open Excel and choose File, Options, Add-ins, Manage Excel Add-ins, Go, Browse. Pick `ricemath_blackhole.xll`.
The functions are in the function category `Ricemath Blackhole`.

## Example

Type these formulas in a worksheet. The line after `->` is the value that the cell shows.
The same formulas run in the test program of the gate, and its output is this block:

<!-- example-output -->
```text
=BLACKHOLE_KERR_ISCO_RADIUS_RG(0.5)  ->  4.233003
=BLACKHOLE_KERR_ISCO_RADIUS_RG_U(0.5, 0.01)  ->  4.233003  0.039148
=BLACKHOLE_TDE_TIDAL_RADIUS(1E6, 1, 1)  ->  6.957000e+10
=BLACKHOLE_KERR_ISCO_RADIUS_RG(2)  ->  #NUM!
=BLACKHOLE_LAST_ERROR()  ->  OutOfRange: the argument is outside its range (argument spin)
```

The spin `2` is outside the range from -1 to 1, so the cell shows `#NUM!`. `BLACKHOLE_LAST_ERROR()` gives the kind
(`OutOfRange`), the reason and the name of the argument (`spin`).

## How to read an error

| Cell | Meaning |
|---|---|
| `#NUM!` | The number is outside the range of the function, or it is not finite (kind `OutOfRange` or `NotFinite`). |
| `#VALUE!` | The argument is not a number or not text as the function needs, a setting is wrong, or a standard deviation or correlation is not valid. |

Excel cells hold only an error code. Call `=BLACKHOLE_LAST_ERROR()` in another cell, after the failing cell was
calculated, to read the kind, the reason and the argument name. A cell error that you give as an input goes to the
result unchanged.

## How to give an uncertainty

`BLACKHOLE_<NAME>_U` takes the same inputs as the plain function, then one standard deviation for each input (in the
order of the inputs, in the unit of the input), then the optional `settings`. A standard deviation that is empty is 0.
The result is one row with three cells: the value, the standard deviation and a warning text (empty when there is no
warning). Use it as an array formula, or read one cell with `INDEX`.

`BLACKHOLE_<NAME>_PROPAGATE(values, std_devs, correlation, settings)` takes ranges: one cell for each input. The
`correlation` is an n by n range (leave it empty for inputs that are independent). A function with a quasinormal mode
set takes `mode_key` first. The result row has the value, the standard deviation, the warning, then the gradient
(one partial derivative for each input). The rules are in `spec/uncertainty.md`: a standard deviation must be 0 or
more, and a correlation matrix must be symmetric with a unit diagonal.

## Settings

A function that uses a constant of a paper (a physical constant, a choice or a calibration set) takes `settings` as
its last argument. It is text in the format of `spec/settings.md`, for example:

```text
blackhole:
  constants.speed_of_light: 3e8
```

The text changes a copy of the settings of the workbook session. When you give no text, the function uses the
settings of the session: the built-in defaults, then the file that the variable `RICEMATH_CONFIG` names, then the
variables `RICEMATH_BLACKHOLE_*`. These are read when the first function runs. No folder is searched.

| Function | Result |
|---|---|
| `BLACKHOLE_SETTINGS(settings)` | The settings as YAML text (the defaults when `settings` is empty). Put it in a cell and use that cell as the `settings` of other functions. |
| `BLACKHOLE_SETTINGS_FROM_FILE(path)` | The defaults changed by a YAML file, as text. |
| `BLACKHOLE_SETTINGS_FROM_ENV()` | The defaults changed by the variables `RICEMATH_BLACKHOLE_*`, as text. |
| `BLACKHOLE_SET_DEFAULT(settings)` | Makes the text the settings of the session, and gives the YAML text. |
| `BLACKHOLE_SETTINGS_GET(key, settings)` | The value of one key, for example `constants.speed_of_light`. |
| `BLACKHOLE_SETTINGS_DESCRIBE(settings)` | A table with the key, value, standard deviation, unit, citation, locator and description of each key. |
| `BLACKHOLE_SETTINGS_SET(key, value, std_dev, settings)` | A copy of the settings with one numeric key changed; an empty standard deviation means zero. |
| `BLACKHOLE_SETTINGS_SET_FRACTION(key, num, den, settings)` | A copy with one exact fraction changed. Give signed 64-bit integers as text; numeric cells accept only integers with absolute value at most 9007199254740991. The C library requires numerator and denominator magnitudes at most 2^53. |
| `BLACKHOLE_SETTINGS_SET_NAMED(key, set_key, settings)` | A copy with a named constants or calibration set selected. |
| `BLACKHOLE_SETTINGS_VALIDATE(settings)` | The number 1 for valid settings; a cell error for invalid settings. |
| `BLACKHOLE_SETTINGS_FINGERPRINT(settings)` | The exact unsigned 64-bit fingerprint as decimal text. |
| `BLACKHOLE_LAST_ERROR()` | The kind, reason and argument name of the last failure. |

The setters return YAML text and leave the session settings unchanged.
C functions ending in `_with` use the worksheet name without that suffix and take the optional final `settings`.
Their exact worksheet names are recorded in `docs/language-coverage.md`.

A cell holds at most 32767 characters. A settings text that is longer gives `#VALUE!`.

## Functions

Each function has the plain form, `_U` and `_PROPAGATE`. The inputs are numbers in the unit that the name shows
(`mass_msun` is in solar masses, `radius_rg` is in units of G M / c^2, `_hz` is in hertz, `_yr` is in years). A
function that has `settings` in its call uses constants of papers. `mode_key` is the key of a quasinormal mode
calibration set, as text. The formulas and ranges are in `docs/pages/functions.md`; the settings are in
`docs/pages/settings.md`; the calibration sets are in `docs/pages/calibrations.md`.

<!-- functions:start -->

### Module kerr

#### BLACKHOLE_KERR_GRAVITATIONAL_RADIUS

- Call: `=BLACKHOLE_KERR_GRAVITATIONAL_RADIUS(mass_msun, settings)`
- Inputs: `mass_msun`, `settings`.
- Formula: r_g = G M / c^2, G M = solar_mass_parameter * mass_msun
- Units: mass in solar masses; result in metres.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_GRAVITATIONAL_RADIUS_U` and `BLACKHOLE_KERR_GRAVITATIONAL_RADIUS_PROPAGATE`.

#### BLACKHOLE_KERR_HORIZON_RADIUS_RG

- Call: `=BLACKHOLE_KERR_HORIZON_RADIUS_RG(spin)`
- Inputs: `spin`.
- Formula: 1 + sqrt((1 - a)(1 + a))
- Units: spin has no unit; result in G M / c^2.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_HORIZON_RADIUS_RG_U` and `BLACKHOLE_KERR_HORIZON_RADIUS_RG_PROPAGATE`.

#### BLACKHOLE_KERR_ISCO_EFFICIENCY

- Call: `=BLACKHOLE_KERR_ISCO_EFFICIENCY(spin)`
- Inputs: `spin`.
- Formula: 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included
- Units: spin has no unit; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_ISCO_EFFICIENCY_U` and `BLACKHOLE_KERR_ISCO_EFFICIENCY_PROPAGATE`.

#### BLACKHOLE_KERR_ISCO_RADIUS_RG

- Call: `=BLACKHOLE_KERR_ISCO_RADIUS_RG(spin)`
- Inputs: `spin`.
- Formula: r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100
- Units: spin has no unit; result in G M / c^2.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_ISCO_RADIUS_RG_U` and `BLACKHOLE_KERR_ISCO_RADIUS_RG_PROPAGATE`.

#### BLACKHOLE_KERR_ORBIT_SPECIFIC_ENERGY

- Call: `=BLACKHOLE_KERR_ORBIT_SPECIFIC_ENERGY(spin, radius_rg)`
- Inputs: `spin`, `radius_rg`.
- Formula: (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a))
- Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_ORBIT_SPECIFIC_ENERGY_U` and `BLACKHOLE_KERR_ORBIT_SPECIFIC_ENERGY_PROPAGATE`.

#### BLACKHOLE_KERR_ORBITAL_FREQUENCY_HZ

- Call: `=BLACKHOLE_KERR_ORBITAL_FREQUENCY_HZ(mass_msun, spin, radius_rg, settings)`
- Inputs: `mass_msun`, `spin`, `radius_rg`, `settings`.
- Formula: c^3 / (2 pi G M) / (r^(3/2) + a)
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_ORBITAL_FREQUENCY_HZ_U` and `BLACKHOLE_KERR_ORBITAL_FREQUENCY_HZ_PROPAGATE`.

#### BLACKHOLE_KERR_PHOTON_ORBIT_RADIUS_RG

- Call: `=BLACKHOLE_KERR_PHOTON_ORBIT_RADIUS_RG(spin)`
- Inputs: `spin`.
- Formula: 2 (1 + cos((2/3) arccos(-a)))
- Units: spin has no unit; result in G M / c^2.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_PHOTON_ORBIT_RADIUS_RG_U` and `BLACKHOLE_KERR_PHOTON_ORBIT_RADIUS_RG_PROPAGATE`.

#### BLACKHOLE_KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ

- Call: `=BLACKHOLE_KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ(mass_msun, spin, radius_rg, settings)`
- Inputs: `mass_msun`, `spin`, `radius_rg`, `settings`.
- Formula: orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ_U` and `BLACKHOLE_KERR_RADIAL_EPICYCLIC_FREQUENCY_HZ_PROPAGATE`.

#### BLACKHOLE_KERR_SPIN_FROM_ISCO_EFFICIENCY

- Call: `=BLACKHOLE_KERR_SPIN_FROM_ISCO_EFFICIENCY(efficiency)`
- Inputs: `efficiency`.
- Formula: r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search
- Units: efficiency has no unit; result is the spin.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_SPIN_FROM_ISCO_EFFICIENCY_U` and `BLACKHOLE_KERR_SPIN_FROM_ISCO_EFFICIENCY_PROPAGATE`.

#### BLACKHOLE_KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ

- Call: `=BLACKHOLE_KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ(mass_msun, spin, radius_rg, settings)`
- Inputs: `mass_msun`, `spin`, `radius_rg`, `settings`.
- Formula: orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2)
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: one number. Forms with uncertainty: `BLACKHOLE_KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ_U` and `BLACKHOLE_KERR_VERTICAL_EPICYCLIC_FREQUENCY_HZ_PROPAGATE`.

### Module accretion

#### BLACKHOLE_ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR

- Call: `=BLACKHOLE_ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR(mass_msun, density, sound_speed, adiabatic_index, settings)`
- Inputs: `mass_msun`, `density`, `sound_speed`, `adiabatic_index`, `settings`.
- Formula: Mdot = 4 pi lambda (G M)^2 rho / c_s^3
- Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR_U` and `BLACKHOLE_ACCRETION_BONDI_ACCRETION_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_ACCRETION_BONDI_EIGENVALUE

- Call: `=BLACKHOLE_ACCRETION_BONDI_EIGENVALUE(adiabatic_index)`
- Inputs: `adiabatic_index`.
- Formula: ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0
- Units: no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_BONDI_EIGENVALUE_U` and `BLACKHOLE_ACCRETION_BONDI_EIGENVALUE_PROPAGATE`.

#### BLACKHOLE_ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR

- Call: `=BLACKHOLE_ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR(mass_msun, density, sound_speed, relative_speed, settings)`
- Inputs: `mass_msun`, `density`, `sound_speed`, `relative_speed`, `settings`.
- Formula: Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)
- Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR_U` and `BLACKHOLE_ACCRETION_BONDI_HOYLE_LYTTLETON_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_ACCRETION_BONDI_RADIUS

- Call: `=BLACKHOLE_ACCRETION_BONDI_RADIUS(mass_msun, sound_speed, settings)`
- Inputs: `mass_msun`, `sound_speed`, `settings`.
- Formula: R_B = f G M / c_s^2
- Units: mass in solar masses; sound speed in m/s; result in metres.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_BONDI_RADIUS_U` and `BLACKHOLE_ACCRETION_BONDI_RADIUS_PROPAGATE`.

#### BLACKHOLE_ACCRETION_DISC_VISCOUS_TIME_YR

- Call: `=BLACKHOLE_ACCRETION_DISC_VISCOUS_TIME_YR(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, settings)`
- Inputs: `mass_msun`, `radius_rg`, `viscosity_alpha`, `aspect_ratio`, `settings`.
- Formula: t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3)
- Units: mass in solar masses; radius in G M / c^2; result in Julian years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_DISC_VISCOUS_TIME_YR_U` and `BLACKHOLE_ACCRETION_DISC_VISCOUS_TIME_YR_PROPAGATE`.

#### BLACKHOLE_ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR

- Call: `=BLACKHOLE_ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR(mass_msun, settings)`
- Inputs: `mass_msun`, `settings`.
- Formula: Mdot = L_Edd / (eta c^2), in solar masses for each Julian year
- Units: mass in solar masses; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR_U` and `BLACKHOLE_ACCRETION_EDDINGTON_ACCRETION_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_ACCRETION_EDDINGTON_LUMINOSITY_ERG_S

- Call: `=BLACKHOLE_ACCRETION_EDDINGTON_LUMINOSITY_ERG_S(mass_msun, settings)`
- Inputs: `mass_msun`, `settings`.
- Formula: L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s
- Units: mass in solar masses; result in erg/s.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_EDDINGTON_LUMINOSITY_ERG_S_U` and `BLACKHOLE_ACCRETION_EDDINGTON_LUMINOSITY_ERG_S_PROPAGATE`.

#### BLACKHOLE_ACCRETION_THIN_DISC_FLUX

- Call: `=BLACKHOLE_ACCRETION_THIN_DISC_FLUX(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, settings)`
- Inputs: `mass_msun`, `accretion_rate_msun_yr`, `radius_rg`, `inner_radius_rg`, `settings`.
- Formula: F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2
- Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_THIN_DISC_FLUX_U` and `BLACKHOLE_ACCRETION_THIN_DISC_FLUX_PROPAGATE`.

#### BLACKHOLE_ACCRETION_THIN_DISC_TEMPERATURE

- Call: `=BLACKHOLE_ACCRETION_THIN_DISC_TEMPERATURE(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, settings)`
- Inputs: `mass_msun`, `accretion_rate_msun_yr`, `radius_rg`, `inner_radius_rg`, `settings`.
- Formula: T = (F / sigma_SB)^(1/4), no colour correction
- Units: as thin_disc_flux; result in K.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_THIN_DISC_TEMPERATURE_U` and `BLACKHOLE_ACCRETION_THIN_DISC_TEMPERATURE_PROPAGATE`.

#### BLACKHOLE_ACCRETION_TOOMRE_Q_GAS

- Call: `=BLACKHOLE_ACCRETION_TOOMRE_Q_GAS(sound_speed, epicyclic_frequency, surface_density, settings)`
- Inputs: `sound_speed`, `epicyclic_frequency`, `surface_density`, `settings`.
- Formula: Q = c_s kappa / (pi G Sigma)
- Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ACCRETION_TOOMRE_Q_GAS_U` and `BLACKHOLE_ACCRETION_TOOMRE_Q_GAS_PROPAGATE`.

### Module winds

#### BLACKHOLE_WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S

- Call: `=BLACKHOLE_WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, settings)`
- Inputs: `velocity_dispersion_km_s`, `eddington_ratio`, `gas_fraction_ratio`, `adiabatic_index`, `settings`.
- Formula: v_out = (gamma + 1)/2 times the shell speed
- Units: sigma in km/s; result in km/s.
- Result: one number. Forms with uncertainty: `BLACKHOLE_WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S_U` and `BLACKHOLE_WINDS_ENERGY_DRIVEN_OUTFLOW_SPEED_KM_S_PROPAGATE`.

#### BLACKHOLE_WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S

- Call: `=BLACKHOLE_WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, settings)`
- Inputs: `velocity_dispersion_km_s`, `eddington_ratio`, `gas_fraction_ratio`, `settings`.
- Formula: v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g
- Units: sigma in km/s; result in km/s.
- Result: one number. Forms with uncertainty: `BLACKHOLE_WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S_U` and `BLACKHOLE_WINDS_ENERGY_DRIVEN_SHELL_SPEED_KM_S_PROPAGATE`.

#### BLACKHOLE_WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN

- Call: `=BLACKHOLE_WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN(velocity_dispersion_km_s, gas_fraction, settings)`
- Inputs: `velocity_dispersion_km_s`, `gas_fraction`, `settings`.
- Formula: M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e)
- Units: sigma in km/s; result in solar masses.
- Result: one number. Forms with uncertainty: `BLACKHOLE_WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN_U` and `BLACKHOLE_WINDS_MOMENTUM_DRIVEN_CRITICAL_MASS_MSUN_PROPAGATE`.

### Module subgrid

#### BLACKHOLE_SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR

- Call: `=BLACKHOLE_SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR(accretion_rate_msun_yr, settings)`
- Inputs: `accretion_rate_msun_yr`, `settings`.
- Formula: (1 - eps_r) Mdot
- Units: solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR_U` and `BLACKHOLE_SUBGRID_BLACK_HOLE_GROWTH_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_SUBGRID_CAPPED_BONDI_RATE_MSUN_YR

- Call: `=BLACKHOLE_SUBGRID_CAPPED_BONDI_RATE_MSUN_YR(mass_msun, density, sound_speed, relative_speed, boost_factor, settings)`
- Inputs: `mass_msun`, `density`, `sound_speed`, `relative_speed`, `boost_factor`, `settings`.
- Formula: min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate)
- Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_SUBGRID_CAPPED_BONDI_RATE_MSUN_YR_U` and `BLACKHOLE_SUBGRID_CAPPED_BONDI_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_SUBGRID_DENSITY_BOOST_FACTOR

- Call: `=BLACKHOLE_SUBGRID_DENSITY_BOOST_FACTOR(hydrogen_density_cm3, settings)`
- Inputs: `hydrogen_density_cm3`, `settings`.
- Formula: 1 for n <= n*, else (n / n*)^slope
- Units: n in hydrogen atoms for each cm^3; no unit for the result.
- Result: one number. Forms with uncertainty: `BLACKHOLE_SUBGRID_DENSITY_BOOST_FACTOR_U` and `BLACKHOLE_SUBGRID_DENSITY_BOOST_FACTOR_PROPAGATE`.

#### BLACKHOLE_SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR

- Call: `=BLACKHOLE_SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR(sound_speed, rotation_speed, viscosity_parameter)`
- Inputs: `sound_speed`, `rotation_speed`, `viscosity_parameter`.
- Formula: min(1, (c_s / V_phi)^3 / C_visc)
- Units: speeds in one unit; no unit for the result.
- Result: one number. Forms with uncertainty: `BLACKHOLE_SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR_U` and `BLACKHOLE_SUBGRID_ROTATION_LIMITED_ACCRETION_FACTOR_PROPAGATE`.

#### BLACKHOLE_SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S

- Call: `=BLACKHOLE_SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S(accretion_rate_msun_yr, settings)`
- Inputs: `accretion_rate_msun_yr`, `settings`.
- Formula: eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off
- Units: Mdot in solar masses for each year; result in erg/s.
- Result: one number. Forms with uncertainty: `BLACKHOLE_SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S_U` and `BLACKHOLE_SUBGRID_THERMAL_FEEDBACK_POWER_ERG_S_PROPAGATE`.

### Module tde

#### BLACKHOLE_TDE_DEBRIS_ENERGY_SPREAD

- Call: `=BLACKHOLE_TDE_DEBRIS_ENERGY_SPREAD(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: d_eps = k G M R / r_t^2
- Units: as tidal_radius; result in J/kg.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_DEBRIS_ENERGY_SPREAD_U` and `BLACKHOLE_TDE_DEBRIS_ENERGY_SPREAD_PROPAGATE`.

#### BLACKHOLE_TDE_FALLBACK_RATE_MSUN_YR

- Call: `=BLACKHOLE_TDE_FALLBACK_RATE_MSUN_YR(time_yr, mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `time_yr`, `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0
- Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_FALLBACK_RATE_MSUN_YR_U` and `BLACKHOLE_TDE_FALLBACK_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_TDE_FALLBACK_TIME_YR

- Call: `=BLACKHOLE_TDE_FALLBACK_TIME_YR(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: t_fb = 2 pi G M / (2 d_eps)^(3/2)
- Units: as tidal_radius; result in Julian years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_FALLBACK_TIME_YR_U` and `BLACKHOLE_TDE_FALLBACK_TIME_YR_PROPAGATE`.

#### BLACKHOLE_TDE_HILLS_MASS_MSUN

- Call: `=BLACKHOLE_TDE_HILLS_MASS_MSUN(star_mass_msun, star_radius_rsun, settings)`
- Inputs: `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m)
- Units: star mass in solar masses, radius in solar radii; result in solar masses.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_HILLS_MASS_MSUN_U` and `BLACKHOLE_TDE_HILLS_MASS_MSUN_PROPAGATE`.

#### BLACKHOLE_TDE_PEAK_FALLBACK_EDDINGTON_RATIO

- Call: `=BLACKHOLE_TDE_PEAK_FALLBACK_EDDINGTON_RATIO(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T
- Units: as tidal_radius; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_PEAK_FALLBACK_EDDINGTON_RATIO_U` and `BLACKHOLE_TDE_PEAK_FALLBACK_EDDINGTON_RATIO_PROPAGATE`.

#### BLACKHOLE_TDE_PEAK_FALLBACK_RATE_MSUN_YR

- Call: `=BLACKHOLE_TDE_PEAK_FALLBACK_RATE_MSUN_YR(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: (n - 1) w m / t_fb
- Units: as tidal_radius; result in solar masses for each year.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_PEAK_FALLBACK_RATE_MSUN_YR_U` and `BLACKHOLE_TDE_PEAK_FALLBACK_RATE_MSUN_YR_PROPAGATE`.

#### BLACKHOLE_TDE_PENETRATION_FACTOR

- Call: `=BLACKHOLE_TDE_PENETRATION_FACTOR(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `pericentre_radius`, `settings`.
- Formula: beta = r_t / r_p
- Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_PENETRATION_FACTOR_U` and `BLACKHOLE_TDE_PENETRATION_FACTOR_PROPAGATE`.

#### BLACKHOLE_TDE_SUPER_EDDINGTON_END_TIME_YR

- Call: `=BLACKHOLE_TDE_SUPER_EDDINGTON_END_TIME_YR(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: t_edd = t_fb ratio^(1/n)
- Units: as tidal_radius; result in years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_SUPER_EDDINGTON_END_TIME_YR_U` and `BLACKHOLE_TDE_SUPER_EDDINGTON_END_TIME_YR_PROPAGATE`.

#### BLACKHOLE_TDE_TIDAL_RADIUS

- Call: `=BLACKHOLE_TDE_TIDAL_RADIUS(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: r_t = R (eta^2 M / m)^(1/3)
- Units: masses in solar masses, radius in solar radii; result in metres.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_TIDAL_RADIUS_U` and `BLACKHOLE_TDE_TIDAL_RADIUS_PROPAGATE`.

#### BLACKHOLE_TDE_TIDAL_RADIUS_RG

- Call: `=BLACKHOLE_TDE_TIDAL_RADIUS_RG(mass_msun, star_mass_msun, star_radius_rsun, settings)`
- Inputs: `mass_msun`, `star_mass_msun`, `star_radius_rsun`, `settings`.
- Formula: r_t c^2 / (G M)
- Units: as tidal_radius; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_TDE_TIDAL_RADIUS_RG_U` and `BLACKHOLE_TDE_TIDAL_RADIUS_RG_PROPAGATE`.

### Module binary

#### BLACKHOLE_BINARY_CHIRP_MASS_MSUN

- Call: `=BLACKHOLE_BINARY_CHIRP_MASS_MSUN(mass1_msun, mass2_msun)`
- Inputs: `mass1_msun`, `mass2_msun`.
- Formula: Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5)
- Units: masses and result in solar masses.
- Result: one number. Forms with uncertainty: `BLACKHOLE_BINARY_CHIRP_MASS_MSUN_U` and `BLACKHOLE_BINARY_CHIRP_MASS_MSUN_PROPAGATE`.

#### BLACKHOLE_BINARY_ECCENTRICITY_ENHANCEMENT

- Call: `=BLACKHOLE_BINARY_ECCENTRICITY_ENHANCEMENT(eccentricity)`
- Inputs: `eccentricity`.
- Formula: F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)
- Units: no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_BINARY_ECCENTRICITY_ENHANCEMENT_U` and `BLACKHOLE_BINARY_ECCENTRICITY_ENHANCEMENT_PROPAGATE`.

#### BLACKHOLE_BINARY_MERGER_TIME_YR

- Call: `=BLACKHOLE_BINARY_MERGER_TIME_YR(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, settings)`
- Inputs: `mass1_msun`, `mass2_msun`, `semi_major_axis_pc`, `eccentricity`, `settings`.
- Formula: T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)
- Units: masses in solar masses, a in parsec; result in years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_BINARY_MERGER_TIME_YR_U` and `BLACKHOLE_BINARY_MERGER_TIME_YR_PROPAGATE`.

#### BLACKHOLE_BINARY_STELLAR_HARDENING_TIME_YR

- Call: `=BLACKHOLE_BINARY_STELLAR_HARDENING_TIME_YR(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, settings)`
- Inputs: `semi_major_axis_pc`, `stellar_density_msun_pc3`, `velocity_dispersion_km_s`, `hardening_rate`, `settings`.
- Formula: a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma
- Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_BINARY_STELLAR_HARDENING_TIME_YR_U` and `BLACKHOLE_BINARY_STELLAR_HARDENING_TIME_YR_PROPAGATE`.

### Module gw

#### BLACKHOLE_GW_BACKGROUND_CHARACTERISTIC_STRAIN

- Call: `=BLACKHOLE_GW_BACKGROUND_CHARACTERISTIC_STRAIN(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)`
- Inputs: `frequency_hz`, `amplitude`, `reference_frequency_hz`, `spectral_exponent`.
- Formula: h_c = A (f / f_ref)^alpha
- Units: frequencies in hertz; amplitude and result have no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_GW_BACKGROUND_CHARACTERISTIC_STRAIN_U` and `BLACKHOLE_GW_BACKGROUND_CHARACTERISTIC_STRAIN_PROPAGATE`.

#### BLACKHOLE_GW_GW_FREQUENCY_HZ

- Call: `=BLACKHOLE_GW_GW_FREQUENCY_HZ(orbital_period_yr, redshift, settings)`
- Inputs: `orbital_period_yr`, `redshift`, `settings`.
- Formula: f = 2 / (P (1 + z))
- Units: period in years (frame of the source), result in hertz.
- Result: one number. Forms with uncertainty: `BLACKHOLE_GW_GW_FREQUENCY_HZ_U` and `BLACKHOLE_GW_GW_FREQUENCY_HZ_PROPAGATE`.

#### BLACKHOLE_GW_HELLINGS_DOWNS

- Call: `=BLACKHOLE_GW_HELLINGS_DOWNS(separation_rad)`
- Inputs: `separation_rad`.
- Formula: Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars)
- Units: angle in radians; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_GW_HELLINGS_DOWNS_U` and `BLACKHOLE_GW_HELLINGS_DOWNS_PROPAGATE`.

#### BLACKHOLE_GW_STRAIN_AMPLITUDE_FACE_ON

- Call: `=BLACKHOLE_GW_STRAIN_AMPLITUDE_FACE_ON(chirp_mass_msun, gw_frequency_hz, distance_mpc, settings)`
- Inputs: `chirp_mass_msun`, `gw_frequency_hz`, `distance_mpc`, `settings`.
- Formula: h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)
- Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
- Result: one number. Forms with uncertainty: `BLACKHOLE_GW_STRAIN_AMPLITUDE_FACE_ON_U` and `BLACKHOLE_GW_STRAIN_AMPLITUDE_FACE_ON_PROPAGATE`.

### Module remnant

#### BLACKHOLE_REMNANT_FINAL_MASS_FRACTION

- Call: `=BLACKHOLE_REMNANT_FINAL_MASS_FRACTION(mass_ratio, spin1_parallel, spin2_parallel, settings)`
- Inputs: `mass_ratio`, `spin1_parallel`, `spin2_parallel`, `settings`.
- Formula: M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r))
- Units: dimensionless.
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_FINAL_MASS_FRACTION_U` and `BLACKHOLE_REMNANT_FINAL_MASS_FRACTION_PROPAGATE`.

#### BLACKHOLE_REMNANT_FINAL_SPIN

- Call: `=BLACKHOLE_REMNANT_FINAL_SPIN(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, settings)`
- Inputs: `mass_ratio`, `spin1`, `spin2`, `tilt1_rad`, `tilt2_rad`, `delta_phi_rad`, `settings`.
- Formula: chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par
- Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_FINAL_SPIN_U` and `BLACKHOLE_REMNANT_FINAL_SPIN_PROPAGATE`.

#### BLACKHOLE_REMNANT_FINAL_SPIN_ALIGNED

- Call: `=BLACKHOLE_REMNANT_FINAL_SPIN_ALIGNED(mass_ratio, spin1_parallel, spin2_parallel, settings)`
- Inputs: `mass_ratio`, `spin1_parallel`, `spin2_parallel`, `settings`.
- Formula: a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign
- Units: dimensionless; negative is opposite to L.
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_FINAL_SPIN_ALIGNED_U` and `BLACKHOLE_REMNANT_FINAL_SPIN_ALIGNED_PROPAGATE`.

#### BLACKHOLE_REMNANT_QNM_FREQUENCY_HZ

- Call: `=BLACKHOLE_REMNANT_QNM_FREQUENCY_HZ(mode_key, mass_final_msun, spin_final, settings)`
- Inputs: `mode_key`, `mass_final_msun`, `spin_final`, `settings`.
- Formula: f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass
- Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_QNM_FREQUENCY_HZ_U` and `BLACKHOLE_REMNANT_QNM_FREQUENCY_HZ_PROPAGATE`.

#### BLACKHOLE_REMNANT_QNM_QUALITY_FACTOR

- Call: `=BLACKHOLE_REMNANT_QNM_QUALITY_FACTOR(mode_key, spin_final)`
- Inputs: `mode_key`, `spin_final`.
- Formula: Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f)
- Units: dimensionless.
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_QNM_QUALITY_FACTOR_U` and `BLACKHOLE_REMNANT_QNM_QUALITY_FACTOR_PROPAGATE`.

#### BLACKHOLE_REMNANT_RECOIL_SPEED_KM_S

- Call: `=BLACKHOLE_REMNANT_RECOIL_SPEED_KM_S(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, settings)`
- Inputs: `mass_ratio`, `spin1`, `spin2`, `tilt1_rad`, `tilt2_rad`, `delta_phi_rad`, `phase_rad`, `settings`.
- Formula: v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q)
- Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
- Result: one number. Forms with uncertainty: `BLACKHOLE_REMNANT_RECOIL_SPEED_KM_S_U` and `BLACKHOLE_REMNANT_RECOIL_SPEED_KM_S_PROPAGATE`.

### Module orbit

#### BLACKHOLE_ORBIT_ECCENTRIC_ANOMALY_RAD

- Call: `=BLACKHOLE_ORBIT_ECCENTRIC_ANOMALY_RAD(mean_anomaly_rad, eccentricity)`
- Inputs: `mean_anomaly_rad`, `eccentricity`.
- Formula: E - e sin E = m
- Units: radians.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_ECCENTRIC_ANOMALY_RAD_U` and `BLACKHOLE_ORBIT_ECCENTRIC_ANOMALY_RAD_PROPAGATE`.

#### BLACKHOLE_ORBIT_ORBITAL_PERIOD_YR

- Call: `=BLACKHOLE_ORBIT_ORBITAL_PERIOD_YR(mass_msun, semi_major_axis_au, settings)`
- Inputs: `mass_msun`, `semi_major_axis_au`, `settings`.
- Formula: P = 2 pi sqrt(a^3 / (G M))
- Units: mass in solar masses, a in au; result in Julian years.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_ORBITAL_PERIOD_YR_U` and `BLACKHOLE_ORBIT_ORBITAL_PERIOD_YR_PROPAGATE`.

#### BLACKHOLE_ORBIT_RADIAL_VELOCITY_KM_S

- Call: `=BLACKHOLE_ORBIT_RADIAL_VELOCITY_KM_S(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, settings)`
- Inputs: `mass_msun`, `semi_major_axis_au`, `eccentricity`, `inclination_rad`, `pericentre_rad`, `eccentric_anomaly_rad`, `settings`.
- Formula: dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2)))
- Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_RADIAL_VELOCITY_KM_S_U` and `BLACKHOLE_ORBIT_RADIAL_VELOCITY_KM_S_PROPAGATE`.

#### BLACKHOLE_ORBIT_RELATIVISTIC_REDSHIFT

- Call: `=BLACKHOLE_ORBIT_RELATIVISTIC_REDSHIFT(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, settings)`
- Inputs: `mass_msun`, `semi_major_axis_au`, `eccentricity`, `eccentric_anomaly_rad`, `settings`.
- Formula: z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a))
- Units: mass in solar masses, a in au; result has no dimension.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_RELATIVISTIC_REDSHIFT_U` and `BLACKHOLE_ORBIT_RELATIVISTIC_REDSHIFT_PROPAGATE`.

#### BLACKHOLE_ORBIT_ROEMER_DELAY_S

- Call: `=BLACKHOLE_ORBIT_ROEMER_DELAY_S(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, settings)`
- Inputs: `semi_major_axis_au`, `eccentricity`, `inclination_rad`, `pericentre_rad`, `eccentric_anomaly_rad`, `settings`.
- Formula: delay = z / c, z = r sin i sin(w + f)
- Units: a in au, angles in radians; result in seconds.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_ROEMER_DELAY_S_U` and `BLACKHOLE_ORBIT_ROEMER_DELAY_S_PROPAGATE`.

#### BLACKHOLE_ORBIT_SCHWARZSCHILD_PRECESSION_RAD

- Call: `=BLACKHOLE_ORBIT_SCHWARZSCHILD_PRECESSION_RAD(mass_msun, semi_major_axis_au, eccentricity, settings)`
- Inputs: `mass_msun`, `semi_major_axis_au`, `eccentricity`, `settings`.
- Formula: d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit
- Units: mass in solar masses, a in au; result in radians.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_SCHWARZSCHILD_PRECESSION_RAD_U` and `BLACKHOLE_ORBIT_SCHWARZSCHILD_PRECESSION_RAD_PROPAGATE`.

#### BLACKHOLE_ORBIT_SHAPIRO_DELAY_S

- Call: `=BLACKHOLE_ORBIT_SHAPIRO_DELAY_S(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, settings)`
- Inputs: `mass_msun`, `eccentricity`, `inclination_rad`, `pericentre_rad`, `eccentric_anomaly_rad`, `settings`.
- Formula: delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w))
- Units: mass in solar masses, angles in radians; result in seconds.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_SHAPIRO_DELAY_S_U` and `BLACKHOLE_ORBIT_SHAPIRO_DELAY_S_PROPAGATE`.

#### BLACKHOLE_ORBIT_SKY_OFFSET_EAST_ARCSEC

- Call: `=BLACKHOLE_ORBIT_SKY_OFFSET_EAST_ARCSEC(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)`
- Inputs: `semi_major_axis_arcsec`, `eccentricity`, `inclination_rad`, `node_rad`, `pericentre_rad`, `eccentric_anomaly_rad`.
- Formula: east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f
- Units: a and result in arcseconds, angles in radians.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_SKY_OFFSET_EAST_ARCSEC_U` and `BLACKHOLE_ORBIT_SKY_OFFSET_EAST_ARCSEC_PROPAGATE`.

#### BLACKHOLE_ORBIT_SKY_OFFSET_NORTH_ARCSEC

- Call: `=BLACKHOLE_ORBIT_SKY_OFFSET_NORTH_ARCSEC(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)`
- Inputs: `semi_major_axis_arcsec`, `eccentricity`, `inclination_rad`, `node_rad`, `pericentre_rad`, `eccentric_anomaly_rad`.
- Formula: north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E)
- Units: a and result in arcseconds, angles in radians.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_SKY_OFFSET_NORTH_ARCSEC_U` and `BLACKHOLE_ORBIT_SKY_OFFSET_NORTH_ARCSEC_PROPAGATE`.

#### BLACKHOLE_ORBIT_TRUE_ANOMALY_RAD

- Call: `=BLACKHOLE_ORBIT_TRUE_ANOMALY_RAD(eccentric_anomaly_rad, eccentricity)`
- Inputs: `eccentric_anomaly_rad`, `eccentricity`.
- Formula: f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2))
- Units: radians.
- Result: one number. Forms with uncertainty: `BLACKHOLE_ORBIT_TRUE_ANOMALY_RAD_U` and `BLACKHOLE_ORBIT_TRUE_ANOMALY_RAD_PROPAGATE`.

### Batch calls

Inputs are equal-shaped numeric ranges or single cells. The result has the same shape.
Each element uses the corresponding scalar function; a bad element gives one error for the whole call.

- `=BLACKHOLE_BATCH_HORIZON_RADIUS_RG(spin)`

- `=BLACKHOLE_BATCH_ISCO_RADIUS_RG(spin)`

- `=BLACKHOLE_BATCH_PHOTON_ORBIT_RADIUS_RG(spin)`

- `=BLACKHOLE_BATCH_ISCO_EFFICIENCY(spin)`

- `=BLACKHOLE_BATCH_ORBITAL_FREQUENCY_HZ_WITH(mass_msun, spin, radius_rg, settings)`

- `=BLACKHOLE_BATCH_GW_FREQUENCY_HZ_WITH(orbital_period_yr, redshift, settings)`

- `=BLACKHOLE_BATCH_STRAIN_AMPLITUDE_FACE_ON_WITH(chirp_mass_msun, gw_frequency_hz, distance_mpc, settings)`

<!-- functions:end -->

## Release notes

- Unreleased: first version. All functions of the C library, the forms `_U` and `_PROPAGATE`, the settings functions,
  and `BLACKHOLE_LAST_ERROR`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## C number forms

Not in the add-in: `accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_flux_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_flux_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_toomre_q_gas_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_toomre_q_gas_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_radius_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_radius_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_radius_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `binary_chirp_mass_msun_f32`: the forms of this language come with its own task
Not in the add-in: `binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
Not in the add-in: `binary_chirp_mass_msun_i64`: the forms of this language come with its own task
Not in the add-in: `binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
Not in the add-in: `binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
Not in the add-in: `binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_f32`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_i64`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_with_f32`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
Not in the add-in: `binary_merger_time_yr_with_i64`: the forms of this language come with its own task
Not in the add-in: `binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
Not in the add-in: `binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
Not in the add-in: `gw_gw_frequency_hz_f32`: the forms of this language come with its own task
Not in the add-in: `gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
Not in the add-in: `gw_gw_frequency_hz_i64`: the forms of this language come with its own task
Not in the add-in: `gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
Not in the add-in: `gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
Not in the add-in: `gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
Not in the add-in: `gw_background_characteristic_strain_f32`: the forms of this language come with its own task
Not in the add-in: `gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
Not in the add-in: `gw_background_characteristic_strain_i64`: the forms of this language come with its own task
Not in the add-in: `gw_hellings_downs_f32`: the forms of this language come with its own task
Not in the add-in: `gw_hellings_downs_ratio`: the forms of this language come with its own task
Not in the add-in: `gw_hellings_downs_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_radius_rg_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_radius_rg_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_efficiency_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_efficiency_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_isco_efficiency_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not in the add-in: `kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
Not in the add-in: `kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
Not in the add-in: `kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_orbital_period_yr_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_orbital_period_yr_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_relativistic_redshift_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_relativistic_redshift_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_roemer_delay_s_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_roemer_delay_s_i64`: the forms of this language come with its own task
Not in the add-in: `orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
Not in the add-in: `orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
Not in the add-in: `orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_with_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_with_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_spin_with_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
Not in the add-in: `remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
Not in the add-in: `subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_f32`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_i64`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_rg_f32`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_tidal_radius_rg_i64`: the forms of this language come with its own task
Not in the add-in: `tde_penetration_factor_f32`: the forms of this language come with its own task
Not in the add-in: `tde_penetration_factor_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_penetration_factor_i64`: the forms of this language come with its own task
Not in the add-in: `tde_hills_mass_msun_f32`: the forms of this language come with its own task
Not in the add-in: `tde_hills_mass_msun_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_hills_mass_msun_i64`: the forms of this language come with its own task
Not in the add-in: `tde_debris_energy_spread_f32`: the forms of this language come with its own task
Not in the add-in: `tde_debris_energy_spread_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_debris_energy_spread_i64`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_time_yr_f32`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_time_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_time_yr_i64`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
Not in the add-in: `tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
Not in the add-in: `tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
Not in the add-in: `tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
Not in the add-in: `winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
Not in the add-in: `winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
Not in the add-in: `winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
Not in the add-in: `winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
