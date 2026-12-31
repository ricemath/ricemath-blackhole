# ISCO radius and efficiency of a spinning black hole

To find the innermost stable circular orbit (ISCO) of a spinning black hole and the share of rest mass energy that a thin disc radiates, call `kerr::isco_radius_rg` and `kerr::isco_efficiency` with the spin. The radius is in `G M / c^2`. The efficiency has no unit.

## Rust

```rust
fn main() -> Result<(), Box<dyn core::error::Error>> {
    use ricemath_blackhole::kerr;

    let spin = 0.9; // no unit, from -1 to 1 (negative: retrograde orbit)
    let radius = kerr::isco_radius_rg(spin)?; // in G M / c^2
    let efficiency = kerr::isco_efficiency(spin)?; // no unit
    println!("isco radius: {radius:.4} rg");
    println!("efficiency: {efficiency:.4}");
    Ok(())
}
```

```text
isco radius: 2.3209 rg
efficiency: 0.1558
```

## Python

```python
import pyrmathblackhole as rb

spin = 0.9
print(f"isco radius: {rb.kerr.isco_radius_rg(spin):.4f} rg")
print(f"efficiency: {rb.kerr.isco_efficiency(spin):.4f}")
```

The output is the same text.

## Inputs

| Name | Unit | Range | Outside the range |
| --- | --- | --- | --- |
| `spin` | none | -1 to 1 | error `OutOfRange(spin)` |

## Errors

- `OutOfRange`: the spin is outside -1 to 1. Correct the spin.
- Python raises `rb.RicemathError`.

## Pitfalls

- The `_f32` form rounds to `f32`. Use the plain call to keep `f64` precision.
- A negative spin is a retrograde orbit. The radius is then larger than 6 rg.
- The efficiency does not count photons that the hole captures (spec/functions/isco_efficiency.yaml).
- The slope in spin is infinite at spin 1.
- The radius is in `G M / c^2`, not in metres.

## Related

- [Horizon radius](horizon-radius-of-a-spinning-black-hole.md)
- [Numbers with an uncertainty](numbers-with-an-uncertainty.md): `kerr::isco_radius_rg_u` and `kerr::isco_radius_rg_propagate`
