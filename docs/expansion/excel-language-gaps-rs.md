# Excel language coverage

The C `_with` functions use the existing base worksheet name with an optional YAML settings input.
The seven batch functions use the existing worksheet functions with range inputs.
`docs/language-coverage.md` records these names individually.

New worksheet signatures (all inputs named `settings` are optional YAML text):

- `SETTINGS_DEFAULT()` returns built-in YAML.
- `SETTINGS_APPLY_YAML(text, settings)` returns changed YAML.
- `SETTINGS_GET(key, settings)` returns a row containing value and standard deviation.
- `SETTINGS_SET(key, value, std_dev, settings)` returns changed YAML; deviation defaults to zero.
- `SETTINGS_SET_FRACTION(key, numerator, denominator, settings)` returns changed YAML.
- `SETTINGS_SET_NAMED(key, set_key, settings)` returns changed YAML.
- `SETTINGS_FINGERPRINT(settings)` returns the fingerprint as decimal text.
- `SETTINGS_VALIDATE(settings)` returns true or an error.

The replay checks every settings-capable formula against existing oracle rows with relative tolerance 1e-6
and checks each batch alias against the identical scalar bits. Configuration cases replay the YAML, get,
set and validate operations; fingerprint results match the backend without conversion to floating point.
The focused Node run passed 1103 oracle rows and 41 shared configuration cases. Type checking,
generator consistency, the language checker, and the Rust coverage regression also passed.
Flat numeric settings are serialized from keys generated from `spec/settings.tsv`, so edits survive copies.
No mathematical implementation or reference data changes.

The backend exposes no settings metadata accessor. `settings_info` and `settings_info_count` remain unavailable
with the technical reason recorded in the coverage table. Uncertain and propagate gaps outside this task remain.
