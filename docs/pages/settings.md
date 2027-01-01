# Settings

Each number that a paper measured is a setting with a citation. `Settings::DEFAULT` holds the defaults.
There are three ways to set a number.

1. **In code.** Write the field: `s.constants.speed_of_light = Measured::exact(3.0e8);` or call
   `s.set("constants.speed_of_light", Measured::exact(3.0e8))`. Select a named set with
   `s.set_named("constants", "codata2022_iau2015")`.
2. **In a YAML file.** `s.apply_yaml(text)` reads the section `blackhole` and ignores the other sections.
3. **In environment variables.** `s.apply_env_var(name, value)` for one variable, or `s.apply_env_text(text)`
   for the text of a `.env` file. The name is `RICEMATH_BLACKHOLE_` and the key in capitals; a `.` is written `__`.

The core never reads a file or the environment: you give it the text.

## Text forms

```yaml
blackhole:
  constants: codata2022_iau2015            # a named set
  constants.gravitational_constant: 6.7e-11  # one value
  constants.gravitational_constant_sd: 1e-14 # its standard deviation
  constants:                               # the same as a block
    set: codata2022_iau2015
    speed_of_light: 3e8
```

```sh
RICEMATH_BLACKHOLE_CONSTANTS__GRAVITATIONAL_CONSTANT=6.7e-11
RICEMATH_BLACKHOLE_CONSTANTS__GRAVITATIONAL_CONSTANT_SD=1e-14
```

A value without `_sd` is exact. A named set replaces the whole set; single values are applied after it.
An `apply` call changes nothing when it returns an error. `yaml()` writes the settings back, and
`fingerprint()` gives a 64-bit FNV-1a number of that text (not a security hash).

## Errors

`ConfigError { kind, line, start, end }`: the line (first line 1; 0 for `set`) and the byte range of the wrong text.

| Kind | Meaning |
|---|---|
| `UnknownKey` | the key is not a setting |
| `UnknownSet` | the name is not a named set of that field |
| `BadNumber` | the value is not a finite number |
| `OutOfRange` | the value is outside its range (constants must be finite and above 0) |
| `NegativeStdDev` | a standard deviation is below 0 |
| `BadSyntax` | the text is not in the accepted form (for example a tab in the indentation) |
| `TooDeep` | a block is deeper than two levels below the section |
| `DuplicateKey` | a key occurs two times |
| `DuplicateSection` | the section `blackhole` occurs two times |
| `NotSupported` | correct YAML outside the subset (list, flow mapping, anchor) |

## Fractions in config text and `set_fraction`

An exact number can be a fraction `p/q` of two integers: an optional sign, digits, `/`, digits, with no space,
no decimal point and no exponent. `q` is 1 or more, and `p` and `q` are at most 2^53 in size. The value is the
`f64` nearest to the fraction. The form works for a value and for a `_sd` line, in the `.yml` form and in the
`.env` form, and it follows the quote rules of each other number. Each other text with a `/` is `BadNumber`.

```yaml
blackhole:
  constants.gravitational_constant: 1/3
```

```sh
RICEMATH_BLACKHOLE_CONSTANTS__GRAVITATIONAL_CONSTANT=1/3
```

In code, `Settings::set_fraction(key, num, den)` sets a value to the fraction with a standard deviation of 0:

```rust
# use ricemath_blackhole::Settings;
let mut s = Settings::DEFAULT;
s.set_fraction("constants.gravitational_constant", 1, 3).unwrap();
```

`yaml()` writes an exact value as a fraction when its decimal text is longer than 15 significant digits and a
fraction with a denominator of at most 100000 gives the same `f64`. The text reads back to the same bits.

## Settings used by `kerr`

The module `kerr` adds no setting. `gravitational_radius`, `orbital_frequency_hz`,
`radial_epicyclic_frequency_hz` and `vertical_epicyclic_frequency_hz` use `constants.solar_mass_parameter` and
`constants.speed_of_light`; their `_u` and `_propagate` forms add the standard deviations of these two.

## Settings used by `accretion`

