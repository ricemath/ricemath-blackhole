<!-- user-page -->
# Ricemath.Blackhole for C#

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

The assembly `Ricemath.Blackhole` has the functions of the ricemath black hole library for .NET: Kerr orbits,
accretion, winds, sub-grid models, tidal disruption, binaries, gravitational waves, remnants and orbits.
The assembly calls the C library of ricemath-blackhole, so a C# result has the same bits as the Rust result.
The assembly has {{COUNT}} functions. Each function has a plain call, a call with uncertain numbers, and a
call that gives the gradient.

## Install

Add the package to a .NET 10 project:

```sh
dotnet add package RiceMath.Blackhole
```

The package includes the native library for Linux x64 (`linux-x64`), Linux ARM64 (`linux-arm64`),
macOS x64 (`osx-x64`), macOS ARM64 (`osx-arm64`) and Windows x64 (`win-x64`).
.NET loads the native library automatically; no library variable or separate C installation is needed.
The namespace and assembly name are `Ricemath.Blackhole`.

To build from source, build the C library and run `bash csharp/pack.sh`. The package is written to
`target/csharp/pkg`. A source project reference can use `RMB_CAPI_LIBRARY` to name a native library.

## Example

This program is `csharp/example/Program.cs`.

```csharp
{{EXAMPLE}}```

The program prints:

```text
{{OUTPUT}}```

## Use

Each function is a static method of the class `Blackhole`. The name is the module and the function in Pascal
case: the C function `kerr_isco_radius_rg` is `Blackhole.KerrIscoRadiusRg`. The inputs are `double` numbers.
Each method has these forms:

- `KerrIscoRadiusRg(spin)`: plain numbers, the result is a `double`.
- `KerrIscoRadiusRgU(new Measured(0.5, 0.01))`: each input is a `Measured` (a value and a standard deviation).
  The result is an `Uncertain` with `Value`, `StdDev`, `Warning` and `WarningInput`.
- `KerrIscoRadiusRgPropagate(values, stdDevs, correlation)`: arrays with one number for each input, and an
  optional correlation matrix (`double[,]`, one row and one column for each input). The result is a `Propagated`
  with `Output` and `Gradient`.

A function of the module `remnant` that uses a mode takes the key of the mode (a text such as
`berti06_l2_m2_n0`) before the numbers. Each method takes the optional last argument `settings`.
The table `Blackhole.Functions` lists all functions with their names, modules and number of inputs.

## Errors

A call that the library rejects throws `BlackholeException`. It has `Kind` (for example `OutOfRange`,
`NotFinite`, `BadStdDev`, `BadCorrelation`, `Unavailable`, `UnknownKey`), `Argument` (the name of the argument that
is wrong) and `Reason`. For a text, `Line` is the line of the text that is wrong. The process does not stop.

```csharp
try { Blackhole.KerrIscoRadiusRg(2); }
catch (BlackholeException e) { Console.WriteLine($"{e.Kind} {e.Argument}"); }
```

## Uncertainty

Give a number with its standard deviation as `new Measured(value, stdDev)`. A standard deviation of 0 means an
exact number. A standard deviation that is negative, infinite or not a number gives `BadStdDev`. The result
`Uncertain` has a warning when an input is near the limit of the range (`NearLimit`) or outside the range of a
calibration (`OutsideCalibration`); `WarningInput` is the name of that input. When the derivative is not finite,
the call throws `Unavailable`. A correlation matrix that the library refuses throws `BadCorrelation`.

## Settings

A function that uses a constant of a paper has a setting for it. The class `Settings` holds them. A `Settings`
object never changes; each change gives a new object. The C library reads all text.

```csharp
Settings s = Settings.Defaults().With("constants.speed_of_light", 3e8);
double r = Blackhole.KerrGravitationalRadius(1, s);
Settings.SetDefault(s);
```

- `Settings.Defaults()`: the values of the library.
- `Settings.Current`: the settings that a call without a settings argument uses. At first use they are the
  defaults, then the file that the variable `RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.FromFile(path)`: the defaults with the YAML text of a file.
- `Settings.FromEnvironment()`: the defaults with the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.SetDefault(settings)`: the settings of the calls without a settings argument.
- `settings.With(key, value, stdDev)` and `settings.With(key, setName)`: change one key, or choose a named set.
- `settings.Get(key)`: the value and the standard deviation of a key.
- `settings.ToYaml()`: the settings as YAML text.
- `settings.Describe()`: for each setting, the key, value, unit, citation and description.

See `docs/pages/settings.md` for the keys.

## Functions

The units: an input with no unit in its name is in SI units or has no dimension.

{{TABLES}}
## Release notes

- 0.1.0: first release of the C# assembly, with all functions of the C library in the plain form, the uncertain
  form and the propagate form, the settings functions, and `BlackholeException`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
