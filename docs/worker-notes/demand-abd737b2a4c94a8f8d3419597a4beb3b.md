I will inspect the current lint exceptions and the retained implementation before editing.
I will clear avoidable exceptions in whole files and keep precise reasons for necessary ones.
I will preserve public names, signatures, and result bits and update only task-scoped files.
I will run focused checks through the available test runner; the full gate is reserved for merge tests.
The initial joined baseline has 96 remaining exceptions; I extended the existing regression to the two largest remaining C replay files and will run it before changing them.
The first focused runner invocation rejected duplicate offline flags; the corrected invocation uses its configured flags. Both replay files now use the C-call helper, and Clippy will identify the remaining local repairs.
Both large C replay files have their Clippy exceptions removed. Checked fixture access and explicit raw borrows replace suppressions; I am resolving compile and function-size diagnostics before replay validation.
The cleanup now parses fixture rows with Result instead of suppressing unwrap checks, and splits the long module replay by behavior. I am checking the transformed code against unchanged reference rows and repairing the remaining compiler diagnostics.
The module replay passes Clippy with warnings denied and no Clippy exceptions. The uncertainty replay is split into focused numeric-error, pointer-error, mode-replay and calibration-status tests, preserving its bit and sentinel assertions.
Both replay files now retain only the necessary unsafe-boundary exception, and their baseline entries are reduced from nine to one. Focused Clippy and all four C replay test files are being checked with the lint-standard regression.
Focused checks passed: 50 C replay tests, three lint-standard tests, and Clippy with warnings denied. The baseline agrees with 80 exceptions; other whole-file cleanup remains documented for continuation.
Final validation repeats the changed C replay files after tightening short-row rejection; Clippy, baseline consistency and diff whitespace checks pass. This run stops at four completed C test files; remaining exceptions are listed in the expansion report, and the full gate remains a merge check.
