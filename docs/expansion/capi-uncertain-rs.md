# C library: the calls with uncertainty

## New signatures

For each public function of the crate with the forms `_u` and `_propagate` (62 functions) the header has
`rm_blackhole_<module>_<name>_u` and `rm_blackhole_<module>_<name>_propagate`. A form that uses constants has the
settings block (`const rm_blackhole_settings*`) as the first argument, as the Rust form has the settings.

- `_u`: one `rm_blackhole_measured` (value and standard deviation, by value) for each input, then
  `rm_blackhole_uncertain* out` and `rm_blackhole_detail* detail`.
- `_propagate`: `const double* values`, `const double* std_devs`, `const double* correlation` (n by n doubles, row by
  row, null for none), `double* gradient` (n doubles, the caller buffer), then `out` and `detail`.
- The four forms of the quasinormal modes (`remnant_qnm_frequency_hz`, `remnant_qnm_quality_factor`) take the mode
  as a key text (pointer and length) before the numbers; they are written by hand.

The exports of the other 60 functions come from one table (`capi/src/uncertain_table.rs`, macro `uncertain_forms!`).
`tools/list_uncertain_forms.py --write` writes it from `src/`; the gate runs `--check`, so a new public form with no
row stops the gate. The Rust list `UNCERTAIN_FORMS` has the same rows.

## Results and errors

- A warning is a field of `rm_blackhole_uncertain` (`warning_kind`, `warning_input`, `warning_input_len`), never an
  error.
- A standard deviation that is negative, infinite or NaN gives `RM_BLACKHOLE_UNCERTAIN_BAD_STD_DEV`; the detail names
  the input.
- A correlation matrix that is refused gives `RM_BLACKHOLE_UNCERTAIN_BAD_CORRELATION`, with the reason.
- An output that is not available gives `RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE`, with the reason in the detail.
- After an error `out` and `gradient` are unchanged.

## Budget

The crate has no public `_budget` function, so there is no export of one. The struct `rm_blackhole_budget` and its
conversion exist; `capi/tests/uncertain_calls.rs` fails when a `_budget` function appears with no export.

## Tests

`capi/tests/uncertain_calls.rs`: the table equals the public forms found in `src/`; the reference files of the
uncertain forms replay with the bits of the Rust calls (standard deviation 0, 1 percent, with and without a
correlation matrix); the value of an exact input equals the plain call; each warning kind, the case that is not
available, the bad inputs and the null pointers are checked; the mode forms replay.

## Left out

The budget form (no Rust function yet). Forms with a matrix of another layout than row by row.
