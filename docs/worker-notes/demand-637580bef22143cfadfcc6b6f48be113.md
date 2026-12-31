Implement the NuGet package with bundled native libraries and a local-package replay.
Read the repository rules and existing binding before changing the package, workflow, and gate part.
Add focused Rust checks, run the package replay and relevant linters, and leave the full gate to merge tests.
Added failing Rust checks and package metadata; reuse the existing repository-based replay rather than the other library's fixture exporter.
