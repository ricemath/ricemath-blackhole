# ricemath-blackhole

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Formulas of black hole theory with cited, settable constants and uncertainty.

This library holds the short formulas of black hole theory that papers and simulations repeat: Kerr radii, orbits and frequencies, thin disc and Bondi accretion, wind feedback and the subgrid rules of simulations, tidal disruption scalings, binary evolution and gravitational-wave formulas, merger remnants and ringdown, and the post-Newtonian terms of orbits near a black hole.

Guides for common tasks: [the guide index](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/guide/index.md).

## Install

There is no release yet: `publish = false` is set in `Cargo.toml`. When the crate is published, you add it with:

```text
cargo add ricemath-blackhole
```

The default build has the feature `std`. To build without the standard library (for a small chip with no `std`), add the crate with `default-features = false`:

```toml
[dependencies]
ricemath-blackhole = { version = "0.1", default-features = false }
```

The features you can select are:

- `std`: on by default. It adds `std::error::Error` for the error types; the mathematics is the same without it.
- `simd`: off by default. It adds AVX2 and NEON kernels for two batch calls; the results have the same bits as the scalar functions.

## Quick start

```rust
use ricemath_blackhole::kerr;

fn main() {
    let spin = 0.9;
    let radius = kerr::horizon_radius_rg(spin).unwrap();
    println!("horizon radius at spin {spin}: {radius:.4} rg");
}
```

The program prints:

```text
horizon radius at spin 0.9: 1.4359 rg
```

## Functions

See [docs/pages/functions.md](docs/pages/functions.md) for each function, its units and its range.
The [validation report](docs/validation-report.md) shows how each function was checked: the source of the expected values, the number of points and the largest difference.

### Number types

Each function `name` takes `f64`. `name_f32` takes `f32` and rounds once when converting the result. `name_u` takes measured numbers. `name_ratio` takes integers and exact ratios; its result is exact when the function has an exact rational formula, and otherwise it returns the `f64` result. A 64-bit integer that `f64` cannot hold is an error. The list is in `docs/number-forms.tsv`.

For example, `kerr::horizon_radius_rg(0.5)` returns `1.8660254037844386`; `kerr::horizon_radius_rg_f32(0.5_f32)` returns `1.8660254_f32`; `kerr::horizon_radius_rg_u(Measured::exact(0.5))` returns a measured result with value `1.8660254037844386`; and `kerr::horizon_radius_rg_ratio((1, 2))` returns `1.8660254037844386`.

## Why

Most papers in this field write these formulas again, with the constants typed by hand. Then two papers that use
"the same" relation can differ, and a reader cannot see why. This library does three things about that:

1. **You can see and change each constant.** A function holds only the form of a formula. Each number that a
   paper measured, fitted or chose is a setting with its citation. You change it as an attribute in your program,
   in a section `blackhole:` of a `.yml` file, or with a `RICEMATH_BLACKHOLE_*` line of a `.env` file.
2. **Each result can have its uncertainty.** Each number is measured (a value and a standard deviation) or
   exact. The simple call uses plain numbers. One more call gives the standard deviation of the result, and for an
   estimate from a fitted relation you get the parts apart: from your inputs, from the coefficients of the
   relation, and the intrinsic scatter.
3. **It is small.** Rust, `no_std`, no memory allocation, two dependencies: `libm` for elementary functions and
   `ricemath-core` for shared measured and uncertainty types, errors and fractions. Packages for Python and other
   languages use the same core, so each language gives the same numbers.
   The library also runs on small processors without an operating system (tested build: ARM Cortex-M4F and M7, Rust target `thumbv7em-none-eabihf`).

The library can write its full settings as text, with the citation of each value, and a short fingerprint of
them. You can print the fingerprint in a paper or attach the text, so that a reader can repeat the calculation.

## Numbers with an uncertainty

See [docs/guide/numbers-with-an-uncertainty.md](docs/guide/numbers-with-an-uncertainty.md): the plain call, `std_dev`, exact numbers, warnings, linked inputs and an example in each language.

## Batch calls

A batch call does one function for each element of a slice. You give the output slice; nothing is allocated.

```rust
use ricemath_blackhole::batch::horizon_radius_rg_batch;

let spin = [0.0, 0.5, 0.9];
let mut radius = [0.0; 3];
horizon_radius_rg_batch(&spin, &mut radius).unwrap();
```

Results have the same bits as the plain function for each element. This is true for each kernel.

The feature `simd` is off by default. Turn it on in your `Cargo.toml`:

```toml
ricemath-blackhole = { version = "0.1", features = ["simd"] }
```

