Implement the fixed Java jar packaging task without changing the plan.
Read repository rules, inspect Java loading and existing replay tests.
Add bundled loading, offline jar gate, Maven metadata and runner workflow.
Run focused Rust and Java tests, formatters and linters; leave the full gate to review.
Repository rules read; CodeGraph reports an empty index, so source inspection uses direct reads. Existing Java replay consumes repository fixtures.
Failing Rust test added first; implementing a package-private resource loader and isolated jar replay. No mathematics or dependencies change.
mw-test cannot collect Rust tests here (injects pytest flags); focused cargo test used instead. Added Maven metadata and offline jar step.
Jar replay passed 789 checks plus error, coverage, settings and thread checks. README example subprocess still forwards a null library property; fixing it before rerun. Version mismatch regression passes; workflow regression fails as expected before implementation.
Workflow now assembles one jar and replays it on five native runners before tag-only publication. Focused Rust tests: 11 passed. Resolving strict Python lint findings without exceptions or dependencies.
Both Java suites pass. Added shutdown cleanup and real property/environment override tests using a jar without native resources. Offline Maven cannot use the protected default cache; retrying with a temporary local repository. Fixing the single Clippy import finding.
Real environment override test found RICEMATH_BLACKHOLE_LIB was treated as a settings key. Fixing the Java settings adapter to reserve this transport variable. Offline Maven packaging needs uncached plugins; jar-tool packaging remains fully offline.
Reserved the library-path variable in the Java settings adapter, with a regression test. Basics now passes after generating the bibliography that the gate normally generates. No unrelated source changes needed.
Final review: all focused suites pass, including actual override precedence and shutdown cleanup. Nested the loader under the existing restricted-API annotation so this task adds no lint suppression. Full gate remains reserved for merge checks.
Loader now uses the existing restricted-API suppression only. Final checks include archive-folder skips, strict Rust/Python/Java lint, jar replay and ordinary Java replay. Maven execution is deferred because the offline cache lacks the model plugins.
Completed: Java jar replay (789 rows), explicit property/environment precedence, unsupported-platform diagnostics and shutdown cleanup pass. Ordinary Java suite, 15 focused Rust checks, archive skip checks, fmt, Clippy, Ruff, Java lint, generated-file checks and basics pass. A transient compile during loader nesting was corrected and the final suites rerun successfully. Full gate and online Maven plugin resolution remain merge/runner checks, as instructed.
