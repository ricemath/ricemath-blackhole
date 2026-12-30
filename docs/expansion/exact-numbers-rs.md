# Exact numbers (expansion note)

## New signatures
- `exact::fraction(num: i64, den: i64) -> Option<f64>` (public, `const`).
- `exact::ratio(num: i64, den: i64) -> f64` (`pub(crate)`, `const`; panics in a `const` for a refused fraction).
- `Settings::set_fraction(&mut self, key: &str, num: i64, den: i64) -> Result<(), ConfigError>`.
- Config text: one private function `number` reads the number text for both forms (decimal or `p/q`).
  An unquoted value with a `/` now reaches the number check, so a bad fraction gives `BadNumber`.
- `yaml()` writes an exact value as `p/q` by section 4 rule 5 of `spec/exact.md`.
- `tools/check_exact_numbers.py` (with `--self-test` and `--file PATH`), a step of `tools/gate.sh`.
- `tools/oracle/exact_numbers.py` writes `tests/fixtures/exact_numbers.tsv`.

## Changed literals
None. Each decimal literal of `src/` is a number of `spec/constants.tsv` or exact in binary, or a power of ten
(`1e9`). No result changed. Both computed constants (`stefan_boltzmann_constant`, `parsec`) have the bits of the
generator.

## Left out
Nothing of the work list. `spec/settings.tsv` has no fraction default yet.
