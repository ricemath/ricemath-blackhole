# @ricemath/blackhole

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Formulas of black hole theory for JavaScript and TypeScript, with settable constants and uncertain
numbers. The numbers come from the Rust crate `ricemath-blackhole`, built as WebAssembly. You get plain
JavaScript values: no memory addresses.

<!-- user-page -->

## Install

```sh
npm install @ricemath/blackhole
```

Node.js 22 or later is required. The package includes WebAssembly; no build step is needed.
In a browser, serve the package files together so `load()` can fetch `blackhole.wasm` next to `index.js`.
`init(bytes)` and `load(bytes)` also accept bytes, a WebAssembly module or a Response (or a promise of one).

## Example

```js
import { load, kerr, remnant, Settings, BlackholeError } from "@ricemath/blackhole";

await load();

console.log(kerr.iscoRadiusRg(0.5).toFixed(6));
console.log(kerr.iscoRadiusRg({ spin: 0.9 }).toFixed(6));

// An argument {value, stdDev} gives an uncertain result.
const r = kerr.gravitationalRadius({ value: 10, stdDev: 0.5 });
console.log(r.value.toFixed(1), r.stdDev.toFixed(2), r.warning);

// Settings: a copy of the constants, changed by the user.
const s = Settings.fromYaml("blackhole:\n  constants.speed_of_light: 3e8\n");
console.log(s.get("constants.speed_of_light").value);
console.log(kerr.gravitationalRadius(10, { settings: s }) !== kerr.gravitationalRadius(10));
console.log(remnant.qnmQualityFactor("berti06_l2_m2_n0", 0.7).toFixed(4));
s.free();

// An error has a kind, an argument name and a reason.
try {
  kerr.iscoRadiusRg(2);
} catch (e) {
  if (e instanceof BlackholeError) console.log(e.kind, e.argument, e.reason);
}
```

Output:

```text
4.233003
2.320883
14766.3 738.31 null
300000000
true
3.2871
OutOfRange spin argument `spin` is outside its range
```

## Calls

* Each Rust function has a camelCase name in a module object: `kerr.iscoRadiusRg`,
  `accretion.eddingtonLuminosityErgS`, `tde.tidalRadius`, `remnant.finalSpin`, and so on. The modules are
  `accretion`, `binary`, `gw`, `kerr`, `orbit`, `remnant`, `subgrid`, `tde` and `winds`.
* Give plain arguments, `kerr.orbitalFrequencyHz(10, 0.5, 6)`, or one object with the Rust argument
  names, `kerr.orbitalFrequencyHz({ mass_msun: 10, spin: 0.5, radius_rg: 6 })`.
* An argument `{value, stdDev}` gives an uncertain result `{value, stdDev, warning}`; `warning` is `null`,
  `"nearLimit"` or `"outsideCalibration"`. A plain argument next to it has the standard deviation 0.
* The last argument `{ settings }` gives the settings of the call. Without it the default settings are used.
* The quasinormal modes (`remnant.qnmFrequencyHz`, `remnant.qnmQualityFactor`) take the mode key (a text) first.
* The calls `_propagate`, the batch calls and the module `exact` are not in this package yet.

## Number types

Use the usual name for JavaScript numbers. Add `F32` to round each input with
`Math.fround` and return a single precision result. Add `Ratio` for exact inputs:
each input is a `bigint` or `{ num, den }` with `bigint` parts, and you can mix them.
Add `I64` for inputs that are all `bigint`. Each input integer and each part of a
fraction must fit a signed 64-bit integer. A zero denominator is an error.

```js
import { load, kerr } from "@ricemath/blackhole";
await load();
console.log(kerr.horizonRadiusRg(0));
console.log(kerr.horizonRadiusRgF32(0));
console.log(kerr.horizonRadiusRgRatio({ num: 0n, den: 1n }));
console.log(kerr.horizonRadiusRgI64(0n));
```

Output:

```text
2
2
2
2
```

These calls also accept named inputs and the usual settings option. A `Ratio`
or `I64` result is `{ num, den }` when the shared function list marks its formula
as exact, and a `number` otherwise. The current list has no exact scalar result
in this package. A rounded form refuses an integer it cannot represent exactly,
including `2n ** 53n + 1n`; fractions with an integer value have the same check.
An input or result outside the finite range of single precision is an error in
an `F32` call. Measured inputs use the usual name and `{ value, stdDev }`.

The function `exact::fraction` has no JavaScript form: its integer numerator and
denominator are not exposed by the current WebAssembly binding. Batch functions
use slices and output work memory; this package does not expose that interface,
so they have no additional number forms. Settings lookups take text keys and
already return a measured value; they have no additional number forms.

## Settings

`new Settings()` has the default values. Methods: `get`, `set`, `setFraction`, `setNamed`, `applyYaml`,
`applyEnvText`, `applyEnvVar`, `yaml`, `fingerprint` (a `bigint`), `validate`, `reset` and `free`. The static
methods `Settings.fromYaml(text)` and `Settings.fromEnvText(text)` make a new object.

Settings text and environment variables are supplied by the caller. In Node:

```js
import { readFileSync } from "node:fs";
const s = Settings.fromYaml(readFileSync("ricemath.yml", "utf8"));
for (const [k, v] of Object.entries(process.env)) s.applyEnvVar(k, v ?? "");
```

## Errors

Each error is a `BlackholeError` with `kind` (for example `OutOfRange`, `NotFinite`, `BadStdDev`, `UnknownKey`),
`argument` (the Rust argument name, or `null`) and `reason`. A config error is a `ConfigError` with `line`, `start`
and `end`. Memory of each call goes back after the call, also after an error.

## Types

`index.d.ts` has the types. It is checked with `tsc --strict` in the gate of the repository.

Licence: MIT OR Apache-2.0.

The same library is also available for C#: see `csharp/README.md`.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

The Perl package `Math::RiceMath::Blackhole` has the same function names, settings and errors. See `perl/README.md`.

The MATLAB and GNU Octave package `ricemath.blackhole` in `matlab/` has the same function names, settings and errors (see `matlab/README.md`).

The same functions are in the Excel add-in `excel-xll/` (worksheet functions `BLACKHOLE_<NAME>`); see `excel-xll/README.md`.

## Other languages

The same library is also available for COBOL (folder `cobol/` of the source tree; see `cobol/README.md`).

Excel (Office.js) has the same functions in `excel/`. See `excel/README.md`.

The library is also available for Java: see `java/README.md`.

The Ada library `ricemath_blackhole` in `ada/` has the same function names, settings and errors, without the forms with an uncertainty. See `ada/README.md`.

The Go package in `go/` (module `ricemath.com/blackhole`) has the same function names (in PascalCase), settings and errors. See `go/README.md`.

## Release notes

- 0.1.0 (not released): first version. Calls in camelCase, plain or `{value, stdDev}` arguments, `Settings`, `BlackholeError` and the types in `index.d.ts`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
