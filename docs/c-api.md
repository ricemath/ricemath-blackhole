# The C library

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

`capi/` is the crate `ricemath-blackhole-capi` (not published). It gives a static library, a shared library and the
header `capi/include/ricemath_blackhole.h`. The header is written from the exports by `tools/gen_capi.py`; it holds
the comment of each function. The Rust functions are the reference: each C call gives the same bits.

## Build and link

```sh
cargo build --release -p ricemath-blackhole-capi
cc -std=c99 -Icapi/include my_program.c target/release/libricemath_blackhole_capi.a -lpthread -ldl -lm -o my_program
```

The shared library is `target/release/libricemath_blackhole_capi.so`. A program finds it by the short name the file carries (`libricemath_blackhole_capi.so` on Linux, `@rpath/libricemath_blackhole_capi.dylib` on macOS). Set an rpath to its folder when you link, or install it in a standard library folder. The feature `simd` can be switched on
(`cargo build --release -p ricemath-blackhole-capi --features simd`); the batch calls then use AVX2 or NEON where
the processor has it, and give the same bits.

## Rules of each call

- Each export is `rm_blackhole_<name>` and returns an `int32_t` status. 0 is success.
- A call allocates no memory, keeps no thread-local state and lets no panic through (a panic gives `RM_BLACKHOLE_INTERNAL`).
- After an error the outputs are unchanged. The one exception is a batch call with an invalid element (see below).
- The last argument `detail` is a pointer to `rm_blackhole_detail`, or `NULL`. After an error it names the argument
  (`argument`, `argument_len`) and the reason (`reason`, `reason_len`); the texts are static, UTF-8 and have no end byte.
- A text argument is a pointer and a byte length.
- Units are in the argument names (`mass_msun`, `radius_rg`, `distance_mpc`, `orbital_period_yr`, `gw_frequency_hz`).
  An argument with no unit in its name is SI or has no dimension.

## The settings block

Settings live in a block that the caller owns. Ask for its size and alignment, give memory, then fill it:

```c
size_t size, align;
rm_blackhole_settings_size(&size);
rm_blackhole_settings_align(&align);
/* memory of `size` bytes at a multiple of `align` (malloc gives 16 on common systems) */
rm_blackhole_settings_default(block, NULL);
```

Change values with `rm_blackhole_settings_set`, `rm_blackhole_settings_set_fraction` or `rm_blackhole_settings_set_named`,
or with the text of a `.yml` file:

```yaml
blackhole:
  constants.julian_year: 3.15576e7
```

`rm_blackhole_settings_apply_yaml(block, text, text_len, &applied, &detail)` reads this text (also
`_apply_env_text` for a `.env` file and `_apply_env_var`). `rm_blackhole_settings_yaml` writes the full settings
as text, `rm_blackhole_settings_fingerprint` gives the short fingerprint, and `rm_blackhole_settings_get`,
`_info_count` and `_info` read a value with its citation. A block belongs to one thread at a time: use one block for
each thread. Calls that only read a block can share it.

## How to read a status

| Status | Constant | Meaning |
| --- | --- | --- |
| 0 | `RM_BLACKHOLE_OK` | success |
| 1 | `RM_BLACKHOLE_NULL_POINTER` | a required pointer is null; `detail->argument` names it |
| 2 | `RM_BLACKHOLE_INTERNAL` | a panic was caught or an unknown kind |
| 3 | `RM_BLACKHOLE_BAD_ARGUMENT` | text that is not UTF-8, wrong alignment, a length that does not match |
| 4 | `RM_BLACKHOLE_BUFFER_TOO_SMALL` | a caller buffer is too small |
| 10, 11 | `RM_BLACKHOLE_ERROR_OUT_OF_RANGE`, `_NOT_FINITE` | the Rust `Error`; `detail->argument` names the input |
| 20 to 22 | `RM_BLACKHOLE_UNCERTAIN_*` | bad standard deviation, bad correlation, output not available |
| 30 to 39 | `RM_BLACKHOLE_CONFIG_*` | config text errors; `detail->line`, `start` and `end` locate the text |

`detail->kind` repeats the status. The `detail` struct is the only output that an error changes.

## Functions

Each function name is `rm_blackhole_<module>_<function>`; the modules are `kerr`, `accretion`, `winds`, `subgrid`,
`tde`, `binary`, `gw`, `remnant` and `orbit`. The inputs are `double`, in the order of the Rust function, and the
result goes to `double* out`. For one Rust function `f` the header can hold these forms:

