# COBOL package

The package is in `cobol/`. It is a thin layer over the C library (`capi/`): COBOL calls the `rm_blackhole_*`
exports, so a COBOL result has the same bits as the Rust result. The user page is `cobol/README.md`.

- Copybooks: `cobol/copy/RMBCONST.cpy` (status codes and warning kinds, generated), `RMBLIST.cpy` (the table of the
  functions, generated), `RMBSTRUCT.cpy` (one group for each C struct) and `RMBCALL.cpy` (the arguments of `RMBDISP`).
- Dispatcher: `cobol/generated/RMBDISP.cob` has one `CALL` for each function and form. `tools/gen_cobol.py` writes it, the
  copybooks `RMBCONST` and `RMBLIST`, the C shims `cobol/generated/rmbshim.c` for the `_u` forms (COBOL cannot pass a
  struct by value) and the function list of `cobol/README.md`. The gate runs it with `--check`.
- Settings: the C library parses all text. `cobol/src/RMBENV.cob` reads the variables `RICEMATH_BLACKHOLE_*` with the
  C function `rmcb_env_entry` (`cobol/src/rmbenv.c`). `RMBNUM` reads a number from text.
- Tests (`cobol/tests/`): `RMBREPLAY` (the files of `tests/data/`), `RMBINVAL` (one invalid input for each
  function, the uncertainty rules), `RMBSETT` (`spec/config_cases.tsv` and each settings call).
  `tests/cobol_coverage.rs` reads the C header and fails when `cobol/` lacks a function.
- Build: `tools/cobol_test.sh` compiles each program with `cobc -x -free -fstatic-call -Wall` and runs it, then runs
  `cobol/examples/EXAMPLE.cob` and compares its output with `cobol/README.md` (`tools/check_cobol_readme.py`). A missing
  `cobc` stops the gate.
