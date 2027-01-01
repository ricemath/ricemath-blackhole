# Review gate scope

No library signatures or numerical formulas changed. The review selector now recognizes language tools, gate parts, language gap files and lint files. Rust-only tests retain the Rust steps; general documentation retains repository checks. Unknown files and core changes still request the whole gate.

Gate parts are filtered in their own subshells. Language lint runs only for selected supported languages. Setup detection keeps environment-prefixed commands with their steps and ignores assignments inside embedded source text.

Validation: six Rust integration tests in `tests/gate_scope.rs` pass, including the selector self-test. The self-test checks every language against the current gate, validates generated shell syntax, and covers documentation, support files, Rust tests, dependencies and unknown files. Numerical accuracy is not applicable. A PHP-only review omits 46 named steps in this checkout.

The full merge gate was left unchanged and was not run in this worker. No external reference implementation was read; the selection rules follow the supplied task criteria.
