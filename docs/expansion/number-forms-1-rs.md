# Number forms for the scalar modules

The module lists in `docs/number-forms/` record the signatures, examples and reasons for
accretion, binary, exact, gw, kerr, orbit, remnant, settings, subgrid, tde, uncertain and winds.
The generator writes `name_f32` and `name_ratio` beside the existing module paths.
A ratio argument accepts `i32`, `u32`, `i64`, `u64`, `Fraction`, or an `(i64, i64)` pair.
The plain functions and their signatures remain unchanged.

No reviewed function has a complete result expressible using only rational arithmetic
and whole powers without cases or physical or calibration constants. The ratio wrappers
therefore round each input once to f64 and return the plain result. The f32 wrappers
calculate with widened inputs and round the result once, reporting overflow when needed.

The 76 generated example tests pass: ratio results equal the plain calls and scalar f32
results have the same bits as the once-rounded plain results. The existing plain API
bit pins, oracle fixtures and edge-input tests also pass without fixture changes.
The citation regression proves that generated wrappers inherit their plain citations
while a hand-written function with a ratio suffix still requires a register entry.

The text lookup `named_set_value_f32` is disabled: the generator emits an unused crate
import, rejected by the lint configuration. Its input is text and its returned measured
numbers stay f64. The measured log conversion helpers already take `Measured<f64>`;
the generator cannot create their f32 or ratio wrappers. Missing uncertain variants
of explicit settings calls are marked `uncertain: to do`. The existing exact fraction
helper already accepts integer numerator and denominator; no additional ratio form is
required. The batch module and joined number-form list belong to separate tasks.

The internal accretion uncertainty macro is named `measured_forms` so its imports do
not collide with the generated `forms` module. Its expansion is unchanged.

The full repository gate is reserved for merge testing by the session rules.
