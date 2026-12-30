# Functions and types

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin (under construction)](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/pages/under-construction.md#kotlin) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP (under construction)](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/pages/under-construction.md#php) | [Swift (under construction)](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/pages/under-construction.md#swift) | [Visual Basic (under construction)](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/pages/under-construction.md#vb)

This page lists the types. Later tasks add the functions.
The types `Measured`, `Uncertain`, `Warning`, `WarningKind`, `Unavailable` and `Field` are the shared types of `ricemath-core` (`ricemath_core::measured`), the same in each ricemath library.
For a worked example of the types, see the guide [numbers with an uncertainty](../guide/numbers-with-an-uncertainty.md).

| Type | Use |
|---|---|
| `Measured<f64>` | a value with a standard deviation (`new`, `exact`, `value`, `std_dev`) |
| `Uncertain<f64>` | a result with its standard deviation and an optional `Warning` |
| `Warning`, `WarningKind` | `NearLimit` and `OutsideCalibration`, with the name of the input |
| `Unavailable`, `Field<T>` | one output that cannot be given, with the reason |
| `UncertainError` | the error of the forms with uncertainty |
| `Propagated<T, N>` | the output and the gradient of a `_propagate` form |
| `Budget<f64>` | inputs, settings, scatter and the total |
| `Error` | the plain error: `OutOfRange` and `NotFinite`, each with the argument name |
| `Settings`, `Constants` | see `settings.md` |

Helpers: `linear_from_log10` (value, lower and upper bound at one standard deviation), `log10_from_linear`.

## Module `exact`

`exact::fraction(num: i64, den: i64) -> Option<f64>` is the `f64` nearest to `num/den`. It gives `None` when `den`
is below 1, or when `num` or `den` is above 2^53 in size.

## Module `kerr`

Kerr black holes: circular orbits in the equatorial plane, in Boyer-Lindquist coordinates. `spin` is
`a = c J / (G M^2)` from -1 to 1. A positive spin is a prograde orbit and a negative spin is a retrograde orbit
around a hole with the spin `|a|`. A name with `_rg` is a radius in units of `G M / c^2`. `G M` is
`constants.solar_mass_parameter` times the mass in solar masses. Each function has the plain call, the forms
`_u` and `_propagate` (see `spec/uncertainty.md`), and `_with` when it uses a constant (the first, the
frequencies). The plain call comes first in each example. An invalid argument gives `Error::OutOfRange` that
names the argument.

| Function | Result | Range |
|---|---|---|
| `gravitational_radius(mass_msun)` | `G M / c^2` in metres | mass above 0 |
| `horizon_radius_rg(spin)` | `1 + sqrt((1 - a)(1 + a))` | spin -1 to 1 |
| `isco_radius_rg(spin)` | innermost stable circular orbit | spin -1 to 1 |
| `photon_orbit_radius_rg(spin)` | circular photon orbit | spin -1 to 1 |
| `orbit_specific_energy(spin, radius_rg)` | energy per unit of rest-mass energy (above 1 is unbound) | radius above the photon orbit |
| `isco_efficiency(spin)` | radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included | spin -1 to 1 |
| `orbital_frequency_hz(mass_msun, spin, radius_rg)` | frequency for a distant observer, in hertz | radius above the photon orbit |
| `radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg)` | radial epicyclic frequency; 0 at the ISCO | radius at or above the ISCO |
| `vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg)` | vertical epicyclic frequency | radius above the photon orbit |
| `spin_from_isco_efficiency(efficiency)` | inverse of `isco_efficiency`, closed form | `1 - sqrt(25/27)` to `1 - sqrt(1/3)` |

The nodal (Lense-Thirring) precession frequency is `orbital_frequency_hz - vertical_epicyclic_frequency_hz`.
The periastron precession frequency is `orbital_frequency_hz - radial_epicyclic_frequency_hz`.

```rust
use ricemath_blackhole::kerr;
let r_isco = kerr::isco_radius_rg(0.0).unwrap(); // 6
let f = kerr::orbital_frequency_hz(10.0, 0.0, r_isco).unwrap(); // about 220 Hz for 10 solar masses
let eta = kerr::isco_efficiency(0.0).unwrap(); // 1 - sqrt(8/9)
assert!((r_isco - 6.0).abs() < 1e-12 && f > 200.0 && eta > 0.05);
```

Where a derivative is infinite (the horizon at spin 1 and -1; the ISCO, photon orbit and efficiency at spin 1; the
radial epicyclic frequency at the ISCO) the `_u` and `_propagate` forms give `UncertainError::Unavailable` when the
input has a standard deviation above 0. For an exact input the gradient entry is 0.

## Module `accretion`

Eddington limit, thin disc, disc time scales, Toomre parameter, Bondi and Bondi-Hoyle-Lyttleton rates. `G M` is
`constants.solar_mass_parameter` times the mass in solar masses. A rate in solar masses for each year uses the
Julian year. Densities are in kg/m^3 and speeds in m/s. A radius named `_rg` is in units of `G M / c^2`. Each
function has the plain call, `_u` and `_propagate`; `_with` exists for all but `bondi_eigenvalue`, which uses no
setting. An invalid argument gives `Error::OutOfRange` that names the argument.

| Function | Result | Range |
|---|---|---|
| `eddington_luminosity_erg_s(mass_msun)` | `4 pi G M m_p c mu_e / sigma_T` in erg/s | mass above 0 |
| `eddington_accretion_rate_msun_yr(mass_msun)` | Eddington luminosity over `eddington_rate_efficiency c^2` | mass above 0 |
| `thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)` | energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction | rate 0 or more, inner radius 1 or more, radius at least the inner radius |
| `thin_disc_temperature(...)` | effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0 | as the flux |
| `disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio)` | `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time | alpha and aspect ratio above 0, at most 1 |
| `toomre_q_gas(sound_speed, epicyclic_frequency, surface_density)` | `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances | each above 0 |
| `bondi_radius(mass_msun, sound_speed)` | `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives | both above 0 |
| `bondi_eigenvalue(adiabatic_index)` | factor lambda of the largest steady spherical inflow | 1 to 5/3 |
| `bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index)` | `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole | as above |
| `bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed)` | `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue | speed 0 or more |

The inner radius of the disc is usually the innermost stable orbit (`kerr::isco_radius_rg`).

```rust
use ricemath_blackhole::{accretion, kerr};
let r_in = kerr::isco_radius_rg(0.0).unwrap(); // 6
let t = accretion::thin_disc_temperature(10.0, 1.0e-8, 1.5 * r_in, r_in).unwrap(); // kelvin
let lambda = accretion::bondi_eigenvalue(1.5).unwrap(); // 1/2
assert!(t > 1.0e6 && (lambda - 0.5).abs() < 1e-12);
```

Where a derivative is not finite (the temperature at the inner radius and at a rate of 0; the eigenvalue and the Bondi
rate at the index 5/3) the `_u` and `_propagate` forms give `UncertainError::Unavailable` when the input has a
standard deviation above 0.

## Module `winds` and `subgrid`

`sigma` is the one-dimensional velocity dispersion of an isothermal sphere, in km/s. Each function has `name`,
`name_with` (settings of the caller), `name_u` and `name_propagate`, except `rotation_limited_accretion_factor`
(no setting, so no `_with`). The functions a to c and e, f were derived from their definitions (`read: none`, `locator: missing`); d, g and h use the calibration sets read in the papers (`docs/pages/calibrations.md`).

| Function | Result | Range |
|---|---|---|
| `winds::momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction)` | `f_g kappa sigma^4 / (pi G^2)` in solar masses, `kappa = sigma_T / (m_p mu_e)` | sigma above 0; gas fraction above 0, at most 1 |
| `winds::energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)` | `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, `eta` = `radiative_efficiency`, `q = f_c / f_g` | each above 0 |
| `winds::energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)` | the shell speed times `(gamma + 1) / 2`, in km/s; the index has no default, 5/3 is a monatomic gas | as above; index 1 to 5/3 |
| `subgrid::capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor)` | the smaller of `boost_factor` times the Bondi-Hoyle-Lyttleton rate and the Eddington accretion rate, in solar masses for each year; density in kg/m^3, speeds in m/s | each above 0; `relative_speed` 0 or larger |
| `subgrid::density_boost_factor(hydrogen_density_cm3)` | 1 at and below the threshold `n*`, else `(n / n*)^slope`, with the set `density_boost` (default `bs09_boost`); continuous at `n*`, derivative not (seam) | density above 0, in hydrogen atoms for each cm^3 |
| `subgrid::thermal_feedback_power_erg_s(accretion_rate_msun_yr)` | `eps_f eps_r Mdot c^2` in erg/s, set `thermal_feedback` (default `bs09_feedback`); `Mdot` is the flow to the hole before the radiated part is taken off | rate 0 or larger, in solar masses for each year |
| `subgrid::black_hole_growth_rate_msun_yr(accretion_rate_msun_yr)` | `(1 - eps_r) Mdot` in solar masses for each year, `eps_r` of the set `thermal_feedback` | rate 0 or larger |
| `subgrid::rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter)` | `min(1, (c_s / V_phi)^3 / C_visc)`; `C_visc` has no default (record `eagle_parameters` lists the values of three simulations) | each above 0 |