| Form | Call | Result |
| --- | --- | --- |
| `<f>` | `(inputs..., double* out, detail)` | the plain call, default settings |
| `<f>_with` | `(settings, inputs..., double* out, detail)` | the call with the settings block of the caller |
| `<f>_u` | `([settings,] rm_blackhole_measured inputs..., rm_blackhole_uncertain* out, detail)` | value, standard deviation and warning |
| `<f>_propagate` | `([settings,] values, std_devs, correlation, gradient, rm_blackhole_uncertain* out, detail)` | the propagation form with the gradient and an optional correlation matrix (`NULL` for none) |

`rm_blackhole_uncertain` has `value`, `std_dev`, `warning_kind` (`RM_BLACKHOLE_WARNING_*`) and the name of the input of
the warning. `rm_blackhole_budget` has the parts `from_inputs`, `from_settings`, `scatter` and `total`. The list of
functions, their arguments and their units is in `docs/pages/functions.md`; the exact C signatures are in the header.

## Batch calls

A batch call does one function for each element of arrays. The form is
`rm_blackhole_batch_<name>([settings,] inputs..., size_t len, double* out, size_t out_len, detail)`. Each input is a
pointer to `len` doubles; `out` has `out_len` doubles and `out_len` must equal `len`. Element `i` of `out` has the
bits of the plain (or `_with`) call for element `i`; this is true with and without the feature `simd`. A `len` of 0
needs no valid pointers.

| Export | Inputs (units) | Result |
| --- | --- | --- |
| `rm_blackhole_batch_horizon_radius_rg` | `spin` | horizon radius, in `r_g` |
| `rm_blackhole_batch_isco_radius_rg` | `spin` | ISCO radius, in `r_g` |
| `rm_blackhole_batch_photon_orbit_radius_rg` | `spin` | photon orbit radius, in `r_g` |
| `rm_blackhole_batch_isco_efficiency` | `spin` | radiative efficiency at the ISCO |
| `rm_blackhole_batch_orbital_frequency_hz_with` | `settings`, `mass_msun`, `spin`, `radius_rg` | orbital frequency, Hz |
| `rm_blackhole_batch_gw_frequency_hz_with` | `settings`, `orbital_period_yr`, `redshift` | observed GW frequency, Hz |
| `rm_blackhole_batch_strain_amplitude_face_on_with` | `settings`, `chirp_mass_msun`, `gw_frequency_hz`, `distance_mpc` | face-on strain, no dimension |

Errors:

- A buffer that is shorter than `len` gives `RM_BLACKHOLE_BUFFER_TOO_SMALL`; a longer one gives
  `RM_BLACKHOLE_BAD_ARGUMENT`; a null pointer with `len` above 0 gives `RM_BLACKHOLE_NULL_POINTER`. In each case
  nothing is written.
- An element with an invalid input gets NaN in `out`; the call goes on and gives the status of the first such element,
  with its index in `detail->start`. The other elements are valid.

## Example

`capi/examples/batch.c` builds a small catalogue, applies a `.yml` text, calls two batch functions and shows both errors:

```c
/* Example of the C library: a small catalogue, the batch calls and the status of an error.
   Build: see docs/c-api.md. The gate compares the output with docs/c-api.md. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ricemath_blackhole.h"

int main(void) {
    enum { N = 4 };
    const double mass_msun[N] = {10.0, 1.0e6, 4.0e6, 6.5e9};
    const double spin[N] = {0.0, 0.5, 0.9, 2.0}; /* the last spin is not valid */
    const double radius_rg[N] = {6.0, 10.0, 8.0, 20.0};
    const char *yaml = "blackhole:\n  constants.julian_year: 3.15576e7\n";
    double isco[N], freq[N];
    size_t size = 0, align = 0, applied = 0, i;
    rm_blackhole_detail d;
    rm_blackhole_settings *s;
    void *block;
    int32_t st;

    if (rm_blackhole_settings_size(&size) || rm_blackhole_settings_align(&align)) return 1;
    block = malloc(size + align);
    if (!block) return 1;
    s = (rm_blackhole_settings *)(((size_t)block + align - 1) / align * align);
    if (rm_blackhole_settings_default(s, NULL)) return 1;
    if (rm_blackhole_settings_apply_yaml(s, (const uint8_t *)yaml, strlen(yaml), &applied, &d)) return 1;
    printf("applied %lu line(s)\n", (unsigned long)applied);

    st = rm_blackhole_batch_isco_radius_rg(spin, 3, isco, 3, &d);
    printf("isco status %d\n", (int)st);
    for (i = 0; i < 3; i++) printf("isco_radius_rg(%.1f) = %.6f\n", spin[i], isco[i]);

    st = rm_blackhole_batch_orbital_frequency_hz_with(s, mass_msun, spin, radius_rg, 3, freq, 3, &d);
    printf("frequency status %d\n", (int)st);
    for (i = 0; i < 3; i++) printf("orbital_frequency_hz(%g) = %.6e\n", mass_msun[i], freq[i]);

    st = rm_blackhole_batch_isco_radius_rg(spin, N, isco, N, &d);
    printf("bad element: status %d, index %lu, isco[3] is %s\n", (int)st, (unsigned long)d.start,
           isco[3] != isco[3] ? "NaN" : "a number");

    st = rm_blackhole_batch_isco_radius_rg(spin, N, isco, 2, &d);
    printf("short buffer: status %d\n", (int)st);

    free(block);
    return 0;
}
```

