<!-- user-page -->
# ricemath-blackhole for PHP

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

PHP package `ricemath/blackhole` for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid models,
tidal disruption, binaries, gravitational waves, remnants and orbits. The package calls the C library of
ricemath-blackhole with the FFI extension of PHP. It has no other dependency. A PHP result has the same bits as
the result of the C library.

## Install

You need PHP 8.2 or later with the `ffi` extension, and a C library file. There is no download from a package index.
Copy the folder `php/` to your project, and build the C library with cargo:

```sh
cargo build --release -p ricemath-blackhole-capi
```

Use a Composer path repository in the `composer.json` of your project. Then run `composer install`:

```json
{
    "repositories": [{"type": "path", "url": "../ricemath-blackhole/php"}],
    "require": {"ricemath/blackhole": "*@dev"}
}
```

Without Composer, use `require 'php/src/autoload.php';`.

The package looks for the C library file in this order:

1. the path in the environment variable `RICEMATH_BLACKHOLE_LIB`,
2. the folder `php/lib/` of the package,
3. the search of the system (for example `LD_LIBRARY_PATH`).

When no place works, the call throws `BlackholeException` with the kind `LibraryNotFound`. Its reason names each
place that was tried.

### FFI settings and web servers

The setting `ffi.enable` of `php.ini` is `preload` by default. In that mode the command line works, but a web
server (PHP-FPM or Apache) refuses `FFI::cdef`. Choose one of two ways:

- Set `ffi.enable=1` in `php.ini`. All scripts of the server can use FFI.
- Keep `ffi.enable=preload`, and set `opcache.preload` to a script that loads the package. A preload script can
  use FFI; request scripts then only call the loaded classes.

Run the command line with the library path like this:

```sh
RICEMATH_BLACKHOLE_LIB=target/release/libricemath_blackhole_capi.so php -d ffi.enable=1 example.php
```

## Example

```php
<?php

declare(strict_types=1);

require 'php/src/autoload.php';

ini_set('precision', '-1');

use RiceMath\Blackhole\Blackhole;
use RiceMath\Blackhole\BlackholeException;
use RiceMath\Blackhole\Measured;

echo Blackhole::kerr_isco_radius_rg(0.5), "\n";
$r = Blackhole::kerr_isco_radius_rg_u(new Measured(0.5, 0.01));
echo $r->value, ' +- ', $r->stdDev, "\n";
try {
    Blackhole::kerr_isco_radius_rg(2.0);
} catch (BlackholeException $e) {
    echo $e->kind->name, ' ', $e->argument, "\n";
}
```

```text
4.233002529530825
4.233002529530825 +- 0.03914788803437801
OutOfRange spin
```

Each function is a static method of `Blackhole`. The name is the module and the function, for example
`kerr_isco_radius_rg`. All numbers are `float`. A function that needs a quasinormal mode takes the key of the mode
(a `string`) as its first argument. The C library also exports `_f32`, `_ratio` and `_i64` forms;
PHP does not expose these C forms yet: the forms of this language come with its own task.

## Errors

A wrong input throws `BlackholeException`. Your program can catch it, and the call changes nothing. It has these
fields:

- `kind`: a `Kind` value, for example `OutOfRange` or `NotFinite`.
- `argument`: the name of the wrong argument.
- `reason`: the text of the reason.
- `textLine`: for a config text, the line of the error (the first line is 1); else 0.
- `start` and `end`: the place of the error in that line.

## Uncertain numbers

Give an input with its standard deviation as `new Measured($value, $stdDev)`. The method with the suffix `_u`
takes `Measured` arguments and returns an `Uncertain`. Read the result like this:

- `$r->value` is the value.
- `$r->stdDev` is its standard deviation.
- `$r->warning` is null, or a `Warning` note with `kind` (`NearLimit` or `OutsideCalibration`) and `input` (the
  name of the input that caused the note). A note does not stop the call; check it before you use the value.
- `$r->measured()` gives a `Measured`, so the result can be the input of the next call.

The method with the suffix `_propagate` takes the arrays `$values` and `$std_devs`, and a `$correlation` matrix
(an array of rows, or null for no correlation). Its `Uncertain` has `$r->gradient`: the partial derivatives of the
result for each input.

## Settings

A function that uses a constant of a paper has a second form with the suffix `_with`. Its first argument is a
`Settings` object. A call without `Settings` uses the default settings of the library.

- `Settings::defaults()` makes the defaults of the library.
- `Settings::fromEnv($_ENV)` applies the variables `RICEMATH_BLACKHOLE_*`.
- `$settings->yaml()` writes the settings as YAML; `$settings->applyYaml($text)` reads it.
- `$settings->get($key)`, `$settings->set($key, $value, $stdDev)` and `$settings->setNamed($key, $setKey)` read and
  change one value.