```rust
let v = ricemath_blackhole::winds::energy_driven_shell_speed_km_s(200.0, 1.0, 1.0).unwrap();
let f = ricemath_blackhole::subgrid::rotation_limited_accretion_factor(1.0e6, 1.0e3, 1.0).unwrap();
let b = ricemath_blackhole::subgrid::density_boost_factor(1.0).unwrap(); // 100
let p = ricemath_blackhole::subgrid::thermal_feedback_power_erg_s(1.0).unwrap(); // erg/s
let g = ricemath_blackhole::subgrid::black_hole_growth_rate_msun_yr(2.0).unwrap(); // 1.8
```

The change to the cap and the change to 1 are seams. Within 2 standard deviations of a seam the `_u` and
`_propagate` forms give the larger standard deviation of the two sides and a `near_limit` warning.

The three functions d, g and h have `name`, `name_with`, `name_u` and `name_propagate`. The boost has a seam at `n*`: the `_u` form gives the larger standard deviation of the two sides and `near_limit` within 2 standard deviations.

## Module `tde`

`M` is the black hole; `m` and `R` are the star. The star arguments are `mass_msun, star_mass_msun,
star_radius_rsun` (solar masses, solar masses, solar radii). Each function has `name`, `name_with`, `name_u` and
`name_propagate`. All results are estimates of order unity; the settings `tidal_radius_structure_factor` (`eta`) and
`debris_energy_spread_factor` (`k`) hold the structure of the star. Functions f to j have no meaning when the black hole
swallows the star whole; they do not compare `M` with the Hills mass. Functions b, f, g, i and j are derived from their
definitions (`read: none`, `locator: missing`).

| Function | Result | Range |
|---|---|---|
| `tde::tidal_radius(star arguments)` | `R (eta^2 M / m)^(1/3)` in metres | each above 0 |
| `tde::tidal_radius_rg(star arguments)` | `r_t c^2 / (G M)` | each above 0 |
| `tde::penetration_factor(star arguments, pericentre_radius)` | `r_t / r_p`, `r_p` in metres; some papers (for example Lodato, King and Pringle 2009) use the inverse ratio | each above 0 |
| `tde::hills_mass_msun(star_mass_msun, star_radius_rsun)` | the black hole mass at which `r_t = x G M / c^2`, `x` = `hills_critical_radius_rg`, in solar masses; a Newtonian estimate with no spin | each above 0 |
| `tde::debris_energy_spread(star arguments)` | `k G M R / r_t^2` in J/kg; it does not depend on the penetration factor | each above 0 |
| `tde::fallback_time_yr(star arguments)` | `2 pi G M / (2 d_eps)^(3/2)` in years | each above 0 |
| `tde::peak_fallback_rate_msun_yr(star arguments)` | `(n - 1) w m / t_fb` in solar masses for each year | each above 0 |
| `tde::fallback_rate_msun_yr(time_yr, star arguments)` | the peak times `(t / t_fb)^(-n)`; 0 before `t_fb` | each above 0 |
| `tde::peak_fallback_eddington_ratio(star arguments)` | the peak over `L_Edd / (q c^2)` | each above 0 |
| `tde::super_eddington_end_time_yr(star arguments)` | `t_fb` times the ratio to the power `1/n`, in years | each above 0; ratio of the peak at least 1, else `OutOfRange(mass_msun)` |

```rust
let rt = ricemath_blackhole::tde::tidal_radius(1.0e6, 1.0, 1.0).unwrap(); // metres
let t = ricemath_blackhole::tde::fallback_time_yr(1.0e6, 1.0, 1.0).unwrap(); // about 0.11 yr
let r = ricemath_blackhole::tde::peak_fallback_eddington_ratio(1.0e6, 1.0, 1.0).unwrap(); // about 133
let h = ricemath_blackhole::tde::hills_mass_msun(1.0, 1.0).unwrap(); // about 1e8
```

In the `_u` and `_propagate` forms of `fallback_rate_msun_yr`, `t = t_fb` is a seam (the rate jumps from 0 to the peak).
Within 2 standard deviations of it the result is `Unavailable`, unless the jump is at most 1 % of the standard
deviation (then the larger standard deviation and `near_limit`).

## Module `binary`

`G` times a mass in solar masses is `constants.solar_mass_parameter` times that mass. `a` is the semi-major axis of the
relative orbit (for a circular orbit the distance between the two bodies). Each function has `_u` and `_propagate`;
`merger_time_yr` and `stellar_hardening_time_yr` have `_with` (they use settings), and the others take no `settings`.

