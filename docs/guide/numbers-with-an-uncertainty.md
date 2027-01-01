# Numbers with an uncertainty

A plain call takes plain numbers and gives a plain number. This is the first call to learn:

```rust
//! The example of docs/guide/numbers-with-an-uncertainty.md.

use core::fmt::Write;
use ricemath_blackhole::{Measured, Settings, kerr};

/// The text that the example prints.
///
/// # Errors
/// Returns an error if a library call rejects the example inputs.
pub(crate) fn output() -> Result<String, Box<dyn core::error::Error>> {
    let plain = kerr::gravitational_radius(10.0)?;
    let mass = Measured::new(10.0, 0.5)?;
    let u = kerr::gravitational_radius_u(&Settings::DEFAULT, mass)?;
    let exact = kerr::gravitational_radius_u(&Settings::DEFAULT, Measured::exact(10.0))?;
    let mut text = format!(
        "plain: {plain:.3}\nuncertain: {:.3} +/- {:.3}\nexact mass: {:.3} +/- {:.3}\nwarning: {:?}\n",
        u.value, u.std_dev, exact.value, exact.std_dev, u.warning
    );
    // A spin close to the limit of 1 gives a warning.
    let spin = Measured::new(0.99, 0.01)?;
    let w = kerr::isco_radius_rg_u(spin)?;
    let _ = writeln!(text, "near the limit: {w}");
    // Linked inputs: the mass and the radius move together.
    let (values, std_devs) = ([10.0, 0.5, 6.0], [1.0, 0.05, 0.3]);
    let link = [[1.0, 0.0, 0.5], [0.0, 1.0, 0.0], [0.5, 0.0, 1.0]];
    let free = kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, None)?;
    let tied =
        kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, Some(&link))?;
    let _ = write!(
        text,
        "independent: {:.3} +/- {:.3}\ncorrelated: {:.3} +/- {:.3}\n",
        free.output.value, free.output.std_dev, tied.output.value, tied.output.std_dev
    );
    Ok(text)
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use std::io::Write;
    std::io::stdout().lock().write_all(output()?.as_bytes())?;
    Ok(())
}
```

The result is the gravitational radius `G M / c^2` of 10 solar masses, in metres. You do not need any type
for uncertainty to use the library.

## Without uncertainty nothing changes

If you never use the forms with an uncertainty, nothing in your program changes. The plain call uses
the default settings and returns a plain `f64`. The forms with an uncertainty are extra calls with a
suffix. They give the same value, bit for bit, as the plain call with the same settings.

## When to use it

Use the form with an uncertainty when an input is a measurement and you want to know how far the
result can be wrong. A mass of 10 solar masses with a standard deviation of 0.5 gives a radius with its
own standard deviation. You do not have to write the derivative: the library does it.

## What `std_dev` means

`std_dev` is the standard deviation of a number: one standard deviation, as a plain non-negative number
in the unit of the value. A negative, infinite or NaN `std_dev` is an error (`BadStdDev`).

A `std_dev` of 0 marks an exact number. In Rust `Measured::exact(value)` is the same as
`Measured::new(value, 0.0)`.
The type `Measured` is shared by the ricemath libraries (`ricemath_core::measured`), so a value
from one library goes into a `_u` function of another with no conversion.

## One example in each language

The gravitational radius of a mass of 10 solar masses. First the plain call, then the same call with a
mass of 10 and a standard deviation of 0.5, then with a mass of 10 that is exact. The result is in metres.

### Rust

```rust
//! The example of docs/guide/numbers-with-an-uncertainty.md.


use core::fmt::Write;
use ricemath_blackhole::{Measured, Settings, kerr};

/// The text that the example prints.
///
/// # Errors
/// Returns an error if a library call rejects the example inputs.
pub(crate) fn output() -> Result<String, Box<dyn std::error::Error>> {
    let plain = kerr::gravitational_radius(10.0)?;
    let mass = Measured::new(10.0, 0.5)?;
    let u = kerr::gravitational_radius_u(&Settings::DEFAULT, mass)?;
    let exact = kerr::gravitational_radius_u(&Settings::DEFAULT, Measured::exact(10.0))?;
    let mut text = format!(
        "plain: {plain:.3}\nuncertain: {:.3} +/- {:.3}\nexact mass: {:.3} +/- {:.3}\nwarning: {:?}\n",
        u.value, u.std_dev, exact.value, exact.std_dev, u.warning
    );
    // A spin close to the limit of 1 gives a warning.
    let spin = Measured::new(0.99, 0.01)?;
    let w = kerr::isco_radius_rg_u(spin)?;
    let _ = writeln!(text, "near the limit: {w}");
    // Linked inputs: the mass and the radius move together.
    let (values, std_devs) = ([10.0, 0.5, 6.0], [1.0, 0.05, 0.3]);
    let link = [[1.0, 0.0, 0.5], [0.0, 1.0, 0.0], [0.5, 0.0, 1.0]];
    let free =
        kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, None)?;
    let tied =
        kerr::orbital_frequency_hz_propagate(&Settings::DEFAULT, &values, &std_devs, Some(&link))
            ?;
    let _ = write!(
        text,
        "independent: {:.3} +/- {:.3}\ncorrelated: {:.3} +/- {:.3}\n",
        free.output.value, free.output.std_dev, tied.output.value, tied.output.std_dev
    );
    Ok(text)
}

#[cfg(not(test))]
fn main() -> Result<(), Box<dyn std::error::Error>> {
    use std::io::Write;
    std::io::stdout().lock().write_all(output()?.as_bytes())?;
    Ok(())
}
```

