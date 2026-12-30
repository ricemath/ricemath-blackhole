# Go port: kerr, accretion, binary, gw

New signatures: for each function of these four modules in `capi/include/ricemath_blackhole.h`, `Name`, `NameU` and
`NamePropagate` in `go/forms_gen.go` (written by `tools/gen_go_forms.py`). The optional last argument is `*Settings`
for a function that has a `_with` form in the header. The evaluation (value, exact gradient, variance of the settings,
limits) is in `go/kerr.go`, `go/accretion.go`, `go/binary.go` and `go/gw.go`; the rules of spec/uncertainty.md are in
`go/uncertain.go`.

Measured accuracy: the tests replay `tests/data/kerr.tsv`, `accretion.tsv` and `binary.tsv` at the tolerances of
`tests/kerr.rs`, `tests/accretion.rs` and `tests/binary.rs` (value 1e-11 to 1e-14, gradient 1e-8 to 1e-9). Each new test runs in under 2 seconds.

Left out: the Monte Carlo tests of the Rust crate; the seam rule of spec/uncertainty.md section 3 (the four modules have no seam
in the Rust code); `_budget` forms (none exist for these modules).
