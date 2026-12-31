# Lint exceptions cleanup 3

Removed 54 exceptions from the base total of 80; 26 remain.
No public library signature was added or changed. No fixture was changed.
Gradient accumulation and SIMD arithmetic retain the original operation order;
exact comparisons use partial ordering or bit comparisons where signed zero cannot occur.
The singleton internal evaluators accept borrowed arrays through Borrow.
Unused private budget helpers were removed; the public Budget type is unchanged.

Validation uses the existing Rust fixture, uncertainty, configuration and guide tests,
plus lint regression tests for cleared files and retained separate-rounding exemptions.
No numerical algorithm or accuracy claim changed. Full gate execution belongs to merge tests.
ARM64 SIMD changes require the ARM64 merge check; local SIMD checks cover AVX2.

The remaining exemptions are outside the completed whole-file groups or preserve
required numerical rounding, constant evaluation and C/wasm boundary behavior.
Remaining files and counts:

- `capi/src/batch.rs`: 1
- `capi/src/lib.rs`: 2
- `capi/tests/batch_calls.rs`: 1
- `capi/tests/c_calls.rs`: 1
- `capi/tests/module_calls.rs`: 1
- `capi/tests/uncertain_calls.rs`: 1
- `examples/quick_start.rs`: 2
- `src/accretion.rs`: 1
- `src/binary.rs`: 1
- `src/config.rs`: 1
- `src/exact.rs`: 2
- `src/gw.rs`: 1
- `src/lib.rs`: 1
- `src/number.rs`: 1
- `src/orbit.rs`: 1
- `src/remnant.rs`: 1
- `src/subgrid.rs`: 1
- `src/tde.rs`: 1
- `wasm/examples/dump_bits.rs`: 2
- `wasm/src/generated.rs`: 2
- `wasm/src/lib.rs`: 1
