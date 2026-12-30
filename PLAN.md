# ricemath-blackhole plan

## Purpose

This library holds the short formulas of black hole theory that papers and simulations repeat: Kerr radii, orbits and frequencies, thin disc and Bondi accretion, wind feedback and the subgrid rules of simulations, tidal disruption scalings, binary evolution and gravitational-wave formulas, merger remnants and ringdown, and the post-Newtonian terms of orbits near a black hole.

Users: theorists, people who write or analyse simulations, and observers who need a theory number (a radius, a time scale, a frequency) for an observed black hole.

The same work is written again for each paper, each time with constants that are typed by hand. This library gives the formulas once, with the constants as cited data that the user can change.

## The rule of the design

A function holds only the form of a formula. Each number that a paper measured, fitted or chose is data: a physical constant, a choice, or a calibration set (the fitted coefficients of one relation from one paper, with a key). The user sets a number in one of three ways: an attribute of the `Settings` record, a section `blackhole:` of a `.yml` file, or a `RICEMATH_BLACKHOLE_*` line of a `.env` file or the environment. `spec/settings.md` is the full rule.

Each number is measured (a value and a standard deviation) or exact. Each function has a plain call for a novice and calls that give the standard deviation of the result. An estimate from a calibration gives its uncertainty in three parts: from the inputs, from the coefficients, and the intrinsic scatter of the relation. `spec/uncertainty.md` is the full rule.

Where two papers give different forms or numbers for one quantity, both are named sets. The documentation says which paper each set follows. The library does not say which one is right.

## Units

Theory formulas are in SI units unless the name of an argument gives another unit. Masses are in solar masses (`mass_msun`) where that is the usual input, and the product G times mass comes from the nominal solar mass parameter. Radii in units of the gravitational radius have `_rg` in the name, and the spin `spin` is the dimensionless value from -1 to 1.

An argument with no unit in its name is SI or has no dimension. `log_` before a quantity means log10.

## Modules

| Module | Contents |
|---|---|
| `error, uncertain, settings, config` | the error type, the types of `spec/uncertainty.md`, `Settings`, `Constants` and the config text of `spec/settings.md` |
| `kerr` | gravitational radius and time, horizon, ergosphere, the innermost stable, photon and marginally bound orbits, orbit energy and angular momentum, orbital and epicyclic frequencies, Lense-Thirring precession, radiative efficiency and its inverse |
| `accretion` | Eddington rate with its conventions, thin disc flux and temperature profiles, disc time scales, the Toomre parameter, Bondi and Bondi-Hoyle-Lyttleton accretion, critical rates of hot flows, jet power forms, spin evolution by accretion |
| `winds, subgrid` | momentum-driven and energy-driven wind relations, and the accretion and feedback rules of the published simulations as named parameter sets |
| `tde` | tidal radius, penetration factor, the Hills mass, fallback time and rate, the decay law |
| `binary, gw` | chirp mass, decay time by gravitational waves for circular and eccentric orbits, strain and characteristic strain, stellar hardening, the background spectrum form, analytic detector sensitivity curves, the Hellings-Downs curve |
| `remnant` | final mass, final spin and recoil speed fits as separate named sets, quasinormal mode frequency and quality factor fits |
| `wasm` (workspace member) | WebAssembly build: named exports for `wasm32-unknown-unknown`, written by `tools/gen_wasm.py` from `capi/` (`docs/wasm.md`) |
| `capi` (workspace member) | C library: status codes, settings and config text (`capi/include/ricemath_blackhole.h`) |
| `orbit` | Kepler equation, orbit to sky position and radial velocity, Schwarzschild precession, gravitational redshift and transverse Doppler terms, Shapiro and Roemer delays |

## Tasks (a chain, in this order)

| Task | Work |
|---|---|
| `BLACKHOLE-SETTINGS-AND-CONFIG-TEXT-RS` | settings, cited constants and the config text forms (done in code and tests; the five source documents wait for the input service) |
| `BLACKHOLE-EXACT-NUMBERS-STAY-EXACT-RS` | exact numbers: fractions in code and config text, and the gate check |
| `BLACKHOLE-KERR-ORBITS-RS` | Kerr radii, orbits and frequencies (done in code and tests; see `docs/expansion/kerr-orbits-rs.md`) |
| `BLACKHOLE-ACCRETION-FLOWS-RS` | thin disc, Bondi flow and accretion time scales (done in code and tests; see `docs/expansion/accretion-flows-rs.md`) |
| `BLACKHOLE-WINDS-AND-SUBGRID-RS` | wind feedback and subgrid rules of simulations (done: eight functions and four calibration sets; see `docs/expansion/winds-and-subgrid-rs.md`) |
| `BLACKHOLE-TIDAL-DISRUPTION-RS` | tidal disruption scalings (done: ten functions and five settings; see `docs/expansion/tidal-disruption-rs.md`) |
| `BLACKHOLE-BINARIES-AND-GRAVITATIONAL-WAVES-RS` | binary evolution and gravitational-wave formulas (done: eight functions, one set and one setting; see `docs/expansion/binaries-and-gravitational-waves-rs.md`) |
| `BLACKHOLE-MERGER-REMNANTS-AND-RINGDOWN-RS` | merger remnant mass, spin, kick and ringdown (done: six functions, four settings and ten sets; see `docs/expansion/merger-remnants-and-ringdown-rs.md`) |
| `BLACKHOLE-POST-NEWTONIAN-ORBITS-RS` | post-Newtonian terms of orbits near a black hole (done: ten functions, no new setting; see `docs/expansion/post-newtonian-orbits-rs.md`) |

After the chain: the batch calls and SIMD tasks (next section), then the other languages (Python first), the documentation pages with worked examples, and more calibration sets from `spec/calibrations/`.

## Batch calls and SIMD

A batch call takes one slice for each input and writes the results into a slice of the caller. Its results have the same bits as the plain function. The batch tasks write these calls after the chain above. Candidates:

- Kerr radii, efficiency and frequencies on an array of spins (the black holes of a simulation);
- decay time and strain for the columns of a catalogue of binaries;
- remnant mass, spin and recoil for the columns of a merger tree;
- a detector sensitivity curve on an array of frequencies.

A SIMD kernel (feature `simd`, off by default) is written only where a measurement shows a gain. A formula that is one or two `libm` calls for each element gives no gain; the benchmark page states the measured numbers in both cases.

## Not in this library

- Photon paths around a Kerr black hole (ray tracing, transfer functions): they need the Carlson integrals of another ricemath library. This waits for a decision on dependencies between libraries.
- Waveform models: programs with their own validation.
- N-body and hydrodynamic integration.
- Fitting programs (spectra, images, light curves with a sampler): these are programs, not functions. This library gives them the pieces.
- File formats, catalogue access and plots.
- Any formula that could not be read with certainty in its source. The expansion note of each task names them.

## Later

- The calibration sets of `spec/calibrations/` that the first tasks do not name.
- Python: the settings loader is in `python/` (see `docs/python.md`). Every function has `settings=` and the uncertain forms (generated by `tools/gen_pywrap.py`). Open: the budget form and `describe()`, which shows each value and where it came from.
- R: the package `ricemathblackhole` is in `r/` (see `docs/r.md`; generated by `tools/gen_rwrap.py`). Open: the `_propagate` forms, the batch calls and the source column of `describe_settings()`.
- Recipe pages for the usual steps of a paper.
