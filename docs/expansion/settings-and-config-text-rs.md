# Settings and config text (Rust)

## Signatures

- `Error { OutOfRange { argument }, NotFinite { argument } }` (`#[non_exhaustive]`, `Display`, `std::error::Error` with `std`).
- `Measured<f64>`: `new(f64, f64) -> Result<Self, UncertainError>`, `const exact(f64)`, `value()`, `std_dev()`.
- `Warning`, `WarningKind`, `Uncertain<T>`, `Unavailable`, `Field<T>`, `UncertainError`, `Propagated<T, N>`, `Budget<T>` as in `spec/uncertainty.md`.
- `linear_from_log10(Measured<f64>) -> (f64, f64, f64)`; `log10_from_linear(Measured<f64>) -> Result<Measured<f64>, UncertainError>`.
- Crate-private: `budget_total`, `scatter_part`, `make_budget`.
- `Constants` (17 `Measured<f64>` fields, `key`, `citation`), `Constants::CODATA2022_IAU2015`, `KEYS`, `by_key(&str) -> Option<Self>`, `solar_mass(&self) -> Measured<f64>`.
- `Settings { constants }`, `Settings::DEFAULT`, `info() -> &'static [SettingInfo]`, `get(&self, &str) -> Option<Measured<f64>>`,
  `set(&mut self, &str, Measured<f64>) -> Result<(), ConfigError>`, `set_named(&mut self, &str, &str) -> Result<(), ConfigError>`, `validate(&self) -> Result<(), ConfigError>`.
- `named_set_value(&str, &str) -> Option<Measured<f64>>`.
- `apply_yaml(&mut self, &str) -> Result<usize, ConfigError>`, `apply_env_text` (same), `apply_env_var(&mut self, &str, &str) -> Result<bool, ConfigError>`,
  `from_yaml(&str) -> Result<Self, ConfigError>`, `yaml(&self) -> impl Display`, `fingerprint(&self) -> u64`.
- `ConfigError { kind, line, start, end }`, `ConfigErrorKind` (ten kinds, `text()`).

## Design

One table (`SLOTS`, `SET_SLOTS` in `src/settings.rs`) lists the keys; the parser in `src/config.rs` knows no field.
A new setting adds a field, one table entry and a line in `spec/settings.tsv`. Apply runs on a copy: one pass checks
the lines in text order, then three passes apply named sets, values and standard deviations, so the order of lines
does not matter and an error changes nothing. A duplicate key is found by scanning the earlier lines again (quadratic
in the lines of the section; the sections are short). No allocation.

## Left out and open points

- The five source documents (`docs/sources/*.pdf`) were not fetched: the run was offline. `NEEDS_INPUT.json` asks for them.
  Until they are read, the citation of `Constants` says `read: none` and `PROVENANCE.md` has `missing` for date, sha256 and terms.
  No reading of a number differs from `spec/constants.tsv`, because no document has been read yet.
- Doc comments have one example for each type and function; the 17 constant fields and the enum variants have a short doc line, no example.
- `yaml()` writes numbers with Rust `Display`, which never uses an exponent, so the very small and very large constants are long decimal text. It reads back to equal values.
- A `Constants` with a key that is not a named set is written without the `set:` line and reads back with the named key.
