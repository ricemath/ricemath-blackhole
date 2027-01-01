# Functions and types

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

## In plain words

This library calculates sizes, times and signals for [black holes](https://en.wikipedia.org/wiki/Black_hole).
It gives short formulas for matter falling in, stars moving nearby and pairs merging, with [uncertainty](https://en.wikipedia.org/wiki/Measurement_uncertainty) in the results.

**What you can do with it:**

- Find the boundary of a rotating hole with [`horizon_radius_rg`](#horizon-radius-rg).
- Find the inner edge of a stable circular path with [`isco_radius_rg`](#isco-radius-rg).
- Estimate the heat from a gas disc with [`thin_disc_temperature`](#thin-disc-temperature).
- Estimate when a torn star's gas returns with [`fallback_time_yr`](#fallback-time-yr).
- Estimate how long a pair takes to merge with [`merger_time_yr`](#merger-time-yr).
- Predict a remnant's ringing frequency with [`qnm_frequency_hz`](#qnm-frequency-hz).
- Turn a star's orbit into a position on the sky with [`sky_offset_north_arcsec`](#sky-offset-north-arcsec) and [`sky_offset_east_arcsec`](#sky-offset-east-arcsec).

**Who uses it:**

- Theoretical astrophysicists compare the stable orbits of holes with different spins.
- Simulation researchers estimate gas inflow and the energy it returns to surrounding gas.
- Observational astronomers compare predicted star positions and speeds with measurements.
- [Gravitational-wave](https://en.wikipedia.org/wiki/Gravitational_wave) researchers estimate merger times and the signals of merging pairs.

**Main topics:**

- [Rotating black holes](https://en.wikipedia.org/wiki/Rotating_black_hole): find boundaries, stable orbits and motion around a spinning hole.
- [Accretion discs](https://en.wikipedia.org/wiki/Accretion_disk): estimate the flow and heat of gas falling towards a hole.
- [Active galactic nuclei](https://en.wikipedia.org/wiki/Active_galactic_nucleus): estimate winds and the energy returned to surrounding gas.
- [Tidal disruption events](https://en.wikipedia.org/wiki/Tidal_disruption_event): estimate when a hole tears a star apart and when its gas returns.
- [Binary black holes](https://en.wikipedia.org/wiki/Binary_black_hole): estimate how a pair shrinks towards a merger.
- [Gravitational waves](https://en.wikipedia.org/wiki/Gravitational_wave): estimate wave frequencies, strengths and a background signal.
- [Quasinormal modes](https://en.wikipedia.org/wiki/Quasinormal_mode): describe the ringing of the hole left after a merger.
- [Kepler orbits](https://en.wikipedia.org/wiki/Kepler_orbit): predict a nearby star's position, speed and light travel delays.

Wikipedia links are reading aids, not sources for the formulas.

## Words to know

- [Black hole](https://en.wikipedia.org/wiki/Black_hole): a region from which light cannot escape.
- [Spin](https://en.wikipedia.org/wiki/Angular_momentum): the turning motion of a body, described here by a dimensionless angular momentum.
- [Kerr metric](https://en.wikipedia.org/wiki/Kerr_metric): the description of space and time around a rotating black hole used by the Kerr functions.
- [Boyer–Lindquist coordinates](https://en.wikipedia.org/wiki/Boyer%E2%80%93Lindquist_coordinates): a way to label positions and times around a rotating black hole.
- [Equatorial plane](https://en.wikipedia.org/wiki/Equator): the plane through a body's centre perpendicular to its spin axis.
- [Event horizon](https://en.wikipedia.org/wiki/Event_horizon): the boundary beyond which light cannot escape to a distant observer.
- [Gravitational radius](https://en.wikipedia.org/wiki/Schwarzschild_radius): the length used for `_rg` radii here, equal to half the Schwarzschild radius.
- [Prograde and retrograde motion](https://en.wikipedia.org/wiki/Retrograde_and_prograde_motion): motion in the same direction as the hole's spin or in the opposite direction.
- [Innermost stable circular orbit](https://en.wikipedia.org/wiki/Innermost_stable_circular_orbit) (ISCO): the closest circular path that stays stable against small radial disturbances.
- [Photon orbit](https://en.wikipedia.org/wiki/Photon_sphere): a circular path that light can follow around a hole.
- [Specific energy](https://en.wikipedia.org/wiki/Specific_orbital_energy): orbital energy per unit mass, expressed here relative to rest-mass energy.
- [Epicyclic frequency](https://en.wikipedia.org/wiki/Epicyclic_frequency): the rate of small oscillations about a circular orbit.
- [Precession](https://en.wikipedia.org/wiki/Precession): a gradual change in the direction of an orbit or its axis.
- [Lense–Thirring precession](https://en.wikipedia.org/wiki/Lense%E2%80%93Thirring_precession): a change in the orbital plane caused by a rotating mass.
- [Pericentre or periastron](https://en.wikipedia.org/wiki/Apsis): the point on an orbit nearest the central body.
- [Accretion](https://en.wikipedia.org/wiki/Accretion_(astrophysics)): the gathering of matter as it falls towards a body.
- [Eddington luminosity](https://en.wikipedia.org/wiki/Eddington_luminosity): the luminosity at which outward radiation force balances inward gravity in the model.
- [Eddington ratio](https://en.wikipedia.org/wiki/Eddington_luminosity): a luminosity or flow rate divided by its corresponding Eddington value.
- [Radiative efficiency](https://en.wikipedia.org/wiki/Accretion_disk): the share of incoming rest-mass energy released as radiation.
- [Thin disc](https://en.wikipedia.org/wiki/Accretion_disk): a gas disc whose thickness is small compared with its radius.
- [Flux](https://en.wikipedia.org/wiki/Energy_flux): energy passing through a unit area in a unit time.
- [Effective temperature](https://en.wikipedia.org/wiki/Effective_temperature): the temperature of a black body that would emit the same flux.
- [Colour correction](https://en.wikipedia.org/wiki/Black-body_radiation): an adjustment between a spectrum's apparent temperature and its effective temperature.
- [Viscosity](https://en.wikipedia.org/wiki/Viscosity): resistance to shear that helps gas transfer angular momentum in a disc.
- [Aspect ratio](https://en.wikipedia.org/wiki/Aspect_ratio): disc thickness divided by radius in these calls.
- [Time scale](https://en.wikipedia.org/wiki/Characteristic_time): a time that describes how quickly a process changes a system.
- [Surface density](https://en.wikipedia.org/wiki/Area_density): mass per unit area.
- [Toomre parameter](https://en.wikipedia.org/wiki/Toomre%27s_stability_criterion): a measure of a disc's resistance to collapse under its own gravity.
- [Bondi accretion](https://en.wikipedia.org/wiki/Bondi_accretion): steady gas inflow towards a mass from surrounding gas.
- [Bondi–Hoyle–Lyttleton accretion](https://en.wikipedia.org/wiki/Bondi_accretion): a gas capture model that includes motion relative to the gas.
- [Eigenvalue](https://en.wikipedia.org/wiki/Eigenvalues_and_eigenvectors): a selected value that satisfies a mathematical problem, here the factor for the steady Bondi flow.
- [Adiabatic index](https://en.wikipedia.org/wiki/Heat_capacity_ratio): the ratio of heat capacities that describes how gas responds to compression without heat exchange.
- [Isothermal sphere](https://en.wikipedia.org/wiki/Isothermal_sphere): a spherical model with constant temperature or constant velocity dispersion.
- [Velocity dispersion](https://en.wikipedia.org/wiki/Velocity_dispersion): the spread of velocities around their mean.
- [Feedback](https://en.wikipedia.org/wiki/Active_galactic_nucleus): energy or momentum from accretion that acts on surrounding gas.
- [Subgrid model](https://en.wikipedia.org/wiki/Sub-grid_scale_model): a rule for effects smaller than a simulation can resolve.
- [Calibration](https://en.wikipedia.org/wiki/Calibration): the choice of coefficients that makes a relation follow a named reference or data set.
- [Tidal disruption](https://en.wikipedia.org/wiki/Tidal_disruption_event): the tearing of a star by the difference in gravity across it.
- [Penetration factor](https://en.wikipedia.org/wiki/Tidal_disruption_event): the tidal radius divided by the pericentre distance in these calls.
- [Hills mass](https://en.wikipedia.org/wiki/Tidal_disruption_event): the estimated limiting hole mass above which a star is swallowed before disruption.
- [Fallback](https://en.wikipedia.org/wiki/Tidal_disruption_event): the return of bound stellar debris towards the hole.
- [Binary](https://en.wikipedia.org/wiki/Binary_system): two bodies orbiting one another.
- [Semi-major axis](https://en.wikipedia.org/wiki/Semi-major_and_semi-minor_axes): half the longest diameter of an elliptical orbit.
- [Eccentricity](https://en.wikipedia.org/wiki/Orbital_eccentricity): a measure of how far an orbit departs from a circle.
- [Chirp mass](https://en.wikipedia.org/wiki/Chirp_mass): a combination of two masses that controls the leading wave signal from an inspiralling pair.
- [Stellar hardening](https://en.wikipedia.org/wiki/Binary_black_hole): the shrinking of a pair's orbit as it exchanges energy with passing stars.
- [Strain](https://en.wikipedia.org/wiki/Gravitational_wave): a fractional change in length caused by a gravitational wave.
- [Polarisation](https://en.wikipedia.org/wiki/Polarization_(waves)): the pattern of a wave's oscillation across its direction of travel.
- [Harmonic](https://en.wikipedia.org/wiki/Harmonic): a frequency that is an integer multiple of a base frequency.
- [Power law](https://en.wikipedia.org/wiki/Power_law): a relation in which a quantity scales as a fixed power of another.
- [Hellings–Downs curve](https://en.wikipedia.org/wiki/Pulsar_timing_array): the expected angular correlation of pulsar timing signals from a gravitational-wave background.
- [Redshift](https://en.wikipedia.org/wiki/Redshift): the fractional increase of a signal's wavelength between emission and observation.
- [Luminosity distance](https://en.wikipedia.org/wiki/Luminosity_distance): the distance inferred by comparing emitted power with received flux.
- [Comoving distance](https://en.wikipedia.org/wiki/Comoving_and_proper_distances): a distance convention that removes the change of scale caused by cosmic expansion.
- [Remnant](https://en.wikipedia.org/wiki/Binary_black_hole): the hole left after a pair merges.
- [Recoil](https://en.wikipedia.org/wiki/Gravitational_wave): motion given to a merger remnant when waves carry momentum away unevenly.
- [Quasinormal mode](https://en.wikipedia.org/wiki/Quasinormal_mode): a damped oscillation of the remnant.
- [Quality factor](https://en.wikipedia.org/wiki/Q_factor): a measure of how slowly an oscillation fades compared with how fast it oscillates.
- [Inclination or tilt](https://en.wikipedia.org/wiki/Orbital_inclination): the angle between an orbit or spin and a reference direction or plane.
- [Ascending node](https://en.wikipedia.org/wiki/Longitude_of_the_ascending_node): the point where an orbit crosses its reference plane in the chosen ascending direction.
- [Argument of pericentre](https://en.wikipedia.org/wiki/Argument_of_periapsis): the angle locating the nearest point of the orbit within its plane.
- [Mean anomaly](https://en.wikipedia.org/wiki/Mean_anomaly): an angle that advances uniformly in time along a Kepler orbit.
- [Eccentric anomaly](https://en.wikipedia.org/wiki/Eccentric_anomaly): an auxiliary angle used to locate a body on an ellipse.
- [True anomaly](https://en.wikipedia.org/wiki/True_anomaly): the angle from pericentre to the body, measured at the focus.
- [Right ascension and declination](https://en.wikipedia.org/wiki/Equatorial_coordinate_system): angular coordinates that locate a direction on the sky.
- [Radial velocity](https://en.wikipedia.org/wiki/Radial_velocity): the part of a body's velocity along the line of sight.
- [Doppler effect](https://en.wikipedia.org/wiki/Doppler_effect): a change in observed frequency caused by relative motion.
- [Gravitational redshift](https://en.wikipedia.org/wiki/Gravitational_redshift): the change in a light signal's frequency as it climbs out of a gravitational field.
- [Shapiro delay](https://en.wikipedia.org/wiki/Shapiro_time_delay): an extra light travel time caused by gravity along the path.
- [Roemer delay](https://en.wikipedia.org/wiki/Light-time_effect): a light travel delay caused by a change in the source's distance.
- [Post-Newtonian approximation](https://en.wikipedia.org/wiki/Post-Newtonian_expansion): corrections to Newtonian gravity ordered by the strength of relativistic effects.
- [Standard deviation](https://en.wikipedia.org/wiki/Standard_deviation): a measure of the spread assigned to an uncertain value.
- [Gradient and derivative](https://en.wikipedia.org/wiki/Derivative): rates of change of the output as each input changes.
- [Correlation](https://en.wikipedia.org/wiki/Correlation): a measure of how changes in two uncertain inputs are related.
- [Scatter](https://en.wikipedia.org/wiki/Statistical_dispersion): the spread around a fitted relation that remains after its stated inputs are given.
- [Seam](https://en.wikipedia.org/wiki/Piecewise): a boundary where the formula changes between pieces.
- [Batch call](https://en.wikipedia.org/wiki/Batch_processing): one call that applies a function to each entry of the supplied arrays.
- [Exact fraction](https://en.wikipedia.org/wiki/Rational_number): a number represented by an integer numerator and denominator before conversion to a floating-point value.

- [Angular momentum](https://en.wikipedia.org/wiki/Angular_momentum): a measure of a body's turning motion that includes its mass and how that mass moves about an axis.
- [Angular frequency](https://en.wikipedia.org/wiki/Angular_frequency): the rate at which phase changes in radians per unit time, rather than cycles per unit time.
- [Dimensionless quantity](https://en.wikipedia.org/wiki/Dimensionless_quantity): a quantity expressed without a physical unit.
- [Rest-mass energy](https://en.wikipedia.org/wiki/Mass%E2%80%93energy_equivalence): the energy associated with the mass of a body at rest.
- [Newtonian gravity](https://en.wikipedia.org/wiki/Newton%27s_law_of_universal_gravitation): the gravitational model used before corrections from relativity.
- [Black body](https://en.wikipedia.org/wiki/Black_body): an ideal emitter whose radiation spectrum depends only on its temperature.
- [Root mean square](https://en.wikipedia.org/wiki/Root_mean_square): the square root of the average of squared values.
- [International System of Units](https://en.wikipedia.org/wiki/International_System_of_Units) (SI): the unit system used unless an argument name states another unit.
- [Solar mass](https://en.wikipedia.org/wiki/Solar_mass): the unit for masses named `_msun`.
- [Solar radius](https://en.wikipedia.org/wiki/Solar_radius): the unit for a star radius named `_rsun`.
- [Astronomical unit](https://en.wikipedia.org/wiki/Astronomical_unit) (au): the length unit for orbit sizes named `_au`.
- [Parsec](https://en.wikipedia.org/wiki/Parsec): the astronomical distance unit behind `_pc` and megaparsec `_mpc` inputs.
- [Julian year](https://en.wikipedia.org/wiki/Julian_year_(astronomy)): the fixed-duration year used by `_yr` inputs and outputs.
- [Hertz](https://en.wikipedia.org/wiki/Hertz): cycles per second, used for outputs named `_hz`.
- [Radian](https://en.wikipedia.org/wiki/Radian): the angle unit used for quantities named `_rad`.
- [Arcsecond](https://en.wikipedia.org/wiki/Minute_and_second_of_arc): the small angle unit used for sky offsets named `_arcsec`.
- [Logarithm](https://en.wikipedia.org/wiki/Logarithm): the power to which a base must be raised to give a number.
- [Floating-point number](https://en.wikipedia.org/wiki/Floating-point_arithmetic): a finite-precision number representation, such as `f64`, that can round a calculation's result.
- [NaN](https://en.wikipedia.org/wiki/NaN): a floating-point marker for a value that is not a number.

## How the parts fit together

- **Sizes and disc heat:** start with [`isco_radius_rg`](#isco-radius-rg) for the inner radius, then call [`thin_disc_flux`](#thin-disc-flux) or [`thin_disc_temperature`](#thin-disc-temperature); use [`gravitational_radius`](#gravitational-radius) to convert a radius in `_rg` units to metres.
- **Gas supply and feedback:** choose [`bondi_accretion_rate_msun_yr`](#bondi-accretion-rate-msun-yr) for steady spherical inflow or [`bondi_hoyle_lyttleton_rate_msun_yr`](#bondi-hoyle-lyttleton-rate-msun-yr) for moving gas; a simulation can instead use [`capped_bondi_rate_msun_yr`](#capped-bondi-rate-msun-yr), then [`thermal_feedback_power_erg_s`](#thermal-feedback-power-erg-s) and [`black_hole_growth_rate_msun_yr`](#black-hole-growth-rate-msun-yr).
- **Disrupted stars:** check [`hills_mass_msun`](#hills-mass-msun) before interpreting fallback; use [`tidal_radius`](#tidal-radius), [`debris_energy_spread`](#debris-energy-spread), [`fallback_time_yr`](#fallback-time-yr) and [`fallback_rate_msun_yr`](#fallback-rate-msun-yr) to follow the model's stages with the same star inputs.
- **Pairs and waves:** use [`chirp_mass_msun`](#chirp-mass-msun) and [`gw_frequency_hz`](#gw-frequency-hz) as inputs to [`strain_amplitude_face_on`](#strain-amplitude-face-on); compare [`merger_time_yr`](#merger-time-yr) with [`stellar_hardening_time_yr`](#stellar-hardening-time-yr) to compare the two mechanisms.
- **Merger and ringing:** multiply the original total mass by [`final_mass_fraction`](#final-mass-fraction), choose [`final_spin_aligned`](#final-spin-aligned) or [`final_spin`](#final-spin), then pass the final mass and spin length within the fit's range to [`qnm_frequency_hz`](#qnm-frequency-hz) and [`qnm_quality_factor`](#qnm-quality-factor).
- **Star positions and signals:** solve with [`eccentric_anomaly_rad`](#eccentric-anomaly-rad), then use that angle in the sky offsets, velocity and delay calls; [`true_anomaly_rad`](#true-anomaly-rad) gives an alternative angle for interpreting the orbit.
- **Repeated inputs and uncertainty:** start with the plain call; use its `_u` form for measured inputs, its `_propagate` form for linked input errors, or the listed [batch calls](#batch-calls) for arrays.

![The eccentric anomaly feeds the true anomaly, sky positions, radial velocity and light travel delays.](../images/blackhole-orbit-calls.svg)



## Number types

Each function `name` takes `f64`. `name_f32` takes `f32` and rounds once when converting the result. `name_u` takes measured numbers. `name_ratio` takes integers and exact ratios; its result is exact when the function has an exact rational formula, and otherwise it returns the `f64` result. A 64-bit integer that `f64` cannot hold is an error. The list is in `docs/number-forms.tsv`.

For example, `kerr::horizon_radius_rg(0.5)` returns `1.8660254037844386`; `kerr::horizon_radius_rg_f32(0.5_f32)` returns `1.8660254_f32`; `kerr::horizon_radius_rg_u(Measured::exact(0.5))` returns a measured result with value `1.8660254037844386`; and `kerr::horizon_radius_rg_ratio((1, 2))` returns `1.8660254037844386`.

## Types and helpers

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

**How it fits:**

- <a id="linear-from-log10"></a>`linear_from_log10`: use it after a calculation in logarithms to express the result and its bounds on a linear scale; [log10_from_linear](#log10-from-linear) goes the other way.
- <a id="log10-from-linear"></a>`log10_from_linear`: use it to express a measured linear input in logarithms; [linear_from_log10](#linear-from-log10) converts back to a value and bounds.

## Module `exact`

`exact::fraction(num: i64, den: i64) -> Option<f64>` is the `f64` nearest to `num/den`. It gives `None` when `den`
is below 1, or when `num` or `den` is above 2^53 in size.


**How it fits:**

- <a id="fraction"></a>`fraction`: Use it to convert an [exact fraction](https://en.wikipedia.org/wiki/Rational_number) to a plain input for calls such as [horizon_radius_rg](#horizon-radius-rg).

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


**How it fits:**

- <a id="gravitational-radius"></a>`gravitational_radius`: Multiply a radius from [isco_radius_rg](#isco-radius-rg) by this length to express it in metres.
- <a id="horizon-radius-rg"></a>`horizon_radius_rg`: Use it for the [event horizon](https://en.wikipedia.org/wiki/Event_horizon); use [isco_radius_rg](#isco-radius-rg) for the stable disc edge.
- <a id="isco-radius-rg"></a>`isco_radius_rg`: Pass this inner radius to [thin_disc_flux](#thin-disc-flux) or [thin_disc_temperature](#thin-disc-temperature) in the disc model.
- <a id="photon-orbit-radius-rg"></a>`photon_orbit_radius_rg`: Use it to check the radius before [orbit_specific_energy](#orbit-specific-energy) or [orbital_frequency_hz](#orbital-frequency-hz).
- <a id="orbit-specific-energy"></a>`orbit_specific_energy`: Evaluate it at the radius from [isco_radius_rg](#isco-radius-rg) to relate orbital binding energy to [isco_efficiency](#isco-efficiency).
- <a id="isco-efficiency"></a>`isco_efficiency`: Use it for the disc efficiency at a known spin; use [spin_from_isco_efficiency](#spin-from-isco-efficiency) for the inverse question.
- <a id="orbital-frequency-hz"></a>`orbital_frequency_hz`: Choose a radius with [isco_radius_rg](#isco-radius-rg), then compare this frequency with [vertical_epicyclic_frequency_hz](#vertical-epicyclic-frequency-hz) for [Lense–Thirring precession](https://en.wikipedia.org/wiki/Lense%E2%80%93Thirring_precession).
- <a id="radial-epicyclic-frequency-hz"></a>`radial_epicyclic_frequency_hz`: Call [isco_radius_rg](#isco-radius-rg) to check the stable range; compare this with [orbital_frequency_hz](#orbital-frequency-hz) for periastron precession.
- <a id="vertical-epicyclic-frequency-hz"></a>`vertical_epicyclic_frequency_hz`: Compare this with [orbital_frequency_hz](#orbital-frequency-hz) to describe precession of the orbital plane.
- <a id="spin-from-isco-efficiency"></a>`spin_from_isco_efficiency`: Use it in place of [isco_efficiency](#isco-efficiency) when efficiency is known and spin is wanted.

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


**How it fits:**

- <a id="eddington-luminosity-erg-s"></a>`eddington_luminosity_erg_s`: Use it as the luminosity scale; [eddington_accretion_rate_msun_yr](#eddington-accretion-rate-msun-yr) gives the corresponding flow scale under its efficiency convention.
- <a id="eddington-accretion-rate-msun-yr"></a>`eddington_accretion_rate_msun_yr`: Compare a rate from [bondi_accretion_rate_msun_yr](#bondi-accretion-rate-msun-yr) with this scale, or use [capped_bondi_rate_msun_yr](#capped-bondi-rate-msun-yr) to impose a cap.
- <a id="thin-disc-flux"></a>`thin_disc_flux`: Choose the inner radius with [isco_radius_rg](#isco-radius-rg); use [thin_disc_temperature](#thin-disc-temperature) when temperature is wanted instead of flux.
- <a id="thin-disc-temperature"></a>`thin_disc_temperature`: Use it after choosing the disc inputs for [thin_disc_flux](#thin-disc-flux); it expresses the emitted flux as an effective temperature.
- <a id="disc-viscous-time-yr"></a>`disc_viscous_time_yr`: Use it alongside [thin_disc_temperature](#thin-disc-temperature) to compare a disc state with its time for inward transport.
- <a id="toomre-q-gas"></a>`toomre_q_gas`: Supply a gas sound speed and surface density; [radial_epicyclic_frequency_hz](#radial-epicyclic-frequency-hz) can supply the frequency after conversion from cycles per second to angular frequency for the [Toomre stability criterion](https://en.wikipedia.org/wiki/Toomre%27s_stability_criterion).
- <a id="bondi-radius"></a>`bondi_radius`: Use it to find the capture length for the gas whose inflow is estimated by [bondi_accretion_rate_msun_yr](#bondi-accretion-rate-msun-yr).
- <a id="bondi-eigenvalue"></a>`bondi_eigenvalue`: Use it to inspect the steady spherical-flow factor used by [bondi_accretion_rate_msun_yr](#bondi-accretion-rate-msun-yr), the [Bondi accretion](https://en.wikipedia.org/wiki/Bondi_accretion) model.
- <a id="bondi-accretion-rate-msun-yr"></a>`bondi_accretion_rate_msun_yr`: Use it for spherical gas inflow; use [bondi_hoyle_lyttleton_rate_msun_yr](#bondi-hoyle-lyttleton-rate-msun-yr) when relative motion is part of the model.
- <a id="bondi-hoyle-lyttleton-rate-msun-yr"></a>`bondi_hoyle_lyttleton_rate_msun_yr`: Use it in place of [bondi_accretion_rate_msun_yr](#bondi-accretion-rate-msun-yr) for moving gas; [capped_bondi_rate_msun_yr](#capped-bondi-rate-msun-yr) adds the simulation boost and cap.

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


**How it fits:**

- <a id="momentum-driven-critical-mass-msun"></a>`momentum_driven_critical_mass_msun`: Use it for the wind mass scale; [energy_driven_shell_speed_km_s](#energy-driven-shell-speed-km-s) answers a different question about shell motion.
- <a id="energy-driven-shell-speed-km-s"></a>`energy_driven_shell_speed_km_s`: Use it for the swept-up shell; [energy_driven_outflow_speed_km_s](#energy-driven-outflow-speed-km-s) gives the associated outflow speed.
- <a id="energy-driven-outflow-speed-km-s"></a>`energy_driven_outflow_speed_km_s`: Use it in place of [energy_driven_shell_speed_km_s](#energy-driven-shell-speed-km-s) when the outflow speed is wanted.
- <a id="capped-bondi-rate-msun-yr"></a>`capped_bondi_rate_msun_yr`: Pass a boost from [density_boost_factor](#density-boost-factor), then pass the returned inflow to [thermal_feedback_power_erg_s](#thermal-feedback-power-erg-s) or [black_hole_growth_rate_msun_yr](#black-hole-growth-rate-msun-yr).
- <a id="density-boost-factor"></a>`density_boost_factor`: Pass the returned factor as the boost input of [capped_bondi_rate_msun_yr](#capped-bondi-rate-msun-yr) for the selected simulation model.
- <a id="thermal-feedback-power-erg-s"></a>`thermal_feedback_power_erg_s`: Call it with an inflow such as [capped_bondi_rate_msun_yr](#capped-bondi-rate-msun-yr); [black_hole_growth_rate_msun_yr](#black-hole-growth-rate-msun-yr) uses the same inflow for mass growth.
- <a id="black-hole-growth-rate-msun-yr"></a>`black_hole_growth_rate_msun_yr`: Use the inflow before radiative losses, as for [thermal_feedback_power_erg_s](#thermal-feedback-power-erg-s), to find the retained mass rate.
- <a id="rotation-limited-accretion-factor"></a>`rotation_limited_accretion_factor`: Use it to inspect suppression by gas rotation alongside [capped_bondi_rate_msun_yr](#capped-bondi-rate-msun-yr); the capped call does not apply this factor for you.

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


**How it fits:**

- <a id="tidal-radius"></a>`tidal_radius`: Use it before interpreting [penetration_factor](#penetration-factor); [tidal_radius_rg](#tidal-radius-rg) expresses the same radius in hole units.
- <a id="tidal-radius-rg"></a>`tidal_radius_rg`: Use it in place of [tidal_radius](#tidal-radius) when comparing the disruption scale with [horizon_radius_rg](#horizon-radius-rg).
- <a id="penetration-factor"></a>`penetration_factor`: Use it to compare the pericentre with [tidal_radius](#tidal-radius); it is not an input to [debris_energy_spread](#debris-energy-spread) in this model.
- <a id="hills-mass-msun"></a>`hills_mass_msun`: Check this swallowing threshold before interpreting [fallback_time_yr](#fallback-time-yr) or [fallback_rate_msun_yr](#fallback-rate-msun-yr) for a [tidal disruption event](https://en.wikipedia.org/wiki/Tidal_disruption_event).
- <a id="debris-energy-spread"></a>`debris_energy_spread`: Use the same star inputs as [tidal_radius](#tidal-radius); the spread sets the return time described by [fallback_time_yr](#fallback-time-yr).
- <a id="fallback-time-yr"></a>`fallback_time_yr`: Use it to locate the start of return before evaluating [fallback_rate_msun_yr](#fallback-rate-msun-yr) at a chosen time.
- <a id="peak-fallback-rate-msun-yr"></a>`peak_fallback_rate_msun_yr`: Use it for the peak of [fallback_rate_msun_yr](#fallback-rate-msun-yr); [peak_fallback_eddington_ratio](#peak-fallback-eddington-ratio) expresses that peak relative to an Eddington rate.
- <a id="fallback-rate-msun-yr"></a>`fallback_rate_msun_yr`: Call it at chosen times after checking [hills_mass_msun](#hills-mass-msun); compare those times with [fallback_time_yr](#fallback-time-yr).
- <a id="peak-fallback-eddington-ratio"></a>`peak_fallback_eddington_ratio`: Use it before [super_eddington_end_time_yr](#super-eddington-end-time-yr) to check whether the peak reaches the required Eddington ratio.
- <a id="super-eddington-end-time-yr"></a>`super_eddington_end_time_yr`: Use it with [fallback_time_yr](#fallback-time-yr) to bracket the modelled period above the Eddington rate.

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


**How it fits:**

- <a id="chirp-mass-msun"></a>`chirp_mass_msun`: Pass the combined mass measure to [strain_amplitude_face_on](#strain-amplitude-face-on), keeping the source or observer convention consistent.
- <a id="eccentricity-enhancement"></a>`eccentricity_enhancement`: Use it to inspect the power change from eccentricity; use [merger_time_yr](#merger-time-yr) for the time to merger rather than treating the enhancement as a merger-time divisor.
- <a id="merger-time-yr"></a>`merger_time_yr`: Compare it with [stellar_hardening_time_yr](#stellar-hardening-time-yr) to assess wave-driven decay alongside interactions with stars.
- <a id="stellar-hardening-time-yr"></a>`stellar_hardening_time_yr`: Compare this local shrinking time with [merger_time_yr](#merger-time-yr), which estimates the time to coalescence from wave emission.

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


**How it fits:**

- <a id="gw-frequency-hz"></a>`gw_frequency_hz`: Pass its observed frequency to [strain_amplitude_face_on](#strain-amplitude-face-on) with the matching redshifted chirp mass and luminosity distance.
- <a id="strain-amplitude-face-on"></a>`strain_amplitude_face_on`: Use [chirp_mass_msun](#chirp-mass-msun) and [gw_frequency_hz](#gw-frequency-hz) first; use [background_characteristic_strain](#background-characteristic-strain) for a background spectrum rather than a single pair.
- <a id="background-characteristic-strain"></a>`background_characteristic_strain`: Use it for a [power-law](https://en.wikipedia.org/wiki/Power_law) background; [strain_amplitude_face_on](#strain-amplitude-face-on) describes an individual circular pair.
- <a id="hellings-downs"></a>`hellings_downs`: Use it alongside [background_characteristic_strain](#background-characteristic-strain) to describe the angular correlation and spectrum separately in a [pulsar timing array](https://en.wikipedia.org/wiki/Pulsar_timing_array).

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


**How it fits:**

- <a id="final-spin-aligned"></a>`final_spin_aligned`: Use it in place of [final_spin](#final-spin) for aligned spin components; retain its sign when interpreting orientation. The ringing fits need a spin length within their stated range.
- <a id="final-spin"></a>`final_spin`: Use it for tilted spins; pass its spin length and the mass from [final_mass_fraction](#final-mass-fraction) to [qnm_frequency_hz](#qnm-frequency-hz).
- <a id="final-mass-fraction"></a>`final_mass_fraction`: Multiply the original total mass by this fraction before [qnm_frequency_hz](#qnm-frequency-hz); pair it with [final_spin_aligned](#final-spin-aligned) or [final_spin](#final-spin).
- <a id="recoil-speed-km-s"></a>`recoil_speed_km_s`: Use it alongside [final_spin](#final-spin) and [final_mass_fraction](#final-mass-fraction) when a merger model needs the kick as well as the remaining hole.
- <a id="qnm-frequency-hz"></a>`qnm_frequency_hz`: Use the final mass and spin from [final_mass_fraction](#final-mass-fraction) and [final_spin](#final-spin); pair the frequency with [qnm_quality_factor](#qnm-quality-factor) to describe a [quasinormal mode](https://en.wikipedia.org/wiki/Quasinormal_mode).
- <a id="qnm-quality-factor"></a>`qnm_quality_factor`: Use the same mode and spin as [qnm_frequency_hz](#qnm-frequency-hz) to obtain the damping time from the relation above.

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


**How it fits:**

- <a id="orbital-period-yr"></a>`orbital_period_yr`: Use the period to advance the mean anomaly in time before [eccentric_anomaly_rad](#eccentric-anomaly-rad), following a [Kepler orbit](https://en.wikipedia.org/wiki/Kepler_orbit).
- <a id="eccentric-anomaly-rad"></a>`eccentric_anomaly_rad`: Solve [Kepler's equation](https://en.wikipedia.org/wiki/Kepler%27s_equation) first, then pass the angle to [true_anomaly_rad](#true-anomaly-rad), the sky offsets, velocity or delay functions.
- <a id="true-anomaly-rad"></a>`true_anomaly_rad`: Use the output of [eccentric_anomaly_rad](#eccentric-anomaly-rad) here to interpret the position within the orbit; the sky-offset calls take the eccentric anomaly directly.
- <a id="sky-offset-north-arcsec"></a>`sky_offset_north_arcsec`: Pass the angle from [eccentric_anomaly_rad](#eccentric-anomaly-rad); call [sky_offset_east_arcsec](#sky-offset-east-arcsec) with the same inputs for the other sky coordinate.
- <a id="sky-offset-east-arcsec"></a>`sky_offset_east_arcsec`: Pair it with [sky_offset_north_arcsec](#sky-offset-north-arcsec) to get both projected coordinates from the same orbit.
- <a id="radial-velocity-km-s"></a>`radial_velocity_km_s`: Use the angle from [eccentric_anomaly_rad](#eccentric-anomaly-rad); [relativistic_redshift](#relativistic-redshift) supplies the additional redshift contribution described above.
- <a id="schwarzschild-precession-rad"></a>`schwarzschild_precession_rad`: Use it alongside [orbital_period_yr](#orbital-period-yr) to describe the turning of pericentre between orbits in the [post-Newtonian approximation](https://en.wikipedia.org/wiki/Post-Newtonian_expansion).
- <a id="relativistic-redshift"></a>`relativistic_redshift`: Use the same orbital phase as [radial_velocity_km_s](#radial-velocity-km-s); convert the dimensionless redshift to a speed as described above before combining them.
- <a id="roemer-delay-s"></a>`roemer_delay_s`: Use the angle from [eccentric_anomaly_rad](#eccentric-anomaly-rad); compare with [shapiro_delay_s](#shapiro-delay-s) to keep geometric and gravitational light travel effects distinct.
- <a id="shapiro-delay-s"></a>`shapiro_delay_s`: Use it alongside [roemer_delay_s](#roemer-delay-s) for the gravitational part of the timing model, the [Shapiro delay](https://en.wikipedia.org/wiki/Shapiro_time_delay).

## Batch calls

In R, the vector functions `kerr_horizon_radius_rg`, `kerr_isco_radius_rg`,
`kerr_photon_orbit_radius_rg`, `kerr_isco_efficiency`, `kerr_orbital_frequency_hz`,
`gw_gw_frequency_hz` and `gw_strain_amplitude_face_on` provide these batch operations.
The frequency and strain calls accept an explicit `settings` argument. See `r/README.md`.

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


**How it fits:**

- <a id="horizon-radius-rg-batch"></a>`horizon_radius_rg_batch`: use it in place of [horizon_radius_rg](#horizon-radius-rg) for arrays of inputs.
- <a id="isco-radius-rg-batch"></a>`isco_radius_rg_batch`: use it in place of [isco_radius_rg](#isco-radius-rg) for arrays of inputs.
- <a id="photon-orbit-radius-rg-batch"></a>`photon_orbit_radius_rg_batch`: use it in place of [photon_orbit_radius_rg](#photon-orbit-radius-rg) for arrays of inputs.
- <a id="isco-efficiency-batch"></a>`isco_efficiency_batch`: use it in place of [isco_efficiency](#isco-efficiency) for arrays of inputs.
- <a id="orbital-frequency-hz-batch"></a>`orbital_frequency_hz_batch`: use it in place of [orbital_frequency_hz](#orbital-frequency-hz) for arrays of inputs.
- <a id="gw-frequency-hz-batch"></a>`gw_frequency_hz_batch`: use it in place of [gw_frequency_hz](#gw-frequency-hz) for arrays of inputs.
- <a id="strain-amplitude-face-on-batch"></a>`strain_amplitude_face_on_batch`: use it in place of [strain_amplitude_face_on](#strain-amplitude-face-on) for arrays of inputs.

## Excel (Office.js)

Each function of this page is in `excel/` as `RICEMATH.BLACKHOLE.<MODULE>_<FUNCTION>` in capital letters, for example `KERR_ISCO_RADIUS_RG`. The form with standard deviations ends with `_U`. The list is in `excel/README.md`.

The C# assembly has the same functions: each C# method has the name of the function in Pascal case (`kerr::isco_radius_rg` is `Blackhole.KerrIscoRadiusRg`). `csharp/README.md` lists each method with its inputs and units. Batch methods accept input arrays: `BatchHorizonRadiusRg`, `BatchIscoRadiusRg`, `BatchPhotonOrbitRadiusRg`, `BatchIscoEfficiency`, `BatchOrbitalFrequencyHz`, `BatchGwFrequencyHz` and `BatchStrainAmplitudeFaceOn`. The last three accept optional settings.

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.
The batch subroutines are `batch_horizon_radius_rg`, `batch_isco_radius_rg`,
`batch_photon_orbit_radius_rg`, `batch_isco_efficiency`, `batch_orbital_frequency_hz_with`,
`batch_gw_frequency_hz_with` and `batch_strain_amplitude_face_on_with`. They take input arrays
and a caller-provided `out` array of the same length, with optional `stat` and `errmsg`.
The `_with` forms also take optional `settings`.

## Perl

The Perl package `Math::RiceMath::Blackhole` has one function for each function on this page, with the same
name (`<module>_<function>`). Give `std_dev` in the options to get an uncertain result. See `perl/README.md`.

## MATLAB and GNU Octave

Each function above is `ricemath.blackhole.<module>_<function>` in `matlab/`, with the inputs, units and results of this page. The seven batch operations use these same functions with array inputs and optional `opts.settings`; the name mapping is in `matlab/README.md`. See that page for array shapes, broadcasting and errors.

## Excel

Each function of this page is a worksheet function of the Excel add-in `excel-xll/`: `BLACKHOLE_` and the name in capitals, with the forms `_U` and `_PROPAGATE`. See `excel-xll/README.md`.

## Java form

The Java package has a static method `Blackhole.<module>_<function>` for each function, and the methods `_u` and `_propagate` for the forms with an uncertainty (see `java/README.md`).

## Ada form

The Ada library has a function `<Module>_<Function>` in the package `Ricemath_Blackhole.<Module>` for each function on this page, and a form `_With` that takes `Settings_Type`. The forms `_u` and `_propagate` are not in Ada: the page `ada/README.md` shows how to give an uncertainty and names each function that has no Ada form.

## Go

The Go package has one function for each function on this page, in PascalCase, with the forms `Name`, `NameU` and `NamePropagate`. `go/README.md` lists each function with its inputs and units.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

The [validation report](../validation-report.md) shows, for each function, the source of the expected values, the number of points, the largest difference and the limit of the test.
