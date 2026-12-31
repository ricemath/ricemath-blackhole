Implement the fixed Java jar packaging task without changing the plan.
Read repository rules, inspect Java loading and existing replay tests.
Add bundled loading, offline jar gate, Maven metadata and runner workflow.
Run focused Rust and Java tests, formatters and linters; leave the full gate to review.
Repository rules read; CodeGraph reports an empty index, so source inspection uses direct reads. Existing Java replay consumes repository fixtures.
