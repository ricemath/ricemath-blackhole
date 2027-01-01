<!-- user-page -->
# pyrmathblackhole

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Formulas of black hole theory (Kerr orbits, accretion, winds, tidal disruption, binaries, gravitational waves,
remnants) for Python. Each number that a paper measured is a setting with a citation, so you can say in a paper
which numbers you used. The package calls a C library with `ctypes`. It has no dependency.

## Install

```sh
pip install pyrmathblackhole
```

The wheel holds the C library. To build from a source checkout, run `cargo build --release -p ricemath-blackhole-capi`
and then `pip install ./python`. Python 3.10 or later is needed.

## A first call

The code blocks on this page are run by the test gate (`python/tests/test_user_page.py`) and their output is compared.

```pycon
>>> import pyrmathblackhole as rb
>>> rb.kerr.isco_radius_rg(0.5)
4.233002529530825

```

The result is in units of G M / c^2. A plain number in gives a plain `float` out.

## Number types

Each scalar function keeps one name. All `float` inputs use the plain C call with
unchanged result bits. All integer or `fractions.Fraction` inputs use checked number
forms. The scalar functions in this release return rounded floats for ratios; a form
marked exact returns a `Fraction`. No current scalar formula is marked exact.

```pycon
>>> from fractions import Fraction
>>> rb.kerr.horizon_radius_rg(0.0)
2.0
>>> rb.kerr.horizon_radius_rg(0)
2.0
>>> rb.kerr.horizon_radius_rg(Fraction(0, 1))
2.0
>>> import numpy as np
>>> float(rb.kerr.horizon_radius_rg(np.float32(0)))
2.0

```

NumPy is optional. It is not imported by this package. When every real input is a
`numpy.float32`, the result is a `numpy.float32`, calculated in double precision and
rounded once. An output outside the finite float32 range is an error. Mixed floating
inputs use the plain call. In a mix with a float, each integer must fit that float
exactly; `2**53 + 1` is refused. Rounded integer forms apply the same check. Ratio
numerators and denominators must fit signed 64-bit integers. A zero denominator and
`bool` are refused. `Measured` inputs and `correlation=` retain the uncertainty call.
Explicit settings and changes to package settings apply to each form.

The shared index also names forms the present binding cannot carry:

| Indexed function | Reason |
|---|---|
| `batch.batch_kernel`, `batch.force_scalar_kernel` | Rust kernel selection is internal, with no scalar real arguments. |
| `batch.horizon_radius_rg_batch`, `batch.isco_radius_rg_batch`, `batch.photon_orbit_radius_rg_batch`, `batch.isco_efficiency_batch` | Existing double buffers carry plain values; the index defines no float32, integer or ratio buffer form. |
| `batch.orbital_frequency_hz_batch`, `batch.gw_frequency_hz_batch`, `batch.strain_amplitude_face_on_batch` | Existing double buffers carry plain values; the index defines no float32, integer or ratio buffer form. |
| `exact.fraction` | Takes an integer numerator and denominator. Python uses `Fraction`; there is no scalar C export, including for the indexed float32 conversion. |
| `settings.named_set_value` | A text-key lookup with a measured result; use settings access rather than scalar number forms. |
| `uncertain.linear_from_log10`, `uncertain.log10_from_linear` | Take measured structures; the present C binding has no exports carrying these structures. |

## The same call with an uncertainty

Give a `rb.Measured(value, std_dev)` and the result is an `Uncertain`: a float with `std_dev` and an optional
`warning`. It can be the argument of the next call.

```pycon
>>> r = rb.kerr.isco_radius_rg(rb.Measured(0.5, 0.01))
>>> round(r, 6), round(r.std_dev, 6), r.warning
(4.233003, 0.039148, None)

```

## Arrays

Each function in the table `batch` below has a `_batch` form. It takes a list, an `array.array` or any object with
the buffer protocol (a NumPy array of float64 works; NumPy is not needed) and gives an `array.array('d')`.

```pycon
>>> rb.kerr.isco_radius_rg_batch([0.0, 0.5, 0.9])
array('d', [6.0, 4.233002529530825, 2.3208830417618875])

```

An invalid element gives NaN. The first error is raised and its `index` is the position of that element.

```pycon
>>> try:
...     rb.kerr.isco_radius_rg_batch([0.0, 2.0])
... except rb.RicemathError as error:
...     print(error.kind, error.key, error.index)
BadValue spin 1

```

Batch forms: `kerr.horizon_radius_rg_batch`, `kerr.isco_radius_rg_batch`, `kerr.photon_orbit_radius_rg_batch`,
`kerr.isco_efficiency_batch`, `kerr.orbital_frequency_hz_batch`, `gw.gw_frequency_hz_batch`,
`gw.strain_amplitude_face_on_batch`. The three last ones also take `settings=`.

## Settings and the settings file

