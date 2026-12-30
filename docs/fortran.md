# Fortran package

`fortran/` holds the module `ricemath_blackhole` (Fortran 2018, built with `fpm`). It calls the C library
(see `docs/c-api.md`) through `iso_c_binding`. The user page is `fortran/README.md`.

- Functions: `module_function` as in R, written by `tools/gen_fortran.py` into `fortran/src/generated/` from
  `capi/include/ricemath_blackhole.h`. One generic name has a real form (`_r`) and a `measured` form (`_m`);
  `_propagate` gives the gradient.
- Errors: optional `stat` (the status of the C library) and `errmsg` (kind, argument, reason). Without `stat` an error stops the program.
- Settings: `settings_t` holds the settings block of the C library. The C library parses all text; Fortran opens
  the file of `RICEMATH_CONFIG` and reads the variables `RICEMATH_BLACKHOLE_*` by the keys of the settings.
- Build: `fpm.toml` links the static file `libricemath_blackhole_capi.a`; give its folder with `--link-flag "-L<folder>"`.
- Tests: `fpm test` replays `tests/data/*.tsv` and `spec/config_cases.tsv`, calls each function with an invalid
  input, and reads the C header to check that each function has a Fortran form. The gate runs them with
  `-std=f2018 -Wall -Wextra -Werror`. A missing `gfortran` or `fpm` stops the gate.
