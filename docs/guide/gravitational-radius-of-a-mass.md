# Gravitational radius of a mass

To convert a mass in solar masses to the length `G M / c^2` in metres, call `kerr::gravitational_radius`. The result is the length scale for all radii in units of rg.

## Rust

```rust
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use ricemath_blackhole::kerr;

    let mass_msun = 10.0; // solar masses, greater than 0
    let radius = kerr::gravitational_radius(mass_msun)?; // in metres
    println!("gravitational radius: {radius:.2} m");
    Ok(())
}
```

```text
gravitational radius: 14766.25 m
```

## Python

```python
import pyrmathblackhole as rb

print(f"gravitational radius: {rb.kerr.gravitational_radius(10.0):.2f} m")
```

The output is the same text.

## Inputs

| Name | Unit | Range | Outside the range |
| --- | --- | --- | --- |
| `mass_msun` | solar masses | greater than 0 | error `OutOfRange(mass_msun)` |

## Errors

- `OutOfRange`: the mass is 0, negative or NaN. Pass a positive mass.
- Python raises `rb.RicemathError`.

## Pitfalls

- The `_f32` form rounds to `f32`. Use the plain call to keep `f64` precision.
- The mass is in solar masses, not in kilograms.
- The result uses the settings `constants.solar_mass_parameter` and `constants.speed_of_light`. `kerr::gravitational_radius_with` takes other settings.
- The result is `f64`. Do not store it as `f32`: a radius of 1e4 m loses digits.

## Related

- [Numbers with an uncertainty](numbers-with-an-uncertainty.md)
- [Horizon radius](horizon-radius-of-a-spinning-black-hole.md)