A setting is a cited constant that you can change. `rb.settings` is built at import from the defaults, then the file
that `RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`. The package never searches a folder.
A program changes it with attributes. One call takes `settings=` (a `Settings`, or a dict of keys).

```pycon
>>> s = rb.Settings()
>>> s.hills_critical_radius_rg = (3.0, 0.1)      # a value and its standard deviation
>>> s.hills_critical_radius_rg
Measured(3.0, 0.1)

```

A settings file is a small YAML text with the section `blackhole` (other sections are ignored):

```yaml
blackhole:
  hills_critical_radius_rg: 3.0
  hills_critical_radius_rg_sd: 0.1
  constants.speed_of_light: 299792458
```

```pycon
>>> import os, tempfile
>>> folder = tempfile.mkdtemp()
>>> path = os.path.join(folder, "ricemath.yml")
>>> with open(path, "w") as handle:
...     _ = handle.write("blackhole:\n  hills_critical_radius_rg: 3.0\n  hills_critical_radius_rg_sd: 0.1\n")
>>> s = rb.Settings.from_file(path)
>>> s.hills_critical_radius_rg
Measured(3.0, 0.1)

```

`describe()` says which numbers are used: for each key the value, the standard deviation, the unit, the citation and
where the value came from (`default`, `file` with its line, `environment` variable, or `program`).
`as_dict=True` gives a dictionary.

```pycon
>>> row = s.describe(as_dict=True)["hills_critical_radius_rg"]
>>> row["value"], row["std_dev"], row["source"]["kind"], row["source"]["line"]
(3.0, 0.1, 'file', 2)
>>> s.describe(as_dict=True)["fallback_decay_index"]["source"]
{'kind': 'default'}
>>> s.describe().splitlines()[0]
"constants = 'codata2022_iau2015' [-] cite: spec/constants.tsv; source: default"

```

The same keys in an environment: `RICEMATH_BLACKHOLE_HILLS_CRITICAL_RADIUS_RG=3.0` and
`RICEMATH_BLACKHOLE_HILLS_CRITICAL_RADIUS_RG_SD=0.1`. A `.` of a key is written `__`.
`rb.load_env_file(".env")` reads a `.env` file without a change to `os.environ`.

## How to read an error

Every error is a `ValueError` and a `rb.RicemathError` with the fields `kind`, `reason`, `key`, `line` and `file`.
`SettingError` is a wrong value or key in a call, `ConfigError` is a config text that the parser refuses (its `line`
and `file` tell where), `LibraryError` is another status of the C library.

```pycon
>>> try:
...     rb.kerr.isco_radius_rg(2.0)
... except rb.SettingError as error:
...     print(error.kind, "|", error.key, "|", error.reason)
BadValue | spin | the argument is outside its range
>>> try:
...     rb.Settings().apply_yaml("blackhole:\n  no_such_key: 1\n", file="x.yml")
... except rb.ConfigError as error:
...     print(error)
x.yml: line 2: UnknownKey: unknown key

```

## Functions and units

An argument with no unit in its name is SI or has no dimension; other units are in the name. Each function has
`settings=` and `correlation=` (the matrix of the inputs, for the gradient). See `docs/pages/functions.md`.

### `kerr`

| Function | Units |
|---|---|
| `kerr.gravitational_radius` | mass in solar masses; result in metres. |
| `kerr.horizon_radius_rg` | spin has no unit; result in G M / c^2. |
| `kerr.isco_efficiency` | spin has no unit; result has no unit. |
| `kerr.isco_radius_rg` | spin has no unit; result in G M / c^2. |
| `kerr.orbit_specific_energy` | spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. |
| `kerr.orbital_frequency_hz` | mass in solar masses; radius in G M / c^2; result in hertz. |
| `kerr.photon_orbit_radius_rg` | spin has no unit; result in G M / c^2. |
| `kerr.radial_epicyclic_frequency_hz` | mass in solar masses; radius in G M / c^2; result in hertz. |
| `kerr.spin_from_isco_efficiency` | efficiency has no unit; result is the spin. |
| `kerr.vertical_epicyclic_frequency_hz` | mass in solar masses; radius in G M / c^2; result in hertz. |

### `accretion`

| Function | Units |
|---|---|
| `accretion.bondi_accretion_rate_msun_yr` | mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. |
| `accretion.bondi_eigenvalue` | no unit. |
| `accretion.bondi_hoyle_lyttleton_rate_msun_yr` | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. |
| `accretion.bondi_radius` | mass in solar masses; sound speed in m/s; result in metres. |
| `accretion.disc_viscous_time_yr` | mass in solar masses; radius in G M / c^2; result in Julian years. |
| `accretion.eddington_accretion_rate_msun_yr` | mass in solar masses; result in solar masses for each year. |
| `accretion.eddington_luminosity_erg_s` | mass in solar masses; result in erg/s. |
| `accretion.thin_disc_flux` | mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. |
| `accretion.thin_disc_temperature` | as thin_disc_flux; result in K. |
| `accretion.toomre_q_gas` | sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. |

