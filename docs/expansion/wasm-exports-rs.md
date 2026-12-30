# WebAssembly exports (wasm/)

New signatures: see `docs/wasm.md`. The exports are written from `capi/` by `tools/gen_wasm.py` into
`wasm/src/generated.rs` (macros in `wasm/src/lib.rs`).

Measured accuracy: each result has the bits of the Rust call. `tools/wasm_replay.mjs` compares the plain,
`_with` and `_u` calls for each row of `tests/data/*.tsv` and each case of `spec/config_cases.tsv`
(result, fingerprint and the settings that the case checks).

Left out: the `_u` and `_propagate` forms of the quasinormal modes, `rmw_settings_info`, `_budget` calls
(none in the crate). The `_u` replay uses a standard deviation of 1 % of each input and has no
correlation; `_propagate` is tested on the host (`wasm/tests/host.rs`).
