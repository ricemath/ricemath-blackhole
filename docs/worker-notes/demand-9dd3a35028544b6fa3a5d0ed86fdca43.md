Fix the reported POM checker type errors without changing the task scope.
Inspect repository rules and the checker, then make the smallest typed fix.
Run focused Java packaging tests and relevant Python linters; leave the full gate to merge tests.
Reproduced all eight Pyright errors. Replaced pull-event unpacking with XMLParser.close() to obtain the typed root directly; validation rules stay unchanged.
XMLParser triggered Ruff S314, so retained XMLPullParser and added an Element type guard instead. Pyright and Ruff now pass. mw-test cannot collect Rust tests; direct offline Cargo run passed all three java_jar tests. Bundled Java replay and loader checks passed.
Final: Element guard fixes all eight reported type errors without lint exceptions. Focused Rust tests, final bundled Java replay, Pyright, Ruff, fmt and lint standard pass. Full gate was not run, as instructed; merge tests must verify criterion 3.