It adds AVX2 (x86-64, chosen at run time) and NEON (ARM64) kernels for `horizon_radius_rg_batch` and
`gw_frequency_hz_batch`. The other batch calls spend their time in `libm` and have no SIMD kernel. The gain is
measured in docs/benchmarks.md; for some calls it is small or none. Without the feature the crate has no
`unsafe` code.

## MATLAB and GNU Octave package

`matlab/` holds the package `ricemath.blackhole`: one function for each function of the library, with arrays, a second output for the uncertain result, the `_propagate` forms and the settings (`RICEMATH_CONFIG` and the variables `RICEMATH_BLACKHOLE_*`). See `matlab/README.md`.

## Licence

MIT OR Apache-2.0, at your option; see LICENSE-MIT and LICENSE-APACHE.
Copyright (c) 2026 Kevin J. Rice.

## WebAssembly

The workspace member `wasm/` builds a `.wasm` file with named exports and no wasm-bindgen. See [docs/wasm.md](docs/wasm.md).

## C library

The workspace member `capi/` gives a C interface with the batch calls. See [docs/c-api.md](docs/c-api.md) for how to build, link and call it, with a complete example.

## Python package

`python/` holds `pyrmathblackhole`, which reads `ricemath.yml`, `.env` and the environment into `Settings`. See `docs/python.md`.

## Java package

`java/` holds the package `com.ricemath.blackhole` (Java 22 or later, no dependency): one static method for each function of the library, the forms with an uncertainty, `Settings` and `BlackholeException`. See `java/README.md`.

## R package

`r/` holds `ricemathblackhole`: one R function for each function of the library, with vectors, `std_dev` and `settings`. It reads `RICEMATH_CONFIG` and the variables `RICEMATH_BLACKHOLE_*` when it is loaded. See `r/README.md` and `docs/r.md`.

## COBOL package

`cobol/` holds the COBOL package: copybooks, the program `RMBDISP` that calls each function and form of the C library, the settings reader `RMBENV`, and tests for GnuCOBOL. It uses the same function names, settings and errors as the Python, R and JavaScript packages. See `cobol/README.md` and `docs/cobol.md`.

## Excel (Office.js) package

`excel/` holds custom functions for Excel in the namespace `RICEMATH.BLACKHOLE`: one function for each function of the library, the `_U` form with standard deviations, and the settings functions. See `excel/README.md`.

## C# assembly

`csharp/` holds `Ricemath.Blackhole`: one static method for each function of the library, with plain, uncertain and propagate forms, `Settings` and `BlackholeException`. See `csharp/README.md`.

## Ada library

`ada/` holds the Alire crate `ricemath_blackhole` (Ada 2022, no dependency): one function for each function of the library, in the plain form and the form `_With`, the settings and the result record `Real_Result`. See `ada/README.md`.

## Fortran package

`fortran/` holds the module `ricemath_blackhole`: one Fortran function for each function of the library, with real arguments, `measured` arguments and optional `settings`, `stat` and `errmsg`. It reads `RICEMATH_CONFIG` and the variables `RICEMATH_BLACKHOLE_*` at the first call. See `fortran/README.md` and `docs/fortran.md`.

## Perl package

`perl/` holds `Math::RiceMath::Blackhole`: one Perl function for each function of the library, with `std_dev`, `correlation` and `settings` options. It calls the C library with FFI::Platypus and reads `RICEMATH_CONFIG` and the variables `RICEMATH_BLACKHOLE_*` when it is loaded. See `perl/README.md` and `docs/perl.md`.

## Excel add-in

`excel-xll/` holds a native Excel add-in (`.xll`, Windows): one worksheet function for each function of the library, with `_U` and `_PROPAGATE` forms and an optional `settings` text. See `excel-xll/README.md`.

## Go package

`go/` holds the Go package `blackhole`: pure Go, standard library only, no cgo. Each function gives a value and an error, with the forms `Name`, `NameU` and `NamePropagate` and an optional settings argument. See `go/README.md`.

## Release notes

The notes come from [CHANGELOG.md](CHANGELOG.md). There is no release yet. The first release will have:

- the Rust library with the modules for Kerr black holes, accretion, winds, tidal disruption, binaries, gravitational waves, remnants and orbits;
- the shared types for a number with an uncertainty, the same as in the other ricemath libraries;
- the batch calls, with optional SIMD kernels;
- packages for C, Python, JavaScript, R, Java, Go, Ada, Fortran, COBOL, Perl, MATLAB, C# and Excel.

The [bibliography](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/pages/bibliography.md) names the source of each function.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
