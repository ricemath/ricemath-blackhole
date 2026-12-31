# Chirp mass of a binary

To find the chirp mass of two black holes, the mass that sets the gravitational-wave signal, call `binary::chirp_mass_msun` with the two masses in solar masses. The result is in solar masses.

## Rust

```rust
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use ricemath_blackhole::binary;

    let (mass1_msun, mass2_msun) = (30.0, 20.0); // solar masses, each greater than 0
    let chirp = binary::chirp_mass_msun(mass1_msun, mass2_msun)?; // in solar masses
    println!("chirp mass: {chirp:.4} msun");
    Ok(())
}
```

```text
chirp mass: 21.2372 msun
```

## Python

```python
import pyrmathblackhole as rb

print(f"chirp mass: {rb.binary.chirp_mass_msun(30.0, 20.0):.4f} msun")
```

The output is the same text.

## Inputs

| Name | Unit | Range | Outside the range |
| --- | --- | --- | --- |
| `mass1_msun` | solar masses | greater than 0 | error `OutOfRange` |
| `mass2_msun` | solar masses | greater than 0 | error `OutOfRange` |

## Errors

- `OutOfRange`: a mass is 0, negative or NaN. Pass positive masses.
- `NotFinite`: the result is not finite. Use smaller masses.
- Python raises `rb.RicemathError`.

## Pitfalls

- The `_f32` form rounds to `f32`. Use the plain call to keep `f64` precision.
- The order of the masses does not change the result.
- The masses are in the frame of the source. For a detector frame, multiply by `1 + z` yourself.
- The chirp mass is smaller than the total mass: 21.24 against 50.

## Related

- `binary::merger_time_yr`: time to merge
- `gw::gw_frequency_hz`: the frequency of the wave
- [Numbers with an uncertainty](numbers-with-an-uncertainty.md)