- `Settings::info()` gives one array for each key: key, unit, citation, locator and text.

The C library reads the text; the package has no second parser. See `docs/pages/settings.md` for the keys.

## Functions

Each line is one function. The forms are: plain; `settings` (the name with `_with`, first argument `Settings`);
`_u` (arguments are `Measured`, result is `Uncertain`); `_propagate` (arrays, result with a gradient). A `batch`
call takes one array for each input and gives an array of results. The formulas, units and ranges are the words of
`docs/pages/functions.md`. The `float` and uncertain forms share one line.

<!-- functions -->

| Function | Forms | Inputs | Units | Result |
|---|---|---|---|---|
| `Blackhole::kerr_gravitational_radius` | plain, settings, _u, _propagate | mass_msun | mass in solar masses; result in metres | float; `Uncertain` for `_u` |
| `Blackhole::kerr_horizon_radius_rg` | plain, _u, _propagate | spin | spin has no unit; result in G M / c^2 | float; `Uncertain` for `_u` |
| `Blackhole::kerr_isco_radius_rg` | plain, _u, _propagate | spin | spin has no unit; result in G M / c^2 | float; `Uncertain` for `_u` |
| `Blackhole::kerr_photon_orbit_radius_rg` | plain, _u, _propagate | spin | spin has no unit; result in G M / c^2 | float; `Uncertain` for `_u` |
| `Blackhole::kerr_orbit_specific_energy` | plain, _u, _propagate | spin, radius_rg | spin has no unit; radius in G M / c^2; result in units of the rest-mass energy | float; `Uncertain` for `_u` |
| `Blackhole::kerr_isco_efficiency` | plain, _u, _propagate | spin | spin has no unit; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::kerr_orbital_frequency_hz` | plain, settings, _u, _propagate | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | float; `Uncertain` for `_u` |
| `Blackhole::kerr_radial_epicyclic_frequency_hz` | plain, settings, _u, _propagate | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | float; `Uncertain` for `_u` |
| `Blackhole::kerr_vertical_epicyclic_frequency_hz` | plain, settings, _u, _propagate | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | float; `Uncertain` for `_u` |
| `Blackhole::kerr_spin_from_isco_efficiency` | plain, _u, _propagate | efficiency | efficiency has no unit; result is the spin | float; `Uncertain` for `_u` |
| `Blackhole::accretion_eddington_luminosity_erg_s` | plain, settings, _u, _propagate | mass_msun | mass in solar masses; result in erg/s | float; `Uncertain` for `_u` |
| `Blackhole::accretion_eddington_accretion_rate_msun_yr` | plain, settings, _u, _propagate | mass_msun | mass in solar masses; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::accretion_thin_disc_flux` | plain, settings, _u, _propagate | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2 | float; `Uncertain` for `_u` |
| `Blackhole::accretion_thin_disc_temperature` | plain, settings, _u, _propagate | mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg | as thin_disc_flux; result in K | float; `Uncertain` for `_u` |
| `Blackhole::accretion_disc_viscous_time_yr` | plain, settings, _u, _propagate | mass_msun, radius_rg, viscosity_alpha, aspect_ratio | mass in solar masses; radius in G M / c^2; result in Julian years | float; `Uncertain` for `_u` |
| `Blackhole::accretion_toomre_q_gas` | plain, settings, _u, _propagate | sound_speed, epicyclic_frequency, surface_density | sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit | float; `Uncertain` for `_u` |
| `Blackhole::accretion_bondi_radius` | plain, settings, _u, _propagate | mass_msun, sound_speed | mass in solar masses; sound speed in m/s; result in metres | float; `Uncertain` for `_u` |
| `Blackhole::accretion_bondi_eigenvalue` | plain, _u, _propagate | adiabatic_index | no unit | float; `Uncertain` for `_u` |
| `Blackhole::accretion_bondi_accretion_rate_msun_yr` | plain, settings, _u, _propagate | mass_msun, density, sound_speed, adiabatic_index | mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::accretion_bondi_hoyle_lyttleton_rate_msun_yr` | plain, settings, _u, _propagate | mass_msun, density, sound_speed, relative_speed | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::winds_momentum_driven_critical_mass_msun` | plain, settings, _u, _propagate | velocity_dispersion_km_s, gas_fraction | sigma in km/s; result in solar masses | float; `Uncertain` for `_u` |
| `Blackhole::winds_energy_driven_shell_speed_km_s` | plain, settings, _u, _propagate | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio | sigma in km/s; result in km/s | float; `Uncertain` for `_u` |
| `Blackhole::winds_energy_driven_outflow_speed_km_s` | plain, settings, _u, _propagate | velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index | sigma in km/s; result in km/s | float; `Uncertain` for `_u` |
| `Blackhole::subgrid_capped_bondi_rate_msun_yr` | plain, settings, _u, _propagate | mass_msun, density, sound_speed, relative_speed, boost_factor | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::subgrid_rotation_limited_accretion_factor` | plain, _u, _propagate | sound_speed, rotation_speed, viscosity_parameter | speeds in one unit; no unit for the result | float; `Uncertain` for `_u` |
| `Blackhole::subgrid_density_boost_factor` | plain, settings, _u, _propagate | hydrogen_density_cm3 | n in hydrogen atoms for each cm^3; no unit for the result | float; `Uncertain` for `_u` |
| `Blackhole::subgrid_thermal_feedback_power_erg_s` | plain, settings, _u, _propagate | accretion_rate_msun_yr | Mdot in solar masses for each year; result in erg/s | float; `Uncertain` for `_u` |
| `Blackhole::subgrid_black_hole_growth_rate_msun_yr` | plain, settings, _u, _propagate | accretion_rate_msun_yr | solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::tde_tidal_radius` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | masses in solar masses, radius in solar radii; result in metres | float; `Uncertain` for `_u` |
| `Blackhole::tde_tidal_radius_rg` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::tde_penetration_factor` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius | star arguments as tidal_radius; pericentre_radius in metres; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::tde_hills_mass_msun` | plain, settings, _u, _propagate | star_mass_msun, star_radius_rsun | star mass in solar masses, radius in solar radii; result in solar masses | float; `Uncertain` for `_u` |
| `Blackhole::tde_debris_energy_spread` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in J/kg | float; `Uncertain` for `_u` |
| `Blackhole::tde_fallback_time_yr` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in Julian years | float; `Uncertain` for `_u` |
| `Blackhole::tde_peak_fallback_rate_msun_yr` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::tde_fallback_rate_msun_yr` | plain, settings, _u, _propagate | time_yr, mass_msun, star_mass_msun, star_radius_rsun | time in years, star arguments as tidal_radius; result in solar masses for each year | float; `Uncertain` for `_u` |
| `Blackhole::tde_peak_fallback_eddington_ratio` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::tde_super_eddington_end_time_yr` | plain, settings, _u, _propagate | mass_msun, star_mass_msun, star_radius_rsun | as tidal_radius; result in years | float; `Uncertain` for `_u` |
| `Blackhole::binary_chirp_mass_msun` | plain, _u, _propagate | mass1_msun, mass2_msun | masses and result in solar masses | float; `Uncertain` for `_u` |
| `Blackhole::binary_eccentricity_enhancement` | plain, _u, _propagate | eccentricity | no unit | float; `Uncertain` for `_u` |
| `Blackhole::binary_merger_time_yr` | plain, settings, _u, _propagate | mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity | masses in solar masses, a in parsec; result in years | float; `Uncertain` for `_u` |
| `Blackhole::binary_stellar_hardening_time_yr` | plain, settings, _u, _propagate | semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate | a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years | float; `Uncertain` for `_u` |
| `Blackhole::gw_gw_frequency_hz` | plain, settings, _u, _propagate | orbital_period_yr, redshift | period in years (frame of the source), result in hertz | float; `Uncertain` for `_u` |
| `Blackhole::gw_strain_amplitude_face_on` | plain, settings, _u, _propagate | chirp_mass_msun, gw_frequency_hz, distance_mpc | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::gw_background_characteristic_strain` | plain, _u, _propagate | frequency_hz, amplitude, reference_frequency_hz, spectral_exponent | frequencies in hertz; amplitude and result have no unit | float; `Uncertain` for `_u` |
| `Blackhole::gw_hellings_downs` | plain, _u, _propagate | separation_rad | angle in radians; result has no unit | float; `Uncertain` for `_u` |
| `Blackhole::remnant_final_spin_aligned` | plain, settings, _u, _propagate | mass_ratio, spin1_parallel, spin2_parallel | dimensionless; negative is opposite to L | float; `Uncertain` for `_u` |
| `Blackhole::remnant_final_spin` | plain, settings, _u, _propagate | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad | dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less) | float; `Uncertain` for `_u` |
| `Blackhole::remnant_final_mass_fraction` | plain, settings, _u, _propagate | mass_ratio, spin1_parallel, spin2_parallel | dimensionless | float; `Uncertain` for `_u` |
| `Blackhole::remnant_recoil_speed_km_s` | plain, settings, _u, _propagate | mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad | km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L) | float; `Uncertain` for `_u` |
| `Blackhole::orbit_orbital_period_yr` | plain, settings, _u, _propagate | mass_msun, semi_major_axis_au | mass in solar masses, a in au; result in Julian years | float; `Uncertain` for `_u` |
| `Blackhole::orbit_eccentric_anomaly_rad` | plain, _u, _propagate | mean_anomaly_rad, eccentricity | radians | float; `Uncertain` for `_u` |
| `Blackhole::orbit_true_anomaly_rad` | plain, _u, _propagate | eccentric_anomaly_rad, eccentricity | radians | float; `Uncertain` for `_u` |
| `Blackhole::orbit_sky_offset_north_arcsec` | plain, _u, _propagate | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | float; `Uncertain` for `_u` |
| `Blackhole::orbit_sky_offset_east_arcsec` | plain, _u, _propagate | semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad | a and result in arcseconds, angles in radians | float; `Uncertain` for `_u` |
| `Blackhole::orbit_radial_velocity_km_s` | plain, settings, _u, _propagate | mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer | float; `Uncertain` for `_u` |
| `Blackhole::orbit_schwarzschild_precession_rad` | plain, settings, _u, _propagate | mass_msun, semi_major_axis_au, eccentricity | mass in solar masses, a in au; result in radians | float; `Uncertain` for `_u` |
| `Blackhole::orbit_relativistic_redshift` | plain, settings, _u, _propagate | mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad | mass in solar masses, a in au; result has no dimension | float; `Uncertain` for `_u` |
| `Blackhole::orbit_roemer_delay_s` | plain, settings, _u, _propagate | semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | a in au, angles in radians; result in seconds | float; `Uncertain` for `_u` |
| `Blackhole::orbit_shapiro_delay_s` | plain, settings, _u, _propagate | mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad | mass in solar masses, angles in radians; result in seconds | float; `Uncertain` for `_u` |
| `Blackhole::remnant_qnm_frequency_hz` | plain, settings, _u, _propagate | mode_key (string), mass_final_msun, spin_final | mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz | float; `Uncertain` for `_u` |
| `Blackhole::remnant_qnm_quality_factor` | plain, _u, _propagate | mode_key (string), spin_final | dimensionless | float; `Uncertain` for `_u` |
| `Blackhole::batch_horizon_radius_rg` | batch | spin | spin has no unit; result in G M / c^2 | array of float |
| `Blackhole::batch_isco_radius_rg` | batch | spin | spin has no unit; result in G M / c^2 | array of float |
| `Blackhole::batch_photon_orbit_radius_rg` | batch | spin | spin has no unit; result in G M / c^2 | array of float |
| `Blackhole::batch_isco_efficiency` | batch | spin | spin has no unit; result has no unit | array of float |
| `Blackhole::batch_orbital_frequency_hz` | batch | mass_msun, spin, radius_rg | mass in solar masses; radius in G M / c^2; result in hertz | array of float |
| `Blackhole::batch_gw_frequency_hz` | batch | orbital_period_yr, redshift | period in years (frame of the source), result in hertz | array of float |
| `Blackhole::batch_strain_amplitude_face_on` | batch | chirp_mass_msun, gw_frequency_hz, distance_mpc | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit | array of float |

| C function | PHP method | Use |
|---|---|---|
| `settings_size` | `Settings::defaults` | the size of the settings block (internal) |
| `settings_align` | `Settings::defaults` | the alignment of the settings block (internal) |
| `settings_default` | `Settings::defaults` | makes the default settings |
| `settings_get` | `Settings::get` | reads one setting: `Measured` (value, deviation) |
| `settings_set` | `Settings::set` | sets one setting: key, value, standard deviation |
| `settings_set_fraction` | `Settings::setFraction` | sets an exact setting: key, num, den |
| `settings_set_named` | `Settings::setNamed` | sets a setting to a named value |
| `settings_apply_yaml` | `Settings::applyYaml` | applies a YAML text; gives the keys applied |
| `settings_apply_env_text` | `Settings::applyEnvText` | applies the text of a `.env` file |
| `settings_apply_env_var` | `Settings::applyEnv` | applies `RICEMATH_BLACKHOLE_*` variables |
| `settings_yaml` | `Settings::yaml` | writes the settings as YAML text |
| `settings_fingerprint` | `Settings::fingerprint` | gives the fingerprint (hex text) |
| `settings_validate` | `Settings::validate` | checks the settings; throws `BlackholeException` |
| `settings_info_count` | `Settings::info` | gives the number of settings (used by `info`) |
| `settings_info` | `Settings::info` | gives key, unit, citation, locator and text |

<!-- end functions -->

## Release notes

- First version: all functions of the C header, the forms `_u` and `_propagate`, the batch calls, the settings
  calls, and the exception `BlackholeException`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
