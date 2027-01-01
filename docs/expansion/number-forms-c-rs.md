# C number forms

The generated scalar exports append `_f32`, `_ratio` and `_i64` to the existing C
names, including names ending in `_with`. Each keeps a status return and output
pointer. `rm_ratio` has signed 64-bit numerator and denominator fields.

The 225 generated examples compare each C form with its Rust number
form, including domain errors for integral versions of nonintegral examples.
Boundary tests cover 2^53 + 1, denominator zero, signs, null output, and finite f32
overflow. Existing C fixture replay remains unchanged. There is no additional
numerical approximation beyond the Rust forms and the documented f32 rounding.

Batch and measured-structure calls have no extra forms in the shared list. Other
languages retain their existing interfaces and document the new C-only exports.
The Ada generator maintains these exclusions on its user page; its Rust page
checks and AUnit header coverage both verify the reasons against the C header.

Perl exclusions are generated with the function list in `perl/README.md`.
The coverage test checks that every deferred form has its own reason and that
removing a reason names that form. Synthetic plain-function reason tests use
only that function's header entry, so similarly named C forms cannot mask them.
`capi/tests/number_forms_coverage.rs` independently checks the generated page
against the actual C exports.

Kotlin coverage compares each number form with its raw C companion before
normalizing settings names. Its synthetic coverage cases retain orphan suffix
names and cover functions with only a settings variant. Java coverage counts
concrete mappings separately from the three wildcard number-form policies.
