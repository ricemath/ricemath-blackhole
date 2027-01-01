<!-- user-page -->
# ricemathblackhole

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

R package for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid models, tidal disruption,
binaries, gravitational waves, remnants and orbits. The functions call the C library of ricemath-blackhole, so
an R result has the same bits as the Rust result.

## Install

Build the C library (`cargo build --release -p ricemath-blackhole-capi`), then give the package the include
folder and the static library file, and install it from the folder `r/`:

```sh
RMB_CAPI_INCLUDE=capi/include RMB_CAPI_LIB=target/release/libricemath_blackhole_capi.a R CMD INSTALL r
```

## Use

Each function takes numeric vectors (recycled to one length) and the arguments `std_dev` and `settings`.
The function names are the module and the function: `kerr_isco_radius_rg`, `accretion_eddington_luminosity_erg_s`.

```r
library(ricemathblackhole)
kerr_isco_radius_rg(c(0, 0.5, 1))
kerr_isco_radius_rg(0.5, std_dev = 0.01)
tryCatch(kerr_isco_radius_rg(2), ricemath_blackhole_error = function(e) e$kind)
```

```text
[1] 6.000000 4.233003 1.000000
     value    std_dev warning
1 4.233003 0.03914789    <NA>
[1] "OutOfRange"
```

`std_dev` gives an uncertain result: a data frame with the columns `value`, `std_dev` and `warning`. A function with
more than one argument takes a named list, for example `std_dev = list(mass_msun = 0.1)`.

## Batch calls

The vector functions also provide the seven batch operations of the C library:

| C operation | R function |
| --- | --- |
| `batch_gw_frequency_hz_with` | `gw_gw_frequency_hz` |
| `batch_horizon_radius_rg` | `kerr_horizon_radius_rg` |
| `batch_isco_efficiency` | `kerr_isco_efficiency` |
| `batch_isco_radius_rg` | `kerr_isco_radius_rg` |
| `batch_orbital_frequency_hz_with` | `kerr_orbital_frequency_hz` |
| `batch_photon_orbit_radius_rg` | `kerr_photon_orbit_radius_rg` |
| `batch_strain_amplitude_face_on_with` | `gw_strain_amplitude_face_on` |

Pass a vector for each input, or a scalar to reuse it for every element. The result is a numeric
vector; an empty input gives an empty result. A failure reports the first failing element in `index`.
The frequency and strain functions accept `settings` for the `_with` operations.

## Errors

An error is a condition of class `ricemath_blackhole_error` with the fields `kind`, `argument` and `reason`
(and `index`, the element of the vector that failed).

## Settings

`settings()` gives the settings of the package. When the package is loaded it reads the file that the variable
`RICEMATH_CONFIG` names and then the variables `RICEMATH_BLACKHOLE_*`. No other file is read. The C library
parses the text.

```r
s <- settings(constants.speed_of_light = 3e8)
kerr_gravitational_radius(1, settings = s)
set_default_settings(s)
```

Other functions: `settings_from_file()`, `settings_from_env()`, `settings_get()`, `settings_set()`,
`settings_yaml()`, `settings_validate()` and `describe_settings()`. See `docs/pages/settings.md` for the keys.

`settings_validate(s)` checks every value using the C validator and returns invisible `TRUE`.
Invalid values signal a `ricemath_blackhole_error`. It accepts the same settings argument as the numeric calls.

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

- 0.1.0 (not released): first version. One R function for each function of the library, with vectors, `std_dev`, `settings` and the settings functions.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
