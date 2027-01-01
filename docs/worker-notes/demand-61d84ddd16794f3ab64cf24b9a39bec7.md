This attempt addresses the two reported Python number-form test bloat findings.
Read the repository rules and number-form test before making a scoped refactor.
Keep existing coverage and dispatch assertions while reducing test complexity.
Run focused Python tests and relevant lint checks; the session prohibits the whole gate.
Split indexed-example dispatch, result assertions and C-export assertions into small helpers; added a direct unittest runner referencing NumberForms. mw-test routed the Python file to Cargo and collected zero tests, so the actual Python test is now running directly. Fixed the one new Ruff annotation finding.
All seven number-form tests passed (19.049 s), including indexed examples, coverage and precision edges. Vulture reports no unused symbols. The new type annotation needed wrapping for Ruff; fixed it. Cargo fmt and workspace Clippy passed; SIMD Clippy and the remaining lint checks are running. complexipy is not installed in the default Python environment.