Output of the example:

```text
applied 1 line(s)
isco status 0
isco_radius_rg(0.0) = 6.000000
isco_radius_rg(0.5) = 4.233003
isco_radius_rg(0.9) = 2.320883
frequency status 0
orbital_frequency_hz(10) = 2.198587e+02
orbital_frequency_hz(1e+06) = 1.005906e-03
orbital_frequency_hz(4e+06) = 3.433495e-04
bad element: status 10, index 3, isco[3] is NaN
short buffer: status 4
```

## Threads

An export keeps no state. Give each thread its own settings block; the result of a thread is then the result of the
single thread (`capi/tests/batch_calls.rs`, four threads).

## Use a release archive

A version tag (`v*` or `c-v*`) starts `.github/workflows/c-release.yml`. It builds one archive for
each of six targets, and two more levels for Linux and Windows on x86-64 (ten archives), and attaches them to the tag release with `SHA256SUMS.txt`. A start by hand
builds the archives and attaches nothing.

Archive names start with `ricemath-blackhole-capi-<version>-`. Choose a baseline archive first;
these are the normal, recommended downloads.

| Archive suffix | Processor requirement |
|---|---|
| `x86_64-unknown-linux-gnu.tar.gz` | Baseline Linux x86-64 (recommended). |
| `aarch64-unknown-linux-gnu.tar.gz` | Baseline Linux ARM64 (recommended). |
| `x86_64-apple-darwin.tar.gz` | Baseline macOS x86-64 (recommended). |
| `aarch64-apple-darwin.tar.gz` | Baseline macOS ARM64 (recommended). |
| `x86_64-pc-windows-msvc.zip` | Baseline Windows x86-64 (recommended). |
| `aarch64-pc-windows-msvc.zip` | Baseline Windows ARM64 (recommended). |
| `x86_64-unknown-linux-gnu-x86-64-v3.tar.gz` | Linux x86-64-v3. |
| `x86_64-unknown-linux-gnu-x86-64-v4.tar.gz` | Linux x86-64-v4. |
| `x86_64-pc-windows-msvc-x86-64-v3.zip` | Windows x86-64-v3. |
| `x86_64-pc-windows-msvc-x86-64-v4.zip` | Windows x86-64-v4. |

The optional level archives use `-C target-cpu=<level> -C target-feature=-fma`.
Before packing, CI replays fixture inputs through the staged shared library and an independent
baseline build; status codes and result bits must match. If the processor cannot run a level,
CI builds and packs it without executing it and names that archive in the release text.

To check processor support on Linux or Windows from a source checkout with Rust installed, run:

```sh
cargo run --release -p ricemath-blackhole-capi --example cpu_level -- x86-64-v3
cargo run --release -p ricemath-blackhole-capi --example cpu_level -- x86-64-v4
```

Use baseline compiler flags for these commands (clear any custom `RUSTFLAGS`). Exit status 0 means
the level is supported; exit status 1 means it is not. The probe checks instruction support and
operating-system support for vector registers. AVX2 or AVX-512F alone does not prove a complete level.
When unsure, use the normal archive.

1. Download the archive of your target, for example `ricemath-blackhole-capi-<version>-x86_64-unknown-linux-gnu.tar.gz`
   (`.zip` on Windows), and `SHA256SUMS.txt`.
2. Check it: `sha256sum -c SHA256SUMS.txt --ignore-missing`.
3. Unpack it. It holds `include/ricemath_blackhole.h`, `lib/` (shared and static library; on Windows
   also the import library `ricemath_blackhole_capi.dll.lib`) and the licence files.
4. Compile: `cc -std=c99 -I <dir>/include prog.c -L <dir>/lib -lricemath_blackhole_capi -lm -o prog`.
   For the static library, name `<dir>/lib/libricemath_blackhole_capi.a` and add `-ldl -lpthread` on Linux.
5. Run: link with an rpath (`-Wl,-rpath,<dir>/lib`) or put the library in a standard folder. You can also put `<dir>/lib` in `LD_LIBRARY_PATH` (Linux), `DYLD_LIBRARY_PATH` (macOS) or `PATH` (Windows).