The output is:

```text
plain: 14766.250
uncertain: 14766.250 +/- 738.313
exact mass: 14766.250 +/- 0.000
warning: None
near the limit: 1.454497938059667 +/- 0.1926259918720658 (warning: near_limit: spin)
independent: 212.625 +/- 26.276
correlated: 212.625 +/- 31.911
```

The first four lines show the three results and the warning of the uncertain call. The default
settings of this function (`solar_mass_parameter` and `speed_of_light`) are exact, so the whole
standard deviation comes from the mass: 0.5 / 10 of the value.

### Python

```python
import pyrmathblackhole as rb

print(f"plain: {rb.kerr.gravitational_radius(10.0):.3f}")
u = rb.kerr.gravitational_radius(rb.Measured(10.0, 0.5))
print(f"uncertain: {u:.3f} +/- {u.std_dev:.3f}")
e = rb.kerr.gravitational_radius(rb.Measured(10.0, 0.0))
print(f"exact mass: {e:.3f} +/- {e.std_dev:.3f}")
print(f"warning: {u.warning}")
```

```text
plain: 14766.250
uncertain: 14766.250 +/- 738.313
exact mass: 14766.250 +/- 0.000
warning: None
```

### R

```r
library(ricemathblackhole)
cat(sprintf("plain: %.3f\n", kerr_gravitational_radius(10)))
u <- kerr_gravitational_radius(10, std_dev = 0.5)
cat(sprintf("uncertain: %.3f +/- %.3f\n", u$value, u$std_dev))
e <- kerr_gravitational_radius(10, std_dev = 0)
cat(sprintf("exact mass: %.3f +/- %.3f\n", e$value, e$std_dev))
cat(sprintf("warning: %s\n", if (is.na(u$warning)) "None" else u$warning))
```

```text
plain: 14766.250
uncertain: 14766.250 +/- 738.313
exact mass: 14766.250 +/- 0.000
warning: None
```

### Java

```java
import com.ricemath.blackhole.Blackhole;
import com.ricemath.blackhole.Measured;
import com.ricemath.blackhole.Uncertain;

public class Example {
    public static void main(String[] args) {
        System.out.println(String.format("plain: %.3f", Blackhole.kerr_gravitational_radius(10.0)));
        Uncertain u = Blackhole.kerr_gravitational_radius_u(new Measured(10.0, 0.5));
        System.out.println(String.format("uncertain: %.3f +/- %.3f", u.value(), u.stdDev()));
        Uncertain e = Blackhole.kerr_gravitational_radius_u(new Measured(10.0, 0.0));
        System.out.println(String.format("exact mass: %.3f +/- %.3f", e.value(), e.stdDev()));
        System.out.println("warning: " + (u.warning() == null ? "None" : u.warning()));
    }
}
```

```text
plain: 14766.250
uncertain: 14766.250 +/- 738.313
exact mass: 14766.250 +/- 0.000
warning: None
```

### JavaScript

```js
import { readFileSync } from "node:fs";
import { init, kerr } from "@ricemath/blackhole";

await init(readFileSync(new URL(import.meta.resolve("@ricemath/blackhole/blackhole.wasm"))));
const f = (x) => x.toFixed(3);
console.log("plain: " + f(kerr.gravitationalRadius(10)));
const u = kerr.gravitationalRadius({ value: 10, stdDev: 0.5 });
console.log("uncertain: " + f(u.value) + " +/- " + f(u.stdDev));
const e = kerr.gravitationalRadius({ value: 10, stdDev: 0 });
console.log("exact mass: " + f(e.value) + " +/- " + f(e.stdDev));
console.log("warning: " + (u.warning ?? "None"));
```

