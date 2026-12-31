# Language pages and daily-work examples

No public function or signature is added. The Perl and Excel pages have the
shared language line, user-page mark and author/licence footer. The page checker
requires these parts, and `tests/check_pages.rs` removes each part in turn from
both pages to check that each omission is reported.

`docs/pages/examples.md` contains complete Rust programs for a horizon size in
metres, an inner orbit and its frequency in hertz, and a binary chirp mass in
solar masses. `tests/examples_page.rs` compares each code block with its example
file and each output block with the result of running that example's output
function. The comparison is exact for the displayed text; the examples do not
measure additional numerical accuracy. The changed-output test checks that a
changed displayed result is detected.

The offline Ada build uses GPRbuild and the installed AUnit project, with the
same compiler warnings, reference tests, header coverage and example comparison.
It does not resolve an Alire index during the gate. The Alire manifest retains
its package dependency. `tests/ada_page.rs` checks that compiler failure stops
the build and that a failure of the AUnit runner reaches the caller. Its
`installed_aunit_replays_reference_cases` test also builds and runs the real
Ada test project with the installed AUnit library.

No formula, constant, calibration, Petri net or public API is changed. Full gate
execution belongs to the merge tests; this task uses focused tests.
