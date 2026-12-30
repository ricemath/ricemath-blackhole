# Excel (Office.js) package

The package is in `excel/`. It is TypeScript over the JavaScript package of `wasm/js/`, so a result has the same bits as the Rust result.
The user page is `excel/README.md`.

- `tools/gen_excel.py` reads `capi/include/ricemath_blackhole.h` and writes `excel/generated/table.ts`, `functions.json`, `manifest.xml` and the function list of the README. The gate runs it with `--check`.
- Settings are YAML text; the parser is the one of the C library.
- Tests: `node excel/test/run.ts <wasm file> .` replays `tests/data/*.tsv` and `spec/config_cases.tsv`, tries one invalid input for each function, and reads the C header for the coverage test. The gate runs them after `tsc -p excel/tsconfig.json`.
- Open: no eslint run (the tool is not installed in the gate environment).
