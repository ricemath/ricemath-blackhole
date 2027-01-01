# C# language coverage

The C# binding now exposes the ten C functions assigned to this task.
The native declarations and batch wrappers are generated from the unchanged C header.

## Signatures

The following static methods of `Blackhole` return `double[]`:

- `BatchHorizonRadiusRg(double[] spin)`
- `BatchIscoRadiusRg(double[] spin)`
- `BatchPhotonOrbitRadiusRg(double[] spin)`
- `BatchIscoEfficiency(double[] spin)`
- `BatchOrbitalFrequencyHz(double[] massMsun, double[] spin, double[] radiusRg, Settings? settings = null)`
- `BatchGwFrequencyHz(double[] orbitalPeriodYr, double[] redshift, Settings? settings = null)`
- `BatchStrainAmplitudeFaceOn(double[] chirpMassMsun, double[] gwFrequencyHz, double[] distanceMpc, Settings? settings = null)`

The immutable `Settings` API adds `WithFraction(string key, long numerator, long denominator)`,
`Fingerprint()` returning `ulong`, and `Validate()` returning `void` or throwing `BlackholeException`.

## Validation and limits

`csharp/tests/GapTests.cs` replays the existing generated reference rows for every batch method.
The tested results agree with the scalar calls bit for bit, with both default and changed settings.
Reference comparisons pass at the existing scaled tolerance of 1e-6.
Tests also cover empty and singleton arrays, null inputs, unequal lengths, and invalid elements.
Exact settings replay the rational cases in `spec/config_cases.tsv`; fingerprints agree with the YAML
round trip and an independent FNV-1a calculation. Failed edits leave the original settings unchanged.
The coverage test detects removal of each of the ten public methods.

Batch methods throw on an invalid element and do not expose partial native output.
Settings objects are validated by native construction and edits; no API for constructing an invalid
settings block is added. No Rust formula, C header, reference data or other language API changes.
The full repository gate remains a merge check; this worker runs focused checks only.