| Function | Result | Range and errors |
|---|---|---|
| `binary::chirp_mass_msun(mass1_msun, mass2_msun)` | `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses; a detector measures this times `(1 + z)` | each mass above 0, else `OutOfRange` |
| `binary::eccentricity_enhancement(eccentricity)` | `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)`, the orbit average of the radiated power per power of the circular orbit with the same `a`; `da/dt = -(64/5) G^3 m1 m2 M F / (c^5 a^3)` | `0 <= e < 1`, else `OutOfRange(eccentricity)` |
| `binary::merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)` | `T = T_c (1 + sum of three terms c e^n) (1 - e^2)^(7/2)` in years, `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`; at `e = 0` it is `T_c` and does not use the set | masses and `a` above 0, `0 <= e < 1`; warning `outside_calibration` above `e = 0.99999` |
| `binary::stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)` | `a / abs(da/dt) = sigma / (G rho H a)` in years, `H` defined by `d(1/a)/dt = G rho H / sigma`, no default for `H` | each above 0 |

The fit of `merger_time_yr` has a fit error below 3 % and no scatter (the scatter is 0). The decay time scale
`a / abs(da/dt)` of a circular orbit has the factor `5/64` in place of `5/256`, so it is `4 T_c`; it is not the time to
the merger.

```rust
let t = ricemath_blackhole::binary::merger_time_yr(1.0e8, 1.0e8, 0.01, 0.0).unwrap(); // about 2.91e6 yr
let t8 = ricemath_blackhole::binary::merger_time_yr(1.0e8, 1.0e8, 0.01, 0.8).unwrap();
let mc = ricemath_blackhole::binary::chirp_mass_msun(1.0e8, 1.0e8).unwrap(); // about 8.7e7
let f = ricemath_blackhole::binary::eccentricity_enhancement(0.5).unwrap(); // about 4.88
let h = ricemath_blackhole::binary::stellar_hardening_time_yr(1.0, 1.0e5, 200.0, 16.0).unwrap();
```

## Module `gw`

| Function | Result | Range and errors |
|---|---|---|
| `gw::gw_frequency_hz(orbital_period_yr, redshift)` | `2 / (P (1 + z))` in hertz, the second harmonic; `P` in the frame of the source | period above 0, redshift at least 0 |
| `gw::strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc)` | `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)`, each polarisation of a circular binary seen face-on | each above 0 |
| `gw::background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)` | `h_c = A (f / f_ref)^alpha` | frequencies and amplitude above 0, exponent any finite number |
| `gw::hellings_downs(separation_rad)` | `1/2 - x/4 + (3/2) x ln(x)`, `x = sin^2(angle / 2)` | angle from 0 to pi |

With the inclination `i` the amplitudes are `h0 (1 + cos^2 i) / 2` and `h0 cos i`; the root mean square over time and
direction, with the squares of the two polarisations added, is `sqrt(2/5) h0`. Use either the redshifted chirp mass, the
observed frequency and the luminosity distance, or the chirp mass and the frequency in the frame of the source and the
transverse comoving distance (the two agree when the luminosity distance is `(1 + z)` times the comoving distance).
`alpha = -2/3` is the value for circular binaries that lose energy only by gravitational waves; the reference frequency
1 / year is `1.0 / constants.julian_year`; no amplitude of a paper is a default. `hellings_downs` is 1/2 for two different
pulsars in the same direction; a pulsar with itself has 1, because its own term adds 1/2; some texts use a curve that is a
constant times this one. Its derivative is 0 at angle 0 and at pi.

```rust
let f = ricemath_blackhole::gw::gw_frequency_hz(1.0, 0.0).unwrap(); // 2 / year
let h = ricemath_blackhole::gw::strain_amplitude_face_on(1.0e9, 1.0e-8, 100.0).unwrap();
let hc = ricemath_blackhole::gw::background_characteristic_strain(1.0e-8, 1.0e-15, 3.0e-8, -2.0 / 3.0).unwrap();
let g = ricemath_blackhole::gw::hellings_downs(1.0).unwrap(); // about -0.064
```

## Module `remnant`

Symbols: `q = m2 / m1` is above 0 and at most 1 (body 1 is the heavier one), `nu = q / (1 + q)^2`, `L` is the
direction of the orbital angular momentum. Spins are dimensionless. `spin1_parallel` and `spin2_parallel` are the
components along `L` (-1 to 1); `spin1` and `spin2` are lengths (0 to 1); `tilt1_rad` and `tilt2_rad` are the angles
between a spin and `L` (0 to pi); `delta_phi_rad` is the angle between the projections of the two spins on the
orbital plane. The angles are those near the merger (a separation of about 10 G M / c^2 or less): the spins precess
before that.

| Function | Result | Range and errors |
|---|---|---|
| `remnant::final_spin_aligned(q, spin1_parallel, spin2_parallel)` | the final spin with a sign (negative: opposite to `L`); `at = (chi1 + q^2 chi2) / (1 + q^2)`; 1 with its sign when the formula gives a length above 1 | `q` in (0, 1], spins -1 to 1 |
| `remnant::final_spin(q, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad)` | the length of `chit + nu l L`, at most 1 | spins 0 to 1, tilts 0 to pi, `delta_phi_rad` any finite number |
| `remnant::final_mass_fraction(q, spin1_parallel, spin2_parallel)` | `M_f / (m1 + m2) = 1 - E_rad / M`; here `at` has the denominator `(1 + q)^2` | as `final_spin_aligned` |
| `remnant::recoil_speed_km_s(q, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad)` | the recoil speed in km/s; `phase_rad` is the angle `Theta` of the paper: it is not known for a real merger, so the user draws it (the paper takes it uniform from 0 to pi); pi/2 removes the part along `L` | as `final_spin`; `phase_rad` any finite number |
| `remnant::qnm_frequency_hz(mode, mass_final_msun, spin_final)` | `f = F c^3 / (2 pi G M_f)` in hertz, `F = f1 + f2 (1 - j)^f3` | mass above 0, `0 <= spin_final < 1`; warning `outside_calibration` above 0.99 |
| `remnant::qnm_quality_factor(mode, spin_final)` | `Q = q1 + q2 (1 - j)^q3`; the damping time of the amplitude is `Q / (pi f)` | `0 <= spin_final < 1`; no `_with` form (no constant) |

The mass and the frequency of the quasinormal mode are those in the frame of the hole: for a source at redshift `z`
give the mass times `(1 + z)`. `mode` is a reference to a `QuasinormalMode`; `&settings.quasinormal_mode` is the default
mode. Each function except `qnm_quality_factor` has `_with(settings, ...)`; all have `_u` and `_propagate`. The
derivatives are exact. A formula that gives a spin above 1 gives 1; near that cut the uncertain forms use the larger
standard deviation with the warning `near_limit`. At a point where a vector of the recoil formula has length 0, an
input that does not move it has the derivative 0 and an input that moves it has none (`Unavailable` when its standard
deviation is above 0).

```rust
use ricemath_blackhole::{remnant, Settings};
let a = remnant::final_spin_aligned(1.0, 0.0, 0.0).unwrap(); // about 0.686
let m = remnant::final_mass_fraction(1.0, 0.0, 0.0).unwrap(); // about 0.9517
let v = remnant::recoil_speed_km_s(0.36, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0).unwrap(); // about 175 km/s
let f = remnant::qnm_frequency_hz(&Settings::DEFAULT.quasinormal_mode, 10.0, 0.0).unwrap(); // about 1190 Hz
```

## Module `orbit`

A light body (a star) on a Kepler orbit around a black hole at rest with mass `M`. `G M` is `constants.solar_mass_parameter`
times `mass_msun`; lengths in au use `constants.astronomical_unit`. Orbit elements: `a` semi-major axis, `e` eccentricity,
`i` inclination (0 to pi), `node` position angle of the ascending node (north through east), `w` argument of the
pericentre, `E` eccentric anomaly, `f` true anomaly, `r = a (1 - e cos E)`, `u = w + f`. The coordinate `z` is positive
away from the observer; the ascending node is where the star moves away from the observer. Some papers define the node
or the sign of `z` in the other way: compare the definitions before you use values of another source. Each function has
`_u` and `_propagate`; the functions that use a constant of the settings have `_with` (`orbital_period_yr`,
`radial_velocity_km_s`, `schwarzschild_precession_rad`, `relativistic_redshift`, `roemer_delay_s`, `shapiro_delay_s`).
The module has no setting of its own.

| Function | Result | Range and errors |
|---|---|---|
| `orbit::orbital_period_yr(mass_msun, semi_major_axis_au)` | `2 pi sqrt(a^3 / (G M))` in years; `M` is the sum of both masses when the second body is not light | both above 0 |
| `orbit::eccentric_anomaly_rad(mean_anomaly_rad, eccentricity)` | the solution `E` of `E - e sin E = m`; `E - m` is periodic in `m` | `m` finite, `0 <= e < 1` |
| `orbit::true_anomaly_rad(eccentric_anomaly_rad, eccentricity)` | `f`, in the same turn as `E` | `E` finite, `0 <= e < 1` |
| `orbit::sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)` | north offset in arcseconds | `a` above 0, `0 <= e < 1`, `0 <= i <= pi`, other angles finite |
| `orbit::sky_offset_east_arcsec(...)` | east offset (right ascension times cos(declination)), same arguments | same |
| `orbit::radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` | `dz/dt = K (cos(w + f) + e cos w)` in km/s, positive away from the observer; Newtonian, no light travel time | see the module text |
| `orbit::schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity)` | `6 pi G M / (c^2 a (1 - e^2))` radians per orbit, first post-Newtonian order, no spin | mass, `a` above 0, `0 <= e < 1` |
| `orbit::relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)` | `(G M / c^2) (2/r - 1/(2a))`, no dimension, always positive; `c` times it is added to the radial velocity | as above, `E` finite |
| `orbit::roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` | `z / c` in seconds at emission; positive when the star is farther away than the hole | see the module text |
| `orbit::shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` | `-(2 G M / c^3) ln((r - z) / a)` in seconds, relative to a point with `r - z = a`; it can be negative; first order | `NotFinite` when `r - z` is 0 or less |

```rust
use ricemath_blackhole::orbit;
let ea = orbit::eccentric_anomaly_rad(1.0, 0.5).unwrap();
let p = orbit::orbital_period_yr(4.0e6, 1000.0).unwrap(); // about 15.8 yr
let dw = orbit::schwarzschild_precession_rad(4.0e6, 1000.0, 0.5).unwrap(); // about 6e-4 rad per orbit
```

## Batch calls

A batch call takes one slice for each input and writes into a result slice of the caller. Each element has the bits of the plain function. A wrong length gives `BatchError::Length` and writes nothing. An invalid element gets NaN and the call returns `BatchError::Element` with the first such index and the error of the plain function. `batch::batch_kernel()` returns `"scalar"`.

| Call | Plain function |
|---|---|
| `batch::horizon_radius_rg_batch` | `horizon_radius_rg` on each element |
| `batch::isco_radius_rg_batch` | `isco_radius_rg` on each element |
| `batch::photon_orbit_radius_rg_batch` | `photon_orbit_radius_rg` on each element |
| `batch::isco_efficiency_batch` | `isco_efficiency` on each element |
| `batch::orbital_frequency_hz_batch` | `orbital_frequency_hz_with` on each element |
| `batch::gw_frequency_hz_batch` | `gw_frequency_hz_with` on each element |
| `batch::strain_amplitude_face_on_batch` | `strain_amplitude_face_on_with` on each element |

```rust
use ricemath_blackhole::batch::horizon_radius_rg_batch;
let mut out = [0.0; 2];
horizon_radius_rg_batch(&[0.0, 1.0], &mut out).unwrap(); // [2.0, 1.0]
```

The COBOL package (`cobol/README.md`) lists each function of this page with its inputs, units and forms; `tools/gen_cobol.py` writes that list from this page and from the C header.

## Excel (Office.js)

Each function of this page is in `excel/` as `RICEMATH.BLACKHOLE.<MODULE>_<FUNCTION>` in capital letters, for example `KERR_ISCO_RADIUS_RG`. The form with standard deviations ends with `_U`. The list is in `excel/README.md`.

The C# assembly has the same functions: each C# method has the name of the function in Pascal case (`kerr::isco_radius_rg` is `Blackhole.KerrIscoRadiusRg`). `csharp/README.md` lists each method with its inputs and units.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## Perl

The Perl package `Math::RiceMath::Blackhole` has one function for each function on this page, with the same
name (`<module>_<function>`). Give `std_dev` in the options to get an uncertain result. See `perl/README.md`.

## MATLAB and GNU Octave

Each function above is `ricemath.blackhole.<module>_<function>` in `matlab/`, with the inputs, units and results of this page. See `matlab/README.md`.

## Excel

Each function of this page is a worksheet function of the Excel add-in `excel-xll/`: `BLACKHOLE_` and the name in capitals, with the forms `_U` and `_PROPAGATE`. See `excel-xll/README.md`.

## Java form

The Java package has a static method `Blackhole.<module>_<function>` for each function, and the methods `_u` and `_propagate` for the forms with an uncertainty (see `java/README.md`).

## Ada form

The Ada library has a function `<Module>_<Function>` in the package `Ricemath_Blackhole.<Module>` for each function on this page, and a form `_With` that takes `Settings_Type`. The forms `_u` and `_propagate` are not in Ada: the page `ada/README.md` shows how to give an uncertainty and names each function that has no Ada form.

## Go

The Go package has one function for each function on this page, in PascalCase, with the forms `Name`, `NameU` and `NamePropagate`. `go/README.md` lists each function with its inputs and units.

<!-- bibliography:begin -->

## Sources of the functions

Sources: for each function, where its method comes from and how it works inside (generated).

- `ConfigErrorKind::text`. Sources: definition. Method: [config.md](../methods/config.md#configerrorkindtext).
- `Constants::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#constantsby_key).
- `Constants::solar_mass`. Sources: definition. Method: [settings.md](../methods/settings.md#constantssolar_mass).
- `DensityBoost::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#densityboostby_key).
- `EccentricMergerTime::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#eccentricmergertimeby_key).
- `QuasinormalMode::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#quasinormalmodeby_key).
- `RadiatedEnergy::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#radiatedenergyby_key).
- `Recoil::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#recoilby_key).
- `RemnantSpin::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#remnantspinby_key).
- `Settings::apply_env_text`. Sources: definition. Method: [config.md](../methods/config.md#settingsapply_env_text).
- `Settings::apply_env_var`. Sources: definition. Method: [config.md](../methods/config.md#settingsapply_env_var).
- `Settings::apply_yaml`. Sources: definition. Method: [config.md](../methods/config.md#settingsapply_yaml).
- `Settings::fingerprint`. Sources: definition. Method: [config.md](../methods/config.md#settingsfingerprint).
- `Settings::from_yaml`. Sources: definition. Method: [config.md](../methods/config.md#settingsfrom_yaml).
- `Settings::get`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsget).
- `Settings::info`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsinfo).
- `Settings::set`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsset).
- `Settings::set_fraction`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsset_fraction).
- `Settings::set_named`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsset_named).
- `Settings::validate`. Sources: definition. Method: [settings.md](../methods/settings.md#settingsvalidate).
- `Settings::yaml`. Sources: definition. Method: [config.md](../methods/config.md#settingsyaml).
- `ThermalFeedback::by_key`. Sources: definition. Method: [settings.md](../methods/settings.md#thermalfeedbackby_key).
- `background_characteristic_strain`. Sources: definition. Method: [gw.md](../methods/gw.md#background_characteristic_strain).
- `background_characteristic_strain_propagate`. Sources: same as `background_characteristic_strain`.
- `background_characteristic_strain_u`. Sources: same as `background_characteristic_strain`.
- `batch_kernel`. Sources: definition. Method: [batch.md](../methods/batch.md#batch_kernel).
- `black_hole_growth_rate_msun_yr`. Sources: published; Booth and Schaye 2009, Eq. 1 and growth rule; formula; read: direct. Method: [subgrid.md](../methods/subgrid.md#black_hole_growth_rate_msun_yr).
- `black_hole_growth_rate_msun_yr_propagate`. Sources: same as `black_hole_growth_rate_msun_yr`.
- `black_hole_growth_rate_msun_yr_u`. Sources: same as `black_hole_growth_rate_msun_yr`.
- `black_hole_growth_rate_msun_yr_with`. Sources: same as `black_hole_growth_rate_msun_yr`.
- `bondi_accretion_rate_msun_yr`. Sources: derived. Method: [accretion.md](../methods/accretion.md#bondi_accretion_rate_msun_yr).
- `bondi_accretion_rate_msun_yr_propagate`. Sources: same as `bondi_accretion_rate_msun_yr`.
- `bondi_accretion_rate_msun_yr_u`. Sources: same as `bondi_accretion_rate_msun_yr`.
- `bondi_accretion_rate_msun_yr_with`. Sources: same as `bondi_accretion_rate_msun_yr`.
- `bondi_eigenvalue`. Sources: derived. Method: [accretion.md](../methods/accretion.md#bondi_eigenvalue).
- `bondi_eigenvalue_propagate`. Sources: same as `bondi_eigenvalue`.
- `bondi_eigenvalue_u`. Sources: same as `bondi_eigenvalue`.
- `bondi_hoyle_lyttleton_rate_msun_yr`. Sources: published; Edgar 2004, Eq. (31), p. 9 of the arXiv PDF; formula; read: direct. Method: [accretion.md](../methods/accretion.md#bondi_hoyle_lyttleton_rate_msun_yr).
- `bondi_hoyle_lyttleton_rate_msun_yr_propagate`. Sources: same as `bondi_hoyle_lyttleton_rate_msun_yr`.
- `bondi_hoyle_lyttleton_rate_msun_yr_u`. Sources: same as `bondi_hoyle_lyttleton_rate_msun_yr`.
- `bondi_hoyle_lyttleton_rate_msun_yr_with`. Sources: same as `bondi_hoyle_lyttleton_rate_msun_yr`.
- `bondi_radius`. Sources: published; Edgar 2004, Eq. (30), p. 9 of the arXiv PDF; formula; read: direct. Method: [accretion.md](../methods/accretion.md#bondi_radius).
- `bondi_radius_propagate`. Sources: same as `bondi_radius`.
- `bondi_radius_u`. Sources: same as `bondi_radius`.
- `bondi_radius_with`. Sources: same as `bondi_radius`.
- `capped_bondi_rate_msun_yr`. Sources: published; Booth and Schaye 2009, Eq. (1), p. 4, and Eq. (5) with the sentence before it, p. 6 of the arXiv PDF; formula; read: direct. Method: [subgrid.md](../methods/subgrid.md#capped_bondi_rate_msun_yr).
- `capped_bondi_rate_msun_yr_propagate`. Sources: same as `capped_bondi_rate_msun_yr`.
- `capped_bondi_rate_msun_yr_u`. Sources: same as `capped_bondi_rate_msun_yr`.
- `capped_bondi_rate_msun_yr_with`. Sources: same as `capped_bondi_rate_msun_yr`.
- `chirp_mass_msun`. Sources: definition. Method: [binary.md](../methods/binary.md#chirp_mass_msun).
- `chirp_mass_msun_propagate`. Sources: same as `chirp_mass_msun`.
- `chirp_mass_msun_u`. Sources: same as `chirp_mass_msun`.
- `debris_energy_spread`. Sources: published; Stone and Metzger 2015, Eq. (22), p. 6 of the arXiv PDF; formula; read: direct. Method: [tde.md](../methods/tde.md#debris_energy_spread).
- `debris_energy_spread_propagate`. Sources: same as `debris_energy_spread`.
- `debris_energy_spread_u`. Sources: same as `debris_energy_spread`.
- `debris_energy_spread_with`. Sources: same as `debris_energy_spread`.
- `density_boost_factor`. Sources: published; Booth and Schaye 2009, Eq. 4; formula; read: direct; Dubois et al. 2012, Section 2.1.2; formula; read: direct. Method: [subgrid.md](../methods/subgrid.md#density_boost_factor).
- `density_boost_factor_propagate`. Sources: same as `density_boost_factor`.
- `density_boost_factor_u`. Sources: same as `density_boost_factor`.
- `density_boost_factor_with`. Sources: same as `density_boost_factor`.
- `disc_viscous_time_yr`. Sources: derived. Method: [accretion.md](../methods/accretion.md#disc_viscous_time_yr).
- `disc_viscous_time_yr_propagate`. Sources: same as `disc_viscous_time_yr`.
- `disc_viscous_time_yr_u`. Sources: same as `disc_viscous_time_yr`.
- `disc_viscous_time_yr_with`. Sources: same as `disc_viscous_time_yr`.
- `eccentric_anomaly_rad`. Sources: definition. Method: [orbit.md](../methods/orbit.md#eccentric_anomaly_rad).
- `eccentric_anomaly_rad_propagate`. Sources: same as `eccentric_anomaly_rad`.
- `eccentric_anomaly_rad_u`. Sources: same as `eccentric_anomaly_rad`.
- `eccentricity_enhancement`. Sources: published; Enoki and Nagashima 2007, Eq. (2.3), p. 3 of the arXiv PDF; formula; read: direct. Method: [binary.md](../methods/binary.md#eccentricity_enhancement).
- `eccentricity_enhancement_propagate`. Sources: same as `eccentricity_enhancement`.
- `eccentricity_enhancement_u`. Sources: same as `eccentricity_enhancement`.
- `eddington_accretion_rate_msun_yr`. Sources: derived; Yuan and Narayan 2014, missing; see-also; read: none. Method: [accretion.md](../methods/accretion.md#eddington_accretion_rate_msun_yr).
- `eddington_accretion_rate_msun_yr_propagate`. Sources: same as `eddington_accretion_rate_msun_yr`.
- `eddington_accretion_rate_msun_yr_u`. Sources: same as `eddington_accretion_rate_msun_yr`.
- `eddington_accretion_rate_msun_yr_with`. Sources: same as `eddington_accretion_rate_msun_yr`.
- `eddington_luminosity_erg_s`. Sources: derived. Method: [accretion.md](../methods/accretion.md#eddington_luminosity_erg_s).
- `eddington_luminosity_erg_s_propagate`. Sources: same as `eddington_luminosity_erg_s`.
- `eddington_luminosity_erg_s_u`. Sources: same as `eddington_luminosity_erg_s`.
- `eddington_luminosity_erg_s_with`. Sources: same as `eddington_luminosity_erg_s`.
- `energy_driven_outflow_speed_km_s`. Sources: derived; King and Pounds 2015, missing; see-also; read: none; Zubovas and King 2012, missing; see-also; read: none. Method: [winds.md](../methods/winds.md#energy_driven_outflow_speed_km_s).
- `energy_driven_outflow_speed_km_s_propagate`. Sources: same as `energy_driven_outflow_speed_km_s`.
- `energy_driven_outflow_speed_km_s_u`. Sources: same as `energy_driven_outflow_speed_km_s`.
- `energy_driven_outflow_speed_km_s_with`. Sources: same as `energy_driven_outflow_speed_km_s`.
- `energy_driven_shell_speed_km_s`. Sources: published; Zubovas and King 2012, Eq. (6), p. 3 of the arXiv PDF; formula; read: direct. Method: [winds.md](../methods/winds.md#energy_driven_shell_speed_km_s).
- `energy_driven_shell_speed_km_s_propagate`. Sources: same as `energy_driven_shell_speed_km_s`.
- `energy_driven_shell_speed_km_s_u`. Sources: same as `energy_driven_shell_speed_km_s`.
- `energy_driven_shell_speed_km_s_with`. Sources: same as `energy_driven_shell_speed_km_s`.
- `fallback_rate_msun_yr`. Sources: published; Lodato et al. 2009, Abstract and introduction, p. 1 of the arXiv PDF; formula; read: direct. Method: [tde.md](../methods/tde.md#fallback_rate_msun_yr).
- `fallback_rate_msun_yr_propagate`. Sources: same as `fallback_rate_msun_yr`.
- `fallback_rate_msun_yr_u`. Sources: same as `fallback_rate_msun_yr`.
- `fallback_rate_msun_yr_with`. Sources: same as `fallback_rate_msun_yr`.
- `fallback_time_yr`. Sources: derived; Stone and Metzger 2015, missing; see-also; read: none. Method: [tde.md](../methods/tde.md#fallback_time_yr).
- `fallback_time_yr_propagate`. Sources: same as `fallback_time_yr`.
- `fallback_time_yr_u`. Sources: same as `fallback_time_yr`.
- `fallback_time_yr_with`. Sources: same as `fallback_time_yr`.
- `final_mass_fraction`. Sources: published; Barausse et al. 2012, Eqs. 13, 18; formula; read: direct. Method: [remnant.md](../methods/remnant.md#final_mass_fraction).
- `final_mass_fraction_propagate`. Sources: same as `final_mass_fraction`.
- `final_mass_fraction_u`. Sources: same as `final_mass_fraction`.
- `final_mass_fraction_with`. Sources: same as `final_mass_fraction`.
- `final_spin`. Sources: published; Gerosa and Kesden 2016, Eqs. 42, 43; formula; read: direct; Barausse and Rezzolla 2009, Eqs. 1-3; constants; read: direct. Method: [remnant.md](../methods/remnant.md#final_spin).
- `final_spin_aligned`. Sources: published; Barausse and Rezzolla 2009, Eqs. 1-3; formula; read: direct. Method: [remnant.md](../methods/remnant.md#final_spin_aligned).
- `final_spin_aligned_propagate`. Sources: same as `final_spin_aligned`.
- `final_spin_aligned_u`. Sources: same as `final_spin_aligned`.
- `final_spin_aligned_with`. Sources: same as `final_spin_aligned`.
- `final_spin_propagate`. Sources: same as `final_spin`.
- `final_spin_u`. Sources: same as `final_spin`.
- `final_spin_with`. Sources: same as `final_spin`.
- `force_scalar_kernel`. Sources: definition. Method: [batch.md](../methods/batch.md#force_scalar_kernel).
- `fraction`. Sources: definition. Method: [exact.md](../methods/exact.md#fraction).
- `gravitational_radius`. Sources: definition. Method: [kerr.md](../methods/kerr.md#gravitational_radius).
- `gravitational_radius_propagate`. Sources: same as `gravitational_radius`.
- `gravitational_radius_u`. Sources: same as `gravitational_radius`.
- `gravitational_radius_with`. Sources: same as `gravitational_radius`.
- `gw_frequency_hz`. Sources: definition. Method: [gw.md](../methods/gw.md#gw_frequency_hz).
- `gw_frequency_hz_batch`. Sources: same as `gw_frequency_hz`.
- `gw_frequency_hz_propagate`. Sources: same as `gw_frequency_hz`.
- `gw_frequency_hz_u`. Sources: same as `gw_frequency_hz`.
- `gw_frequency_hz_with`. Sources: same as `gw_frequency_hz`.
- `hellings_downs`. Sources: published; Romano and Allen 2024, Eq. (48), p. 18 of the arXiv PDF; formula; read: direct. Method: [gw.md](../methods/gw.md#hellings_downs).
- `hellings_downs_propagate`. Sources: same as `hellings_downs`.
- `hellings_downs_u`. Sources: same as `hellings_downs`.
- `hills_mass_msun`. Sources: published; Stone and Metzger 2015, Section 2.2, text before footnote 2, p. 3 of the arXiv PDF; formula; read: direct. Method: [tde.md](../methods/tde.md#hills_mass_msun).
- `hills_mass_msun_propagate`. Sources: same as `hills_mass_msun`.
- `hills_mass_msun_u`. Sources: same as `hills_mass_msun`.
- `hills_mass_msun_with`. Sources: same as `hills_mass_msun`.
- `horizon_radius_rg`. Sources: derived. Method: [kerr.md](../methods/kerr.md#horizon_radius_rg).
- `horizon_radius_rg_batch`. Sources: same as `horizon_radius_rg`.
- `horizon_radius_rg_propagate`. Sources: same as `horizon_radius_rg`.
- `horizon_radius_rg_u`. Sources: same as `horizon_radius_rg`.
- `isco_efficiency`. Sources: derived. Method: [kerr.md](../methods/kerr.md#isco_efficiency).
- `isco_efficiency_batch`. Sources: same as `isco_efficiency`.
- `isco_efficiency_propagate`. Sources: same as `isco_efficiency`.
- `isco_efficiency_u`. Sources: same as `isco_efficiency`.
- `isco_radius_rg`. Sources: published; Abramowicz and Fragile 2013, Eq. (32) and the line after Eq. (34), p. 16 of the arXiv PDF; formula; read: direct. Method: [kerr.md](../methods/kerr.md#isco_radius_rg).
- `isco_radius_rg_batch`. Sources: same as `isco_radius_rg`.
- `isco_radius_rg_propagate`. Sources: same as `isco_radius_rg`.
- `isco_radius_rg_u`. Sources: same as `isco_radius_rg`.
- `linear_from_log10`. Sources: definition. Method: [uncertain.md](../methods/uncertain.md#linear_from_log10).
- `log10_from_linear`. Sources: derived. Method: [uncertain.md](../methods/uncertain.md#log10_from_linear).
- `merger_time_yr`. Sources: published; Mandel 2021, Eq. 5; formula; read: direct. Method: [binary.md](../methods/binary.md#merger_time_yr).
- `merger_time_yr_propagate`. Sources: same as `merger_time_yr`.
- `merger_time_yr_u`. Sources: same as `merger_time_yr`.
- `merger_time_yr_with`. Sources: same as `merger_time_yr`.
- `momentum_driven_critical_mass_msun`. Sources: published; King and Pounds 2015, Eq. (39), p. 24 of the arXiv PDF; formula; read: direct. Method: [winds.md](../methods/winds.md#momentum_driven_critical_mass_msun).
- `momentum_driven_critical_mass_msun_propagate`. Sources: same as `momentum_driven_critical_mass_msun`.
- `momentum_driven_critical_mass_msun_u`. Sources: same as `momentum_driven_critical_mass_msun`.
- `momentum_driven_critical_mass_msun_with`. Sources: same as `momentum_driven_critical_mass_msun`.
- `named_set_value`. Sources: definition. Method: [settings.md](../methods/settings.md#named_set_value).
- `orbit_specific_energy`. Sources: derived. Method: [kerr.md](../methods/kerr.md#orbit_specific_energy).
- `orbit_specific_energy_propagate`. Sources: same as `orbit_specific_energy`.
- `orbit_specific_energy_u`. Sources: same as `orbit_specific_energy`.
- `orbital_frequency_hz`. Sources: published; Abramowicz and Fragile 2013, Eq. (36), p. 16 of the arXiv PDF; formula; read: direct. Method: [kerr.md](../methods/kerr.md#orbital_frequency_hz).
- `orbital_frequency_hz_batch`. Sources: same as `orbital_frequency_hz`.
- `orbital_frequency_hz_propagate`. Sources: same as `orbital_frequency_hz`.
- `orbital_frequency_hz_u`. Sources: same as `orbital_frequency_hz`.
- `orbital_frequency_hz_with`. Sources: same as `orbital_frequency_hz`.
- `orbital_period_yr`. Sources: derived. Method: [orbit.md](../methods/orbit.md#orbital_period_yr).
- `orbital_period_yr_propagate`. Sources: same as `orbital_period_yr`.
- `orbital_period_yr_u`. Sources: same as `orbital_period_yr`.
- `orbital_period_yr_with`. Sources: same as `orbital_period_yr`.
- `peak_fallback_eddington_ratio`. Sources: derived; Stone and Metzger 2015, missing; see-also; read: none. Method: [tde.md](../methods/tde.md#peak_fallback_eddington_ratio).
- `peak_fallback_eddington_ratio_propagate`. Sources: same as `peak_fallback_eddington_ratio`.
- `peak_fallback_eddington_ratio_u`. Sources: same as `peak_fallback_eddington_ratio`.
- `peak_fallback_eddington_ratio_with`. Sources: same as `peak_fallback_eddington_ratio`.
- `peak_fallback_rate_msun_yr`. Sources: derived. Method: [tde.md](../methods/tde.md#peak_fallback_rate_msun_yr).
- `peak_fallback_rate_msun_yr_propagate`. Sources: same as `peak_fallback_rate_msun_yr`.
- `peak_fallback_rate_msun_yr_u`. Sources: same as `peak_fallback_rate_msun_yr`.
- `peak_fallback_rate_msun_yr_with`. Sources: same as `peak_fallback_rate_msun_yr`.
- `penetration_factor`. Sources: published; Stone and Metzger 2015, Eq. (7) and the text after it, p. 3 of the arXiv PDF; formula; read: direct. Method: [tde.md](../methods/tde.md#penetration_factor).
- `penetration_factor_propagate`. Sources: same as `penetration_factor`.
- `penetration_factor_u`. Sources: same as `penetration_factor`.
- `penetration_factor_with`. Sources: same as `penetration_factor`.
- `photon_orbit_radius_rg`. Sources: published; Abramowicz and Fragile 2013, Eq. (30), p. 16 of the arXiv PDF; formula; read: direct. Method: [kerr.md](../methods/kerr.md#photon_orbit_radius_rg).
- `photon_orbit_radius_rg_batch`. Sources: same as `photon_orbit_radius_rg`.
- `photon_orbit_radius_rg_propagate`. Sources: same as `photon_orbit_radius_rg`.
- `photon_orbit_radius_rg_u`. Sources: same as `photon_orbit_radius_rg`.
- `qnm_frequency_hz`. Sources: published; Berti et al. 2006, Eq. E1; Tables VIII to X; formula; read: direct. Method: [remnant.md](../methods/remnant.md#qnm_frequency_hz).
- `qnm_frequency_hz_propagate`. Sources: same as `qnm_frequency_hz`.
- `qnm_frequency_hz_u`. Sources: same as `qnm_frequency_hz`.
- `qnm_frequency_hz_with`. Sources: same as `qnm_frequency_hz`.
- `qnm_quality_factor`. Sources: published; Berti et al. 2006, Eq. E2; Tables VIII to X; formula; read: direct. Method: [remnant.md](../methods/remnant.md#qnm_quality_factor).
- `qnm_quality_factor_propagate`. Sources: same as `qnm_quality_factor`.
- `qnm_quality_factor_u`. Sources: same as `qnm_quality_factor`.
- `radial_epicyclic_frequency_hz`. Sources: published; Abramowicz and Fragile 2013, Eq. (39), p. 16 of the arXiv PDF; formula; read: direct. Method: [kerr.md](../methods/kerr.md#radial_epicyclic_frequency_hz).
- `radial_epicyclic_frequency_hz_propagate`. Sources: same as `radial_epicyclic_frequency_hz`.
- `radial_epicyclic_frequency_hz_u`. Sources: same as `radial_epicyclic_frequency_hz`.
- `radial_epicyclic_frequency_hz_with`. Sources: same as `radial_epicyclic_frequency_hz`.
- `radial_velocity_km_s`. Sources: derived. Method: [orbit.md](../methods/orbit.md#radial_velocity_km_s).
- `radial_velocity_km_s_propagate`. Sources: same as `radial_velocity_km_s`.
- `radial_velocity_km_s_u`. Sources: same as `radial_velocity_km_s`.
- `radial_velocity_km_s_with`. Sources: same as `radial_velocity_km_s`.
- `recoil_speed_km_s`. Sources: published; Gerosa and Kesden 2016, Eqs. 44-47; formula; read: direct. Method: [remnant.md](../methods/remnant.md#recoil_speed_km_s).
- `recoil_speed_km_s_propagate`. Sources: same as `recoil_speed_km_s`.
- `recoil_speed_km_s_u`. Sources: same as `recoil_speed_km_s`.
- `recoil_speed_km_s_with`. Sources: same as `recoil_speed_km_s`.
- `relativistic_redshift`. Sources: derived. Method: [orbit.md](../methods/orbit.md#relativistic_redshift).
- `relativistic_redshift_propagate`. Sources: same as `relativistic_redshift`.
- `relativistic_redshift_u`. Sources: same as `relativistic_redshift`.
- `relativistic_redshift_with`. Sources: same as `relativistic_redshift`.
- `roemer_delay_s`. Sources: published; Stairs 2003, Eq. (8), p. 11 of the arXiv PDF; formula; read: direct. Method: [orbit.md](../methods/orbit.md#roemer_delay_s).
- `roemer_delay_s_propagate`. Sources: same as `roemer_delay_s`.
- `roemer_delay_s_u`. Sources: same as `roemer_delay_s`.
- `roemer_delay_s_with`. Sources: same as `roemer_delay_s`.
- `rotation_limited_accretion_factor`. Sources: published; Schaye et al. 2014, Section 4.6.2, Eq. (9), p. 15 of the arXiv PDF; formula; read: direct. Method: [subgrid.md](../methods/subgrid.md#rotation_limited_accretion_factor).
- `rotation_limited_accretion_factor_propagate`. Sources: same as `rotation_limited_accretion_factor`.
- `rotation_limited_accretion_factor_u`. Sources: same as `rotation_limited_accretion_factor`.
- `schwarzschild_precession_rad`. Sources: derived. Method: [orbit.md](../methods/orbit.md#schwarzschild_precession_rad).
- `schwarzschild_precession_rad_propagate`. Sources: same as `schwarzschild_precession_rad`.
- `schwarzschild_precession_rad_u`. Sources: same as `schwarzschild_precession_rad`.
- `schwarzschild_precession_rad_with`. Sources: same as `schwarzschild_precession_rad`.
- `shapiro_delay_s`. Sources: published; Stairs 2003, Eq. (10), p. 11 of the arXiv PDF; formula; read: direct. Method: [orbit.md](../methods/orbit.md#shapiro_delay_s).
- `shapiro_delay_s_propagate`. Sources: same as `shapiro_delay_s`.
- `shapiro_delay_s_u`. Sources: same as `shapiro_delay_s`.
- `shapiro_delay_s_with`. Sources: same as `shapiro_delay_s`.
- `sky_offset_east_arcsec`. Sources: derived. Method: [orbit.md](../methods/orbit.md#sky_offset_east_arcsec).
- `sky_offset_east_arcsec_propagate`. Sources: same as `sky_offset_east_arcsec`.
- `sky_offset_east_arcsec_u`. Sources: same as `sky_offset_east_arcsec`.
- `sky_offset_north_arcsec`. Sources: derived. Method: [orbit.md](../methods/orbit.md#sky_offset_north_arcsec).
- `sky_offset_north_arcsec_propagate`. Sources: same as `sky_offset_north_arcsec`.
- `sky_offset_north_arcsec_u`. Sources: same as `sky_offset_north_arcsec`.
- `spin_from_isco_efficiency`. Sources: derived. Method: [kerr.md](../methods/kerr.md#spin_from_isco_efficiency).
- `spin_from_isco_efficiency_propagate`. Sources: same as `spin_from_isco_efficiency`.
- `spin_from_isco_efficiency_u`. Sources: same as `spin_from_isco_efficiency`.
- `stellar_hardening_time_yr`. Sources: derived. Method: [binary.md](../methods/binary.md#stellar_hardening_time_yr).
- `stellar_hardening_time_yr_propagate`. Sources: same as `stellar_hardening_time_yr`.
- `stellar_hardening_time_yr_u`. Sources: same as `stellar_hardening_time_yr`.
- `stellar_hardening_time_yr_with`. Sources: same as `stellar_hardening_time_yr`.
- `strain_amplitude_face_on`. Sources: derived. Method: [gw.md](../methods/gw.md#strain_amplitude_face_on).
- `strain_amplitude_face_on_batch`. Sources: same as `strain_amplitude_face_on`.
- `strain_amplitude_face_on_propagate`. Sources: same as `strain_amplitude_face_on`.
- `strain_amplitude_face_on_u`. Sources: same as `strain_amplitude_face_on`.
- `strain_amplitude_face_on_with`. Sources: same as `strain_amplitude_face_on`.
- `super_eddington_end_time_yr`. Sources: derived; Stone and Metzger 2015, missing; see-also; read: none. Method: [tde.md](../methods/tde.md#super_eddington_end_time_yr).
- `super_eddington_end_time_yr_propagate`. Sources: same as `super_eddington_end_time_yr`.
- `super_eddington_end_time_yr_u`. Sources: same as `super_eddington_end_time_yr`.
- `super_eddington_end_time_yr_with`. Sources: same as `super_eddington_end_time_yr`.
- `thermal_feedback_power_erg_s`. Sources: published; Booth and Schaye 2009, Eq. 6; formula; read: direct; Springel et al. 2005, Eq. 34; formula; read: direct. Method: [subgrid.md](../methods/subgrid.md#thermal_feedback_power_erg_s).
- `thermal_feedback_power_erg_s_propagate`. Sources: same as `thermal_feedback_power_erg_s`.
- `thermal_feedback_power_erg_s_u`. Sources: same as `thermal_feedback_power_erg_s`.
- `thermal_feedback_power_erg_s_with`. Sources: same as `thermal_feedback_power_erg_s`.
- `thin_disc_flux`. Sources: derived. Method: [accretion.md](../methods/accretion.md#thin_disc_flux).
- `thin_disc_flux_propagate`. Sources: same as `thin_disc_flux`.
- `thin_disc_flux_u`. Sources: same as `thin_disc_flux`.
- `thin_disc_flux_with`. Sources: same as `thin_disc_flux`.
- `thin_disc_temperature`. Sources: derived. Method: [accretion.md](../methods/accretion.md#thin_disc_temperature).
- `thin_disc_temperature_propagate`. Sources: same as `thin_disc_temperature`.
- `thin_disc_temperature_u`. Sources: same as `thin_disc_temperature`.
- `thin_disc_temperature_with`. Sources: same as `thin_disc_temperature`.
- `tidal_radius`. Sources: published; Stone and Metzger 2015, Eq. (7), p. 3 of the arXiv PDF; formula; read: direct; Gezari 2021, missing; see-also; read: none. Method: [tde.md](../methods/tde.md#tidal_radius).
- `tidal_radius_propagate`. Sources: same as `tidal_radius`.
- `tidal_radius_rg`. Sources: derived. Method: [tde.md](../methods/tde.md#tidal_radius_rg).
- `tidal_radius_rg_propagate`. Sources: same as `tidal_radius_rg`.
- `tidal_radius_rg_u`. Sources: same as `tidal_radius_rg`.
- `tidal_radius_rg_with`. Sources: same as `tidal_radius_rg`.
- `tidal_radius_u`. Sources: same as `tidal_radius`.
- `tidal_radius_with`. Sources: same as `tidal_radius`.
- `toomre_q_gas`. Sources: definition. Method: [accretion.md](../methods/accretion.md#toomre_q_gas).
- `toomre_q_gas_propagate`. Sources: same as `toomre_q_gas`.
- `toomre_q_gas_u`. Sources: same as `toomre_q_gas`.
- `toomre_q_gas_with`. Sources: same as `toomre_q_gas`.
- `true_anomaly_rad`. Sources: published; Stairs 2003, Eq. (6), p. 11 of the arXiv PDF; formula; read: direct. Method: [orbit.md](../methods/orbit.md#true_anomaly_rad).
- `true_anomaly_rad_propagate`. Sources: same as `true_anomaly_rad`.
- `true_anomaly_rad_u`. Sources: same as `true_anomaly_rad`.
- `vertical_epicyclic_frequency_hz`. Sources: published; Abramowicz and Fragile 2013, Eq. (40), p. 16 of the arXiv PDF; formula; read: direct. Method: [kerr.md](../methods/kerr.md#vertical_epicyclic_frequency_hz).
- `vertical_epicyclic_frequency_hz_propagate`. Sources: same as `vertical_epicyclic_frequency_hz`.
- `vertical_epicyclic_frequency_hz_u`. Sources: same as `vertical_epicyclic_frequency_hz`.
- `vertical_epicyclic_frequency_hz_with`. Sources: same as `vertical_epicyclic_frequency_hz`.

<!-- bibliography:end -->

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
