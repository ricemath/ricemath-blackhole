Implement the NuGet package with bundled native libraries and a local-package replay.
Read the repository rules and existing binding before changing the package, workflow, and gate part.
Add focused Rust checks, run the package replay and relevant linters, and leave the full gate to merge tests.
Added failing Rust checks and package metadata; reuse the existing repository-based replay rather than the other library's fixture exporter.
The initial Rust checks failed as expected. Implemented native asset validation, isolated NuGet restore, copied replay tests, and the pinned five-platform workflow.
XML documentation builds without warnings. The focused Rust checks and new gate step are running; next verify native loading and lint compliance.
Package validation caught NuGet's normalized trailing slash on the project URL; accepted the equivalent URL. Fixed one documentation lint. mw-test does not support these Rust files, so focused cargo tests provide the executable evidence.
Focused Clippy now passes, and generated documentation restores the prerequisite bibliography page. C# formatting passed its language lint; final package replay and metadata checks are in progress.
The package's native library loaded automatically and all nine C# tests passed (each under a second). Metadata and byte-for-byte asset checks passed; rerunning the full new gate part and archive-absence checks before completion.
Archive-absence checks passed without repository folders. All implementation is written; full tools/gate.sh and the four other platform replays remain for merge tests and CI, as instructed.
Completed: the new gate part exits 0, all nine package replay tests and eleven Rust checks pass, and formatting, Clippy, Ruff, generator, bibliography, basics, parts and lint checks pass. No push, publish, or full-gate run was performed.
