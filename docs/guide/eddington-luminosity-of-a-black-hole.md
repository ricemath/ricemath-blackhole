# Eddington luminosity of a black hole

To find the luminosity at which radiation pressure balances gravity for a black hole of a given mass, call `accretion::eddington_luminosity_erg_s`. The result is in erg per second.

## Rust

```rust
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use ricemath_blackhole::accretion;

    let mass_msun = 10.0; // solar masses, greater than 0
    let luminosity = accretion::eddington_luminosity_erg_s(mass_msun)?; // in erg/s
    println!("eddington luminosity: {luminosity:.4e} erg/s");
    Ok(())
}
```

```text
eddington luminosity: 1.2571e39 erg/s
```

## Python

```python
import pyrmathblackhole as rb

print(f"eddington luminosity: {rb.accretion.eddington_luminosity_erg_s(10.0):.4e} erg/s")
```

The output is the same text.

## Inputs

| Name | Unit | Range | Outside the range |
| --- | --- | --- | --- |
| `mass_msun` | solar masses | greater than 0 | error `OutOfRange(mass_msun)` |

## Errors

- `OutOfRange`: the mass is 0, negative or NaN. Pass a positive mass.
- `NotFinite`: the result is infinite, for example for a mass near the largest `f64`. Use a smaller mass.
- Python raises `rb.RicemathError`.

## Pitfalls

- The `_f32` form rounds to `f32`. Use the plain call to keep `f64` precision.
- The result is in erg/s. For watts, divide by 1e7.
- The result depends on the setting `electron_mean_molecular_weight`.
- The result is proportional to the mass: 10 times the mass gives 10 times the luminosity.

## Related

- `accretion::eddington_accretion_rate_msun_yr`: the matching accretion rate
- [Gravitational radius of a mass](gravitational-radius-of-a-mass.md)
