# Lint exception cleanup

Complete for this bounded cleanup: 58 exceptions removed, from 166 to 108.
No public function name or signature changed. No path count increased.
README.md and the matching quick-start example retain their base text.
The baseline changes live in tools/lint/baseline.d/lint-exceptions.txt.

The library changes use equivalent range predicates and underscore grouping in literals.
The benchmark uses private helpers, fallible calls and zipped slices.
The WebAssembly host tests use one unsafe pointer operation per block.
Fixture values were not changed. No numerical accuracy change is intended.

Remaining exceptions (deferred to the continuation task):

- `capi/src/batch.rs`: 1
- `capi/src/lib.rs`: 2
- `capi/tests/batch_calls.rs`: 7
- `capi/tests/c_calls.rs`: 7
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
- `src/number.rs`: 1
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

Validation: the focused Rust oracle suites, C fixture replay and WebAssembly host
replay passed. `tests/plain_api.rs::the_plain_calls_and_their_bits_are_unchanged`
and the SIMD scalar comparison passed, as did the exact-constant bit checks.
These checks found no changed result bits. The benchmark completed all 21 rows.
Formatting, workspace Clippy, SIMD Clippy, the baseline checker and the no_std
build passed. The whole project gate is reserved for merge tests by the session
rules and was not run here.
