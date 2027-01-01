# Python number forms

The generated scalar signatures retain their names, keywords and settings. Real inputs
accept float, int, Fraction, an optional float32 scalar, or Measured; outputs are float,
float32, Fraction for an exact indexed formula, or Uncertain. No current scalar entry
is exact. No new public suffixed names are exported.

The generator reads the shared number-form index, with separate default and settings
C descriptors. Where an indexed C settings form does not exist, the existing settings
call receives checked inputs and the f32 result is rounded once after that call.
Integer conversion never silently rounds an integer. Ratio components must fit the C
signed 64-bit representation.

Validation compares every indexed scalar example with the plain result and its C
number-form export, including integer examples with domain errors. f32 comparisons
round the plain result once; plain fixture replay compares complete f64 bits. Tests
also exercise integer precision, zero denominators, component limits, f32 overflow,
bool refusal, settings and import independence.

Array, measured-structure, lookup and fraction-construction entries without matching
scalar C bindings are explained in the Number types section of python/README.md.
The crate and its C interface are unchanged by this task.
