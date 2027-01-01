<!-- user-page -->
# ricemath-blackhole for Java

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Java package `com.ricemath.blackhole` for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid
models, tidal disruption, binaries, gravitational waves, remnants and orbits. The package calls the C library of
ricemath-blackhole with the Foreign Function and Memory API. It has no other dependency. A Java result has the
same bits as the result of the C library.

## Install

Use Java 22 or later. The Maven jar contains the native libraries; no separate C installation is needed.
Allow native access when you start Java: `--enable-native-access=ALL-UNNAMED`.

Maven:

```xml
<dependency>
  <groupId>com.ricemath</groupId>
  <artifactId>ricemath-blackhole</artifactId>
  <version>0.1.0</version>
</dependency>
```

Gradle:

```groovy
implementation com.ricemath:ricemath-blackhole:0.1.0
```

Bundled platforms: Linux x86_64 and aarch64 (glibc), macOS x86_64 and aarch64, Windows x86_64.
Windows aarch64 and other platforms need an explicit native library path.
The jar reads `native/<os>-<arch>/<file>`, extracts the library into a private temporary directory,
and removes it when Java exits. The system property `ricemath.blackhole.lib` takes precedence over
`RICEMATH_BLACKHOLE_LIB`; either can select your own native library. A missing platform names the
platform and the system property in its error.

To build from source instead:

```sh
cargo build --offline --locked --release -j 2 -p ricemath-blackhole-capi
javac --release 22 -d out $(find java/src java/generated -name *.java)
java --enable-native-access=ALL-UNNAMED -Dricemath.blackhole.lib=target/release/libricemath_blackhole_capi.so -cp out:. Example
```

## Example

```java
import com.ricemath.blackhole.Blackhole;
import com.ricemath.blackhole.BlackholeException;
import com.ricemath.blackhole.Measured;
import com.ricemath.blackhole.Uncertain;

public class Example {
    public static void main(String[] args) {
        System.out.println(Blackhole.kerr_isco_radius_rg(0.5));
        Uncertain r = Blackhole.kerr_isco_radius_rg_u(new Measured(0.5, 0.01));
        System.out.println(r.value() + " +- " + r.stdDev());
        try {
            Blackhole.kerr_isco_radius_rg(2.0);
        } catch (BlackholeException e) {
            System.out.println(e.kind() + " " + e.argument());
        }
    }
}
```

```text
4.233002529530825
4.233002529530825 +- 0.03914788803437801
OutOfRange spin
```

Each function is a static method of `Blackhole`. The name is the module and the function, for example
`kerr_isco_radius_rg`. All numbers are `double`. A function that needs a quasinormal mode takes the key of the mode
(a `String`) as its first argument.

## Errors

A wrong input throws `BlackholeException`. It is not a checked exception, and your program goes on. It has
`kind()` (for example `OutOfRange` or `NotFinite`), `argument()` (the name of the wrong argument), `reason()` and,
for a config text, `line()` (the first line is 1). A call that fails changes nothing.

## Uncertain numbers

Give an input with its standard deviation as `new Measured(value, stdDev)`. The method with the suffix `_u` takes
`Measured` arguments and returns an `Uncertain` with `value()`, `stdDev()` and `warning()` (null, or a `Warning`
with `kind()` and `input()`). `Uncertain` has the method `measured()`, so a result can be the input of
the next call. The method with the suffix `_propagate` takes the arrays `values`, `stdDevs` and a `correlation`
matrix (or null for no correlation). It returns an `Uncertain` whose `gradient()` has the partial derivatives
of the result for each input.

## Settings

A function that uses a constant of a paper has a second form with `Settings` as the first argument. A call without
`Settings` uses `Settings.getDefault()`.

- `Settings.defaults()` makes the defaults of the library.
- `Settings.fromFile(path)` applies a config file (the section `blackhole`).
- `Settings.fromEnv(System.getenv())` applies the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.setDefault(settings)` sets the default settings of the process.
- `settings.yaml()` writes the settings as YAML; `settings.applyYaml(text)` reads it.
- `settings.describe()` gives one line for each key: value, standard deviation, unit, citation and source.
- `settings.get(key)`, `settings.set(key, value, stdDev)` and `settings.setNamed(key, setKey)` read and change one value.
- `settings.setFraction(key, numerator, denominator)` sets an exact fraction; `settings.validate()` checks all ranges.
- Java has no batch call: loop over the plain method.

The first default settings of the process are the defaults, then the file that the variable `RICEMATH_CONFIG`
names, then the variables `RICEMATH_BLACKHOLE_*`. The C library reads the text; the package has no second parser.
See `docs/pages/settings.md` for the keys.

## Functions

Each function has the plain method; the methods `_u` and `_propagate` are the forms with an uncertainty; the form
with `Settings` is marked "settings". The formulas, units and ranges are the words of `docs/pages/functions.md`.

## Release notes

- First version: all functions of the C header, the forms `_u` and `_propagate`, the settings calls, and the
  exception `BlackholeException`.

<!-- functions -->