| Key | Default | Range | Meaning |
|---|---|---|---|
| `electron_mean_molecular_weight` | 1 (exact) | 1 to 2.5 | `mu_e` of the Eddington luminosity; 1 is pure ionized hydrogen; `2/(1+X)` for the hydrogen mass fraction `X` |
| `eddington_rate_efficiency` | 1/10 (exact) | above 0, at most 1 | efficiency in the Eddington accretion rate; 1 gives `L_Edd / c^2` |
| `bondi_radius_factor` | 1 (exact) | 1 to 2 | the Bondi radius is `factor G M / c_s^2`; 2 gives `2 G M / c_s^2` |
| `bondi_hoyle_factor` | 4 (exact) | above 0, at most 4 | factor of the Bondi-Hoyle-Lyttleton rate; 4 is Eq. 32 of Edgar 2004, 2 is Eq. 31 |

Each default is a choice of definition. The keys are flat names (`Settings::set("bondi_hoyle_factor", ...)`).

The module `winds` adds `radiative_efficiency` (default 1/10, exact; above 0 and below 1): the efficiency `eta` of the
accretion that drives a wind. The default is a choice of the library. Record `bs09_feedback` (its eps_r) is the
citation; `read: none`.

The settings `density_boost` and `thermal_feedback` are set fields: each holds a named set of calibration
coefficients. Select one with `set_named("density_boost", "dubois12_boost")` or the config text key
`density_boost.set`. Defaults: `bs09_boost` and `bs09_feedback`; each default is a choice of the library and no judgment
about the papers. A coefficient is a key of its own: `density_boost.threshold_density_cm3` (above 0),
`density_boost.slope` (0 or larger), `thermal_feedback.radiative_efficiency` (above 0, below 1) and
`thermal_feedback.coupling_efficiency` (above 0, at most 1); each has an `_sd` key. To make a set exact, keep its
standard deviations at 0 (they are 0 in the shipped sets).

The module `tde` adds five settings (all exact; each default is a choice of the library). Records are
`read: none`.

| Key | Default | Range | Meaning |
|---|---|---|---|
| `tidal_radius_structure_factor` | 1 | above 0 | `eta` in `r_t = R (eta^2 M / m)^(1/3)` (record `gezari21_tidal_radius_eta`) |
| `hills_critical_radius_rg` | 2 | 1 to 6 | radius `x` in units of `G M / c^2` below which the star is swallowed whole; 2 is the Schwarzschild radius (record `stone_metzger16_hills_mass`) |
| `debris_energy_spread_factor` | 1 | above 0 | `k` of the energy spread, of order 1, dependent on the structure of the star and on the spin (records `stone_metzger16_energy_spread`, `stone13_energy_spread_frozen_tidal`) |
| `bound_debris_fraction` | 1/2 | above 0, at most 1 | `w`, the bound fraction of the star mass (record `lodato09_fallback_rate`) |
| `fallback_decay_index` | 5/3 | above 1 | `n` of the decay law `t^(-n)` (record `lodato09_fallback_rate`); the file holds the nearest `f64` of 5/3 |

| Set field | Default set | Use |
|---|---|---|
| `eccentric_merger_time` | `mandel21_merger_time_fit` | the three terms (`coefficient_1..3`, `exponent_1..3`) of the eccentric merger time of `binary::merger_time_yr`; the default is a choice of the library. Select with `set_named("eccentric_merger_time", ...)`; the coefficients are the keys `eccentric_merger_time.coefficient_1` and so on, and the range of the fit is `eccentric_merger_time.valid_min.eccentricity` and `.valid_max.eccentricity` |
| `remnant_spin` | `barausse09_spin_aligned` | the coefficients `s4`, `s5`, `t0`, `t2`, `t3` of `remnant::final_spin_aligned` and `remnant::final_spin`; the default is a choice of the library. Select with `set_named("remnant_spin", ...)` |
| `radiated_energy` | `bmr12_radiated_energy_equal_mass` | the coefficients `p0` and `p1` of `remnant::final_mass_fraction`; the default is a choice of the library |
| `recoil` | `gerosa_kesden16_kick` | the ten coefficients of `remnant::recoil_speed_km_s`; the default is a choice of the library |
| `quasinormal_mode` | `berti06_l2_m2_n0` | the coefficients `f1..f3`, `q1..q3` and the range of the final spin of one quasinormal mode; seven named sets (below); the default is a choice of the library. Use it as `&settings.quasinormal_mode` |