```text
plain: 14766.250
uncertain: 14766.250 +/- 738.313
exact mass: 14766.250 +/- 0.000
warning: None
```

The C library has the same forms (`rm_blackhole_kerr_gravitational_radius_u`); see [c-api.md](../c-api.md).
Each of these calls uses the same core, so the numbers agree in all languages.

## A warning and an unavailable output

A result can carry a warning. `near_limit` means that the value of an input plus or minus 2 standard
deviations leaves the range of the function. `outside_calibration` means that an input is outside the
range where a fitted relation was fitted. The result is complete in both cases. The warning names the input.

```text
near the limit: 1.454497938059667 +/- 0.1926259918720658 (warning: near_limit: spin)
```

This is `kerr::isco_radius_rg_u` with a spin of 0.99 and a standard deviation of 0.01.

An output that cannot be given is `Unavailable`, with a reason. This happens when the formula changes
form close to your value, or when the derivative does not exist at the point. The library never
gives a wrong or infinite standard deviation in that case.

## Linked inputs: the correlation matrix

Two inputs can move together. The low-level form `_propagate` takes an optional correlation matrix. The
matrix must be symmetric, have 1 on its diagonal and be positive semidefinite, or the call is refused
(`BadCorrelation`). The form also gives the gradient. The last two lines of the output of the Rust example
use it for `kerr::orbital_frequency_hz_propagate`: the mass and the radius have a correlation of 0.5.
The standard deviation changes from the independent value to the correlated value.

## The method is first order

The standard deviation comes from the first derivative of the formula at the value. It is exact for
a result that is linear in the inputs and a good estimate when the standard deviations are small. For a
large standard deviation or a strongly bent formula, the result is an approximation.

## Which numbers are exact and which are measured

Each setting has a standard deviation. `Settings::info()` gives one entry for each setting, and its field
`exact` tells whether the default is exact. `Settings::get("constants.speed_of_light")` gives a `Measured`; its
`std_dev()` is 0 for an exact number. Add `_sd` to a key to read the standard deviation.

* Exact by definition: `speed_of_light`, `planck_constant`, `boltzmann_constant`, `elementary_charge`,
  `stefan_boltzmann_constant`, and the IAU 2015 nominal values `solar_mass_parameter`, `solar_luminosity`, `solar_radius`,
  also `astronomical_unit`, `parsec` and `julian_year`.
* Measured: `gravitational_constant`, `proton_mass`, `electron_mass`, `atomic_mass_constant` and `thomson_cross_section`
  (CODATA 2022).
* Other settings: see [settings.md](../pages/settings.md); each has a line that says if the default is exact.

A function adds the standard deviation of each measured setting it uses to the result. You can set the
standard deviation of a setting to 0 or to another value.

## What "exact" means here

A fraction in a formula, such as 4/405, stays two integers until one rounding to a 64-bit number. The rule
is in `spec/exact.md`. The result of a call is a rounded 64-bit number with a standard deviation of 0
when all inputs and settings are exact. It is not a symbolic or an unlimited-precision number.

## Two measured numbers: their ratio

A ratio of two measured numbers, such as two masses or two luminosities, can have a large uncertainty
when the number below the line is uncertain. Then the true range is not symmetric, and a value with
plus or minus one standard deviation can mislead.

1. When the relative uncertainty of the number below the line is below about 5 %, the usual result with
   `std_dev` is sufficient. Above about 5 %, use the ratio interval `ratio_interval` of the
   ricemath-uncertain library. Its page is `docs/guide/ratio-of-two-measured-numbers.md` in the repository
   https://github.com/ricemath/ricemath-uncertain.
2. An error that is a factor is not a normal error. For example, a mass known to 0.3 dex (a factor of 2)
   is such an error. Then use the logarithm of the quantity, or the Monte Carlo function of
   ricemath-uncertain. The ratio interval is not correct for a factor error.
3. Worked example. The ratio of the gravitational radii of a mass of 10 solar masses with a standard
   deviation of 0.5 and a mass of 6 with a standard deviation of 0.3. The function is
   `kerr::gravitational_radius_u`. The relative error of the ratio is the two relative errors added in
   quadrature. The example is `examples/guide_ratio.rs`, function `ratio_output`:

```text
ratio: 1.667 +/- 0.118
relative error: 7.1 %
log10 ratio: 0.2218 +/- 0.0307 dex
```

The relative error of 7.1 % is above 5 %, so the ratio interval of ricemath-uncertain is the right tool
here. The logarithm of the ratio has a standard deviation of 0.0307 dex.
