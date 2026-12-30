# R package ricemathblackhole

The package is in `r/`. It is a thin layer over the C library (`capi/`): the registered `.Call` routines in
`r/src/` call the `rm_blackhole_*` exports, so an R result has the same bits as the Rust result. The user page
is `r/README.md`.

- Functions: one R function for each Rust function, named `<module>_<function>`, written by `tools/gen_rwrap.py`
  from `capi/include/ricemath_blackhole.h`. Each takes numeric vectors (recycled), `std_dev` and `settings`.
- Settings: a raw vector that holds the settings block of the C library. The C library parses all text; R only
  opens `RICEMATH_CONFIG` and reads `RICEMATH_BLACKHOLE_*` when the package is loaded.
- Errors: a condition of class `ricemath_blackhole_error` with `kind`, `argument`, `reason` and `index`.
- Build: `RMB_CAPI_INCLUDE` and `RMB_CAPI_LIB` name the include folder and the static library of `capi/`.
  They do not start with `RICEMATH_BLACKHOLE_`, which is the prefix of the settings variables.
- Tests: `tools/r_test.sh <bits file>` installs the package into a temporary library and runs testthat. The gate
  gives it the bits of the Rust calls (`wasm/examples/dump_bits.rs`). A missing `Rscript` stops the gate.

The same functions are in the Excel (Office.js) package `excel/`, with the same settings and errors (`excel/README.md`).

The C# assembly in `csharp/` has the same functions and settings as this package: see `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## COBOL

The COBOL package in `cobol/` uses the same function names, settings and errors as the R package. See `cobol/README.md` and `docs/cobol.md`.

## Perl

The Perl package has the same function names, settings and errors as this package. See `docs/perl.md`.

## MATLAB and GNU Octave

The MATLAB and GNU Octave package `ricemath.blackhole` in `matlab/` has the same function names, settings and errors (see `matlab/README.md`).

The Excel add-in `excel-xll/` has the same functions, settings and errors as worksheet functions; see `excel-xll/README.md`.

See also `docs/java.md` for the Java package with the same function names, settings and errors.

## Ada

The Ada library `ricemath_blackhole` in `ada/` has the same function names, settings and errors, without the forms with an uncertainty. See `ada/README.md`.

## Go

The Go package in `go/` (module `github.com/ricemath/ricemath-blackhole/go`) has the same function names (in PascalCase), settings and errors. See `go/README.md`.