## Python form

The package `pyrmathblackhole` has the same keys and the same text forms (see `python/README.md`).

```python
import pyrmathblackhole as rb
s = rb.Settings()                          # the defaults
s.constants.speed_of_light = (3.0e8, 0.0)  # in code: a value and its standard deviation
s = rb.Settings.from_file("ricemath.yml")  # a YAML file, section `blackhole`
s = rb.Settings.from_env()                 # RICEMATH_BLACKHOLE_*
s.describe()                               # text: value, standard deviation, unit, citation, source
s.describe(as_dict=True)                   # the same as a dictionary
```

`describe()` gives for each key where the value came from: `default`, `file` (with the line), `environment`
(with the variable name) or `program`. A call takes `settings=` (a `Settings` or a dict of keys).

In R, `settings_validate(settings = NULL)` checks every value through the C validator.
It returns invisible `TRUE` on success and signals `ricemath_blackhole_error` for invalid settings.
See `r/README.md`.

The COBOL package (`cobol/README.md`) has the same settings calls as the R package: defaults, text of a file given to `rm_blackhole_settings_apply_yaml`, the variables `RICEMATH_BLACKHOLE_*` (`RMBENV`), YAML output and the description of each key.

## Excel (Office.js)

The Excel functions take the settings as YAML text in the last input `settings`.
`SETTINGS_DEFAULT` returns the built-in defaults. `SETTINGS_GET` returns the value and standard deviation;
`SETTINGS_SET`, `SETTINGS_SET_FRACTION`, `SETTINGS_SET_NAMED` and `SETTINGS_APPLY_YAML` edit a copy and return YAML text.
`SETTINGS_VALIDATE` returns true or an error. `SETTINGS_FINGERPRINT` returns decimal text to preserve all 64 bits.
`SETTINGS_FROM_YAML`, `SETTINGS_FROM_ENV`, `SETTINGS_SET_DEFAULT`, `SETTINGS_YAML` and `DESCRIBE_SETTINGS` have the same use as the R functions of the same names. See `excel/README.md`.

The C# assembly in `csharp/` has the same settings: `Settings.Defaults()`, `Settings.FromFile`, `Settings.FromEnvironment`, `Settings.SetDefault`, `With`, `WithFraction`, `Get`, `ToYaml`, `Fingerprint`, `Validate` and `Describe`. See `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## Perl form

The Perl package `Math::RiceMath::Blackhole` has the same keys and the same text forms. The options of a call
take `settings => $settings` (see `perl/README.md`).

```perl
my $s = settings( "constants.speed_of_light" => 3e8 );
set_default_settings($s);
```

## MATLAB and GNU Octave form

The package `ricemath.blackhole` has the same keys and the same text forms: `settings_from_file`, `settings_from_env`, `set_default_settings`, `settings_validate`, `settings_yaml` and `describe_settings` (see `matlab/README.md`). The C library parses all text.

## Excel

In the Excel add-in `excel-xll/` the last argument `settings` is a YAML text of this format. The functions `BLACKHOLE_SETTINGS`, `BLACKHOLE_SETTINGS_FROM_FILE`, `BLACKHOLE_SETTINGS_FROM_ENV`, `BLACKHOLE_SET_DEFAULT`, `BLACKHOLE_SETTINGS_GET` and `BLACKHOLE_SETTINGS_DESCRIBE` work with it. See `excel-xll/README.md`.

## Java form

In Java, `Settings.defaults()`, `Settings.fromFile`, `Settings.fromEnv`, `Settings.setDefault`, `yaml()` and `describe()` give the same settings as the other languages (see `java/README.md`).

## Ada form

In Ada, `Settings_Default`, `Settings_From_File`, `Settings_From_Env`, `Settings_From_Config`, `Set_Default_Settings`, `Settings_Yaml` and `Settings_Describe` give the same settings as the other languages (see `ada/README.md`).

## Go form

The Go package has the same keys and the same text forms: `FromYAML`, `SettingsFromFile` and `SettingsFromEnv`. See `go/README.md`.
