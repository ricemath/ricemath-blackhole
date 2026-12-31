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
