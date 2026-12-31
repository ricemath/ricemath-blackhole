# Remaining lint cleanup: C batch and settings tests

The completed files are `capi/tests/batch_calls.rs` and `capi/tests/c_calls.rs`.
Their exception counts each fall from seven to one. The retained exception is
`unsafe_code`: the tests must invoke unsafe C exports to verify the pointer boundary.
The shared macro in `capi/tests/support/mod.rs` documents each invocation and keeps
one unsafe operation in each block. Pointer arguments use explicit raw borrows.
Test groups are split by operation; null-pointer cases still check unchanged outputs.
Bounded input enumeration converts `u32` values exactly to `f64`.

No library signature, formula or numeric result changes. No reference data changes.
The measured checks are exact bit comparisons against the same Rust calls, the
configuration reference replay, and unchanged sentinel outputs after errors.
The C tests pass: seven batch tests and twenty-five settings tests.
The new Rust regression fails on the base and passes after the change.
The existing lint-standard tests and the baseline checker pass. Focused Clippy
passes with warnings denied. The full gate is reserved for merge tests.

## Files left for subsequent whole-file cleanup

The following files retain baseline exceptions outside the two completed files.
Each needs a separate decision to remove the exception or retain a necessary one
with a specific reason. This task does not claim that these reasons were resolved.

- `capi/src/batch.rs`: 1
- `capi/src/lib.rs`: 2
- `capi/tests/module_calls.rs`: 9
- `capi/tests/uncertain_calls.rs`: 9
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
