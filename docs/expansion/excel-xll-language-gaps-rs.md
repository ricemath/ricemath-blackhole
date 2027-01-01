# Excel XLL language coverage

The 45 scalar C calls ending in `_with` already use the worksheet name without
that ending and accept optional settings text. The coverage table records each name.

Seven new `BLACKHOLE_BATCH_*` exports accept equal-shaped numeric ranges and return
an array of that shape. They use the scalar dispatch for each element, including
explicit settings. A cell error propagates to the whole call.

New settings calls are `BLACKHOLE_SETTINGS_SET(key, value, std_dev, settings)`,
`BLACKHOLE_SETTINGS_SET_FRACTION(key, num, den, settings)`,
`BLACKHOLE_SETTINGS_SET_NAMED(key, set_key, settings)`,
`BLACKHOLE_SETTINGS_VALIDATE(settings)` and `BLACKHOLE_SETTINGS_FINGERPRINT(settings)`.
Setters return a changed copy as YAML. Fingerprints return exact decimal text.

The host test replays all 1103 scalar oracle rows, and replays each row without a
mode key through the range layer with the same relative tolerance of 1e-6.
It also checks settings round trips, fraction limits, shape errors and cell errors.
No mathematical function, C header or source calibration changes. No task function
is excluded from coverage for a technical reason.
