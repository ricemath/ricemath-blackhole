# WebAssembly build

The workspace member `wasm/` (crate `ricemath-blackhole-wasm`, not published) builds a `.wasm` file for
`wasm32-unknown-unknown`. It has named exports and needs no wasm-bindgen. The functions are the functions of
the Rust crate; the exports have the same names as the C library, with the prefix `rmw_` in place of
`rm_blackhole_`.

## Build

```sh
wasm/build.sh
```

The script needs the Rust target `wasm32-unknown-unknown` and prints the path of the file. A missing target
is an error. The file is not in git; `tools/gate.sh` builds it and replays the reference data with Node:

```sh
node tools/wasm_replay.mjs <file.wasm> <bits file> .
```

The bits file is made by `cargo run -p ricemath-blackhole-wasm --example dump_bits -- .`. It holds the bits
of the Rust calls for each row of `tests/data/*.tsv` and each case of `spec/config_cases.tsv`.

## Memory of the caller

All pointers are numbers (`i32` in wasm) into the memory of the module.

| Export | Use |
| --- | --- |
| `rmw_alloc(len) -> ptr` | gives a zeroed block of `len` bytes (16-byte aligned); 0 when it cannot |
| `rmw_free(ptr, len) -> status` | takes the block back; `ptr` and `len` must be those of `rmw_alloc` |

Each other export checks that its pointers and lengths lie inside one live block. A wrong pointer or length
gives `3` (bad argument) or `1` (pointer 0), never a trap. After an error the output blocks are unchanged.

## Calls

Each call returns a status (`0` is success; the codes are those of the C library, see `RMW_*` in
`wasm/src/lib.rs`).

* `rmw_<module>_<name>(inputs..., out)`: the plain call. `out` has room for one double.
* `rmw_<module>_<name>_with(settings, inputs..., out)`: with a settings handle.
* `rmw_<module>_<name>_u([settings,] values, std_devs, out)`: blocks of `n` doubles in; `out` has 3 doubles:
  value, standard deviation, kind of the warning (0 none, 1 near limit, 2 outside calibration).
* `rmw_<module>_<name>_propagate([settings,] values, std_devs, correlation, gradient, out)`: `correlation`
  is 0 or `n * n` doubles, row by row; `gradient` has `n` doubles.
* `rmw_remnant_qnm_frequency_hz`, `_with` and `rmw_remnant_qnm_quality_factor`: the mode key is a text
  (`mode_key`, `mode_key_len`).
* `rmw_batch_<name>(inputs..., len, out, out_len, detail)`: seven batch calls (the three with settings take
  the handle first). `out_len` must equal `len`; an invalid element gets NaN and `detail[1]` (when `detail`
  is not 0) gets its index.

## Settings and config text

A settings object is a handle (a number, never 0): `rmw_settings_new`, `rmw_settings_free`,
`rmw_settings_reset`. Text goes in as a pointer and a byte length (UTF-8): `rmw_settings_get`,
`_set`, `_set_fraction`, `_set_named`, `_apply_yaml`, `_apply_env_text`, `_apply_env_var`. A config error
writes three `u32` (line, start, end) to the optional `detail` block (12 bytes). `rmw_settings_yaml`
writes the settings as text to a buffer; a buffer that is too small gives status 4 and the needed length
(one `u64`). `rmw_settings_fingerprint` and `rmw_settings_validate` complete the set.

## Not done

* The `_u` and `_propagate` forms of the quasinormal modes (the mode is a calibration set by its key).
* `rmw_settings_info`: the list of the texts of the settings.
* `_budget` calls: the root crate has no `_budget` function yet.

## JavaScript package

`wasm/js/` holds the package `@ricemath/blackhole` (not published): plain JavaScript values, camelCase names,
`Settings`, `BlackholeError`. See `wasm/js/README.md`. The functions that are not in the package yet: the
`_propagate` calls, the batch calls and the module `exact`.

The Excel (Office.js) package `excel/` sits on `wasm/js/`. The call options of `wasm/js/` take `correlation` (an n by n matrix) for the `_propagate` form. See `excel/README.md` and `docs/excel.md`.

The C# assembly in `csharp/` calls the C library and not the wasm file: see `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## COBOL

The COBOL package in `cobol/` uses the same function names, settings and errors as the JavaScript package. See `cobol/README.md` and `docs/cobol.md`.

## Perl

The Perl package has the same function names, settings and errors as the WebAssembly build. See `docs/perl.md`.

## MATLAB and GNU Octave

The MATLAB and GNU Octave package `ricemath.blackhole` in `matlab/` has the same function names, settings and errors (see `matlab/README.md`).

The Excel add-in `excel-xll/` has the same functions, settings and errors as worksheet functions; see `excel-xll/README.md`.

See also `docs/java.md` for the Java package, which calls the C library.

## Ada

The Ada library `ricemath_blackhole` in `ada/` has the same function names, settings and errors, without the forms with an uncertainty. See `ada/README.md`.

## Go

The Go package in `go/` (module `github.com/ricemath/ricemath-blackhole/go`) has the same function names (in PascalCase), settings and errors. See `go/README.md`.
