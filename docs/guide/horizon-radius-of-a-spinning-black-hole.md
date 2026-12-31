# Horizon radius of a spinning black hole

To find the radius of the event horizon of a spinning (Kerr) black hole, call `kerr::horizon_radius_rg` with the dimensionless spin. The result is the outer horizon radius in units of the gravitational radius `G M / c^2`.

## Rust

```rust
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1
    let radius = kerr::horizon_radius_rg(spin)?; // in G M / c^2
    println!("horizon radius: {radius:.4} rg");
    Ok(())
}
```

```text
horizon radius: 1.4359 rg
```

## Python

```python
import pyrmathblackhole as rb

print(f"horizon radius: {rb.kerr.horizon_radius_rg(0.9):.4f} rg")
```

The output is the same text.

## Inputs

| Name | Unit | Range | Outside the range |
| --- | --- | --- | --- |
| `spin` | none | -1 to 1 | error `OutOfRange(spin)` |

## Errors

- `OutOfRange`: the spin is outside -1 to 1, or is NaN. Clamp or correct the spin. A fitted spin of 1.02 is not a valid input.
- Python raises `rb.RicemathError`.

## Pitfalls

- The `_f32` form rounds to `f32`. Use the plain call to keep `f64` precision.
- The result is in `G M / c^2`, not in metres. Multiply by `kerr::gravitational_radius` to get metres.
- Spin 1 and spin -1 are valid. The result is 1 rg there, and the slope in spin is infinite (spec/functions/horizon_radius_rg.yaml).
- The spin is the dimensionless `a / M`, not an angular momentum.

## Related

- [kerr::horizon_radius_rg_u](numbers-with-an-uncertainty.md): the form with an uncertainty
- [ISCO radius and efficiency](isco-radius-and-efficiency-of-a-spinning-black-hole.md)
- [Gravitational radius of a mass](gravitational-radius-of-a-mass.md)
