# Remaining lint cleanup: C replay tests

Completed whole files: `capi/tests/batch_calls.rs`, `capi/tests/c_calls.rs`,
`capi/tests/module_calls.rs` and `capi/tests/uncertain_calls.rs`.
Each retains only `unsafe_code`: the tests must invoke unsafe C exports to
verify the pointer boundary with caller-owned buffers. No public signatures
were added or changed, and no library formulas or reference data changed.

The shared macro in `capi/tests/support/mod.rs` gives each export call its own
unsafe block. Explicit raw borrows replace implicit pointer conversions.
Fixture parsers return errors for empty data, short rows or invalid numbers.
Array copies enforce propagation dimensions. Tests are split by operation,
including null pointers, invalid numeric inputs, wrong mode keys and calibration
warnings. The module export table is immutable data rather than a long function.

Accuracy checks compare exact result bits with the same Rust calls and assert
that errors leave sentinel outputs unchanged. Focused replay results:
seven batch tests, twenty-five settings tests, nine module tests and nine
uncertainty tests passed. The three lint-standard tests passed. Each test binary
finished in less than one second after compilation. Focused Clippy passes with
warnings denied. The baseline checker passes with 80 exceptions across the
repository. The full gate is reserved for merge tests and was not run here.

## Files left for subsequent whole-file cleanup

The four completed files retain only the necessary unsafe-boundary exception.
The following other files still require a decision to remove their exceptions
or explain why the lint cannot be satisfied under the API and bit-preservation
constraints. Their current reasons have not all been resolved by this task.

- `capi/src/batch.rs`: 1
- `capi/src/lib.rs`: 2
- `examples/guide_numbers.rs`: 3
- `examples/guide_ratio.rs`: 3
- `examples/quick_start.rs`: 2
- `src/accretion.rs`: 5
- `src/binary.rs`: 3
- `src/config.rs`: 5
- `src/exact.rs`: 2
- `src/gw.rs`: 4
- `src/kerr.rs`: 6
- `src/lib.rs`: 1
- `src/orbit.rs`: 3
- `src/remnant.rs`: 4
- `src/settings.rs`: 2
- `src/simd/aarch64.rs`: 2
- `src/simd/x86_64.rs`: 2
- `src/subgrid.rs`: 4
- `src/tde.rs`: 4
- `src/uncertain.rs`: 3
- `src/winds.rs`: 1
- `tests/accretion.rs`: 1
- `tests/binary.rs`: 1
- `tests/kerr.rs`: 1
- `tests/orbit.rs`: 1
- `tests/remnant.rs`: 1
- `tests/tde.rs`: 1
- `tests/tool_present/mod.rs`: 1
- `tests/winds.rs`: 1
- `wasm/examples/dump_bits.rs`: 2
- `wasm/src/generated.rs`: 2
- `wasm/src/lib.rs`: 1
- `src/number.rs`: 1