## COBOL

COBOL calls the functions above directly with `CALL "rm_blackhole_..."` (GnuCOBOL, `cobc -x -fstatic-call`), with `COMP-2` items by value for `double`. Only the `_u` forms need a C shim, because they take a struct by value; `tools/gen_cobol.py` writes `cobol/generated/rmbshim.c` from this header. A small C function, `rmcb_env_entry` in `cobol/src/rmbenv.c`, gives the environment variables, which COBOL cannot list. See `docs/cobol.md`.

The Excel (Office.js) package `excel/` has an Excel function for each function of this header; `tools/gen_excel.py` reads the header, and a test fails when a function has none (`excel/test/coverage.ts`).

## C# assembly

`csharp/` holds the assembly `Ricemath.Blackhole`. It calls the exports `rm_blackhole_*` with `LibraryImport`.
`tools/gen_csharp.py` writes `csharp/generated/` from this header. A C# method has the name of the C function in Pascal case (`kerr_isco_radius_rg` is `KerrIscoRadiusRg`).
See `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## Perl

`perl/` holds the Perl package `Math::RiceMath::Blackhole`. It calls these exports with FFI::Platypus: the plain
form, the `_with` form, the `_u` form and the `_propagate` form of each function, and the settings functions.
See `perl/README.md` and `docs/perl.md`.

## MATLAB and GNU Octave

The MATLAB and GNU Octave package in `matlab/` calls this C interface through one MEX gateway (`matlab/src/rmb_mex.c`); see `matlab/README.md`.

## Excel add-in

`excel-xll/` is a native Excel add-in over this C library. It uses the C parser for the settings text and the forms `_u` and `_propagate` of each function. See `excel-xll/README.md`.

The Java package in `java/` calls this library with the Foreign Function and Memory API (see `docs/java.md`).

## Ada

The Ada library in `ada/` is written in Ada and does not call these exports. It has the same function names, settings and errors for the plain and `_With` forms. See `ada/README.md`.

## Go

The Go package in `go/` is pure Go and does not call these exports. It has the functions of this header in PascalCase; `go/README.md` names each function that has another name or no Go form, with the reason.

## Release notes

- 0.1.0 (not released): first version. One `rm_blackhole_<name>` export for each function, the batch calls, the settings block and the header `ricemath_blackhole.h`.

## Technical notes

- The gate builds the example, runs it and compares the output with the output block in the section Example.
- `tools/gen_csharp.py` writes `csharp/generated/` from this header, and the gate fails when a committed file differs.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## Number types

The plain calls take and return `double`. The suffix `_f32` takes and returns `float`;
calculation uses `double` and the result rounds once. A result outside the finite range
of `float` gives an error and leaves the output unchanged.

The suffix `_ratio` takes `rm_ratio { int64_t num; int64_t den; }` for each real input.
A zero denominator gives an error. Negative denominators are normalized. The shared
[number-form list](number-forms.tsv) marks every current scalar ratio result as rounded,
so these calls return `double`. An exact result, when a row specifies one, returns
`rm_ratio`; a reduced numerator or denominator outside `int64_t` gives an error.

The suffix `_i64` takes `int64_t` for each real input and has the same result type as
`_ratio`. It is necessary because C changes an `int64_t` to `double` with no message,
even above 2^53. An `int32_t` goes into `_i64` with no loss. Rounded forms refuse an
integer that `double` cannot represent, including 2^53 + 1. This also applies to a ratio
whose reduced denominator is one. Other ratios round once to `double`.

```c
float single;
double ratio, integer;
rm_ratio spin = {0, 1};
rm_blackhole_kerr_horizon_radius_rg_f32(0.0f, &single, NULL);
rm_blackhole_kerr_horizon_radius_rg_ratio(spin, &ratio, NULL);
rm_blackhole_kerr_horizon_radius_rg_i64(0, &integer, NULL);
/* Each call returns status 0. Each output is 2.0. */
```

Settings and mode keys keep their existing types. Add the suffix after `_with` for a
call with settings, for example `rm_blackhole_kerr_gravitational_radius_with_f32`.
These calls allocate no memory; their output and error-pointer rules are those of the
plain calls.

The list marks batch calls with `-`: their present C binding carries arrays of
`double`, with no caller work memory for conversions, so no additional number forms
are exported. `exact::fraction` has no C form: the C binding accepts fractions through
`rm_ratio` instead. `settings::named_set_value` returns a measured structure;
`uncertain::linear_from_log10` and `uncertain::log10_from_linear` operate on measured
structures. Their additional forms are absent in the list and in C.
