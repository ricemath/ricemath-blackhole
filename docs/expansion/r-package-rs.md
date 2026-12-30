# R package `ricemathblackhole`

New signatures: 62 generated functions `<module>_<function>(<arguments>, std_dev = NULL, settings = NULL)` (and
`mode_key` first for the two `remnant_qnm_*` functions); `settings()`, `settings_from_file()`,
`settings_from_env()`, `set_default_settings()`, `settings_set()`, `settings_get()`, `settings_yaml()`,
`describe_settings()`. No Rust source changed.

Measured: the tests of `r/tests/testthat/` compare the plain and `_u` calls bit for bit with the Rust calls of
`wasm/examples/dump_bits.rs` (the rows that this program writes), and each other reference row with the reference
value (relative tolerance 1e-6). All cases of `spec/config_cases.tsv` give the expected result, values and the
fingerprint of the Rust call.

Left out: the `_propagate` forms (a correlation matrix), the batch calls, the budget form, and the source column of
`describe_settings()` (the Python package shows where each value came from). The package is not on CRAN.