### `winds`

| Function | Units |
|---|---|
| `winds.energy_driven_outflow_speed_km_s` | sigma in km/s; result in km/s. |
| `winds.energy_driven_shell_speed_km_s` | sigma in km/s; result in km/s. |
| `winds.momentum_driven_critical_mass_msun` | sigma in km/s; result in solar masses. |

### `subgrid`

| Function | Units |
|---|---|
| `subgrid.black_hole_growth_rate_msun_yr` | solar masses for each year. |
| `subgrid.capped_bondi_rate_msun_yr` | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. |
| `subgrid.density_boost_factor` | n in hydrogen atoms for each cm^3; no unit for the result. |
| `subgrid.rotation_limited_accretion_factor` | speeds in one unit; no unit for the result. |
| `subgrid.thermal_feedback_power_erg_s` | Mdot in solar masses for each year; result in erg/s. |

### `tde`

| Function | Units |
|---|---|
| `tde.debris_energy_spread` | as tidal_radius; result in J/kg. |
| `tde.fallback_rate_msun_yr` | time in years, star arguments as tidal_radius; result in solar masses for each year. |
| `tde.fallback_time_yr` | as tidal_radius; result in Julian years. |
| `tde.hills_mass_msun` | star mass in solar masses, radius in solar radii; result in solar masses. |
| `tde.peak_fallback_eddington_ratio` | as tidal_radius; result has no unit. |
| `tde.peak_fallback_rate_msun_yr` | as tidal_radius; result in solar masses for each year. |
| `tde.penetration_factor` | star arguments as tidal_radius; pericentre_radius in metres; result has no unit. |
| `tde.super_eddington_end_time_yr` | as tidal_radius; result in years. |
| `tde.tidal_radius` | masses in solar masses, radius in solar radii; result in metres. |
| `tde.tidal_radius_rg` | as tidal_radius; result has no unit. |

### `binary`

| Function | Units |
|---|---|
| `binary.chirp_mass_msun` | masses and result in solar masses. |
| `binary.eccentricity_enhancement` | no unit. |
| `binary.merger_time_yr` | masses in solar masses, a in parsec; result in years. |
| `binary.stellar_hardening_time_yr` | a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. |

### `gw`

| Function | Units |
|---|---|
| `gw.background_characteristic_strain` | frequencies in hertz; amplitude and result have no unit. |
| `gw.gw_frequency_hz` | period in years (frame of the source), result in hertz. |
| `gw.hellings_downs` | angle in radians; result has no unit. |
| `gw.strain_amplitude_face_on` | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. |

### `remnant`

| Function | Units |
|---|---|
| `remnant.final_mass_fraction` | dimensionless. |
| `remnant.final_spin` | dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). |
| `remnant.final_spin_aligned` | dimensionless; negative is opposite to L. |
| `remnant.qnm_frequency_hz` | mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. |
| `remnant.qnm_quality_factor` | dimensionless. |
| `remnant.recoil_speed_km_s` | km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). |

### `orbit`

| Function | Units |
|---|---|
| `orbit.eccentric_anomaly_rad` | radians. |
| `orbit.orbital_period_yr` | mass in solar masses, a in au; result in Julian years. |
| `orbit.radial_velocity_km_s` | mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. |
| `orbit.relativistic_redshift` | mass in solar masses, a in au; result has no dimension. |
| `orbit.roemer_delay_s` | a in au, angles in radians; result in seconds. |
| `orbit.schwarzschild_precession_rad` | mass in solar masses, a in au; result in radians. |
| `orbit.shapiro_delay_s` | mass in solar masses, angles in radians; result in seconds. |
| `orbit.sky_offset_east_arcsec` | a and result in arcseconds, angles in radians. |
| `orbit.sky_offset_north_arcsec` | a and result in arcseconds, angles in radians. |
| `orbit.true_anomaly_rad` | radians. |


The same library is also available for C#: see `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

The Perl package `Math::RiceMath::Blackhole` has the same function names, settings and errors. See `perl/README.md`.

The MATLAB and GNU Octave package `ricemath.blackhole` in `matlab/` has the same function names, settings and errors (see `matlab/README.md`).

The same functions are in the Excel add-in `excel-xll/` (worksheet functions `BLACKHOLE_<NAME>`); see `excel-xll/README.md`.

## Other languages

The same library is also available for COBOL (folder `cobol/` of the source tree; see `cobol/README.md`).

Excel (Office.js) has the same functions in `excel/`. See `excel/README.md`.

The library is also available for Java: see `java/README.md`.

The Ada library `ricemath_blackhole` in `ada/` has the same function names, settings and errors, without the forms with an uncertainty. See `ada/README.md`.

The Go package in `go/` (module `ricemath.com/blackhole`) has the same function names (in PascalCase), settings and errors. See `go/README.md`.

## Release notes

- 0.1.0 (not released): first version. One function for each function of the C library, the uncertain forms, arrays, settings and the settings file.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
