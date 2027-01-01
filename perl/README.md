<!-- user-page -->
# Math::RiceMath::Blackhole

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Perl module for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid models, tidal disruption,
binaries, gravitational waves, remnants and orbits. The functions call the C library of ricemath-blackhole
through FFI::Platypus. A Perl result has the same bits as the Rust result.

## Install

Install the Perl module with:

```sh
cpanm Math::RiceMath::Blackhole
```

You need Perl 5.20 or later and the C shared library. FFI::Platypus (2.00 or later) and FFI::CheckLib
are installed with the module. Alien::RiceMath is optional; it is used when already installed.
Get the C library from the [C release archives](https://github.com/ricemath/ricemath-blackhole/releases),
or build it from a source checkout with a Rust tool chain:

```sh
cargo build --release -p ricemath-blackhole-capi
```

Set `PERLRMATHBLACKHOLE_LIB` to the full path of `libricemath_blackhole_capi.so` (Linux),
`libricemath_blackhole_capi.dylib` (macOS), or `ricemath_blackhole_capi.dll` (Windows).
The loader checks that variable, optional Alien::RiceMath, system library folders through FFI::CheckLib,
then `target/release` and `target/debug` in the source checkout, in that order.
`CARGO_TARGET_DIR` can select another build folder.

To install from the source checkout after building the C library:

```sh
cd perl
perl Makefile.PL
make
make test
make install
```

## Use

The function names are the module and the function, for example `kerr_isco_radius_rg`. Give the numbers in the
order of the inputs. The last argument can be a hash of options: `std_dev`, `settings` and `correlation`.

```perl
use Math::RiceMath::Blackhole qw( kerr_isco_radius_rg );

printf "%.6f\n", kerr_isco_radius_rg(0.5);
my $u = kerr_isco_radius_rg( 0.5, { std_dev => 0.01 } );
printf "%.6f +- %.6f\n", $u->value, $u->std_dev;
my $ok = eval { kerr_isco_radius_rg(2); 1 };
print $@->kind, ' ', $@->argument, "\n" if !$ok;
```

```text
4.233003
4.233003 +- 0.039148
OutOfRange spin
```

Import all functions with `use Math::RiceMath::Blackhole ':all';`.

## Errors

An error is an exception object of the class `Math::RiceMath::Blackhole::Error`. It has these methods:
`kind` (for example `OutOfRange`, `NotFinite`, `BadStdDev`, `UnknownKey`), `argument` (the name of the input that
the library rejects), `reason` (a sentence) and `line` (the line of a settings text, or 0). The object gives
a text when you print it. The program does not stop unless you leave the error unhandled. Catch it with `eval`.

## Uncertainty

Give `std_dev` in the options to get an uncertain result. For a function with one input, `std_dev` is a number.
For other functions, `std_dev` is a hash of standard deviations by input name. A name that is not given has
the standard deviation 0. The result is an object of the class `Math::RiceMath::Blackhole::Uncertain` with the
methods `value`, `std_dev`, `warning` and `gradient`. `warning` is undef, or a hash with the keys `kind`
(`NEAR_LIMIT` or `OUTSIDE_CALIBRATION`) and `input`. An uncertain result can be an input of the next call.

Give `correlation` (an array of rows, one row and one column for each input) to use the `_propagate` form.
Then `gradient` is an array reference with the partial derivative for each input. The rules are in
`spec/uncertainty.md`.

```perl
my $r = kerr_isco_radius_rg( 0.5, { std_dev => 0.01, correlation => [ [1] ] } );
print scalar @{ $r->gradient }, "\n";
```

## Settings

A function that uses a constant of a paper takes the option `settings`. It is a settings object, or a hash
of keys that replace values of a copy of the default settings. The default settings come from the built-in
values, then the file that the variable `RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`.
They are read when the module is loaded. The C library parses all text.

```perl
use Math::RiceMath::Blackhole qw( :settings kerr_gravitational_radius );
my $s = settings( 'constants.speed_of_light' => 3e8 );
my $r = kerr_gravitational_radius( 1, { settings => $s } );
set_default_settings($s);
```

| Function | Use |
|---|---|
| `settings(%keys)` | a copy of the default settings, with the keys replaced |
| `settings_set($s, %keys)` | a copy of `$s`; a value is a number, `[value, std_dev]` or the name of a set |
| `settings_set_fraction($s, $key, $num, $den)` | a copy of `$s` with an exact integer fraction assigned by the core |
| `settings_validate($s)` | true for valid settings; raises an error otherwise |
| `settings_get($s, $key)` | the list `(value, std_dev)` |
| `settings_from_file($path)` | settings from a YAML file |
| `settings_from_env(\%env)` | settings from the variables `RICEMATH_BLACKHOLE_*` of the hash (default `%ENV`) |
| `set_default_settings($s)` | use `$s` as the default |
| `settings_yaml($s)` | the settings as YAML text |
| `describe_settings($s)` | an array reference of hashes with key, value, std_dev, unit, citation, locator, text |

The keys are in `docs/pages/settings.md`.

## Functions

Each function has a plain form and an uncertain form. A function with the mode key `mode_key` takes the key of a
set of quasinormal modes as its first argument, for example `berti06_l2_m2_n0`. Units are SI, or they are in the
name of the input (`mass_msun`, `radius_kpc`).

Batch functions take one array reference per input and return an array reference.
The last argument can hold the `settings` option. Empty inputs return an empty array.
A bad element raises an error and the input arrays stay unchanged.

The list below has all functions of the module.

<!-- functions:start -->

### `kerr_gravitational_radius`

- Inputs: mass_msun.
- Units: mass in solar masses; result in metres.
- Result: `G M / c^2` in metres.
- Valid inputs: mass above 0.

### `kerr_horizon_radius_rg`

- Inputs: spin.
- Units: spin has no unit; result in G M / c^2.
- Result: `1 + sqrt((1 - a)(1 + a))`.
- Valid inputs: spin -1 to 1.

### `kerr_isco_efficiency`

- Inputs: spin.
- Units: spin has no unit; result has no unit.
- Result: radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included.
- Valid inputs: spin -1 to 1.

### `kerr_isco_radius_rg`

- Inputs: spin.
- Units: spin has no unit; result in G M / c^2.
- Result: innermost stable circular orbit.
- Valid inputs: spin -1 to 1.

### `kerr_orbit_specific_energy`

- Inputs: spin, radius_rg.
- Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
- Result: energy per unit of rest-mass energy (above 1 is unbound).
- Valid inputs: radius above the photon orbit.

### `kerr_orbital_frequency_hz`

- Inputs: mass_msun, spin, radius_rg.
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: frequency for a distant observer, in hertz.
- Valid inputs: radius above the photon orbit.

### `kerr_photon_orbit_radius_rg`

- Inputs: spin.
- Units: spin has no unit; result in G M / c^2.
- Result: circular photon orbit.
- Valid inputs: spin -1 to 1.

### `kerr_radial_epicyclic_frequency_hz`

- Inputs: mass_msun, spin, radius_rg.
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: radial epicyclic frequency; 0 at the ISCO.
- Valid inputs: radius at or above the ISCO.

### `kerr_spin_from_isco_efficiency`

- Inputs: efficiency.
- Units: efficiency has no unit; result is the spin.
- Result: inverse of `isco_efficiency`, closed form.
- Valid inputs: `1 - sqrt(25/27)` to `1 - sqrt(1/3)`.

### `kerr_vertical_epicyclic_frequency_hz`

- Inputs: mass_msun, spin, radius_rg.
- Units: mass in solar masses; radius in G M / c^2; result in hertz.
- Result: vertical epicyclic frequency.
- Valid inputs: radius above the photon orbit.

### `accretion_bondi_accretion_rate_msun_yr`

- Inputs: mass_msun, density, sound_speed, adiabatic_index.
- Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
- Result: `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole.
- Valid inputs: as above.

### `accretion_bondi_eigenvalue`

- Inputs: adiabatic_index.
- Units: no unit.
- Result: factor lambda of the largest steady spherical inflow.
- Valid inputs: 1 to 5/3.

### `accretion_bondi_hoyle_lyttleton_rate_msun_yr`

- Inputs: mass_msun, density, sound_speed, relative_speed.
- Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
- Result: `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue.
- Valid inputs: speed 0 or more.

### `accretion_bondi_radius`

- Inputs: mass_msun, sound_speed.
- Units: mass in solar masses; sound speed in m/s; result in metres.
- Result: `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives.
- Valid inputs: both above 0.

### `accretion_disc_viscous_time_yr`

- Inputs: mass_msun, radius_rg, viscosity_alpha, aspect_ratio.
- Units: mass in solar masses; radius in G M / c^2; result in Julian years.
- Result: `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time.
- Valid inputs: alpha and aspect ratio above 0, at most 1.

### `accretion_eddington_accretion_rate_msun_yr`

- Inputs: mass_msun.
- Units: mass in solar masses; result in solar masses for each year.
- Result: Eddington luminosity over `eddington_rate_efficiency c^2`.
- Valid inputs: mass above 0.

### `accretion_eddington_luminosity_erg_s`

- Inputs: mass_msun.
- Units: mass in solar masses; result in erg/s.
- Result: `4 pi G M m_p c mu_e / sigma_T` in erg/s.
- Valid inputs: mass above 0.

### `accretion_thin_disc_flux`

- Inputs: mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg.
- Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
- Result: energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction.
- Valid inputs: rate 0 or more, inner radius 1 or more, radius at least the inner radius.

### `accretion_thin_disc_temperature`

- Inputs: mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg.
- Units: as thin_disc_flux; result in K.
- Result: effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0.
- Valid inputs: as the flux.

### `accretion_toomre_q_gas`

- Inputs: sound_speed, epicyclic_frequency, surface_density.
- Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
- Result: `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances.
- Valid inputs: each above 0.

### `winds_energy_driven_outflow_speed_km_s`

- Inputs: velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index.
- Units: sigma in km/s; result in km/s.
- Result: the shell speed times `(gamma + 1) / 2`, in km/s; the index has no default, 5/3 is a monatomic gas.
- Valid inputs: as above; index 1 to 5/3.

### `winds_energy_driven_shell_speed_km_s`

- Inputs: velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio.
- Units: sigma in km/s; result in km/s.
- Result: `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, `eta` = `radiative_efficiency`, `q = f_c / f_g`.
- Valid inputs: each above 0.

### `winds_momentum_driven_critical_mass_msun`

- Inputs: velocity_dispersion_km_s, gas_fraction.
- Units: sigma in km/s; result in solar masses.
- Result: `f_g kappa sigma^4 / (pi G^2)` in solar masses, `kappa = sigma_T / (m_p mu_e)`.
- Valid inputs: sigma above 0; gas fraction above 0, at most 1.

### `subgrid_black_hole_growth_rate_msun_yr`

- Inputs: accretion_rate_msun_yr.
- Units: solar masses for each year.
- Result: `(1 - eps_r) Mdot` in solar masses for each year, `eps_r` of the set `thermal_feedback`.
- Valid inputs: rate 0 or larger.

### `subgrid_capped_bondi_rate_msun_yr`

- Inputs: mass_msun, density, sound_speed, relative_speed, boost_factor.
- Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
- Result: the smaller of `boost_factor` times the Bondi-Hoyle-Lyttleton rate and the Eddington accretion rate, in solar masses for each year; density in kg/m^3, speeds in m/s.
- Valid inputs: each above 0; `relative_speed` 0 or larger.

### `subgrid_density_boost_factor`

- Inputs: hydrogen_density_cm3.
- Units: n in hydrogen atoms for each cm^3; no unit for the result.
- Result: 1 at and below the threshold `n*`, else `(n / n*)^slope`, with the set `density_boost` (default `bs09_boost`); continuous at `n*`, derivative not (seam).
- Valid inputs: density above 0, in hydrogen atoms for each cm^3.

### `subgrid_rotation_limited_accretion_factor`

- Inputs: sound_speed, rotation_speed, viscosity_parameter.
- Units: speeds in one unit; no unit for the result.
- Result: `min(1, (c_s / V_phi)^3 / C_visc)`; `C_visc` has no default (record `eagle_parameters` lists the values of three simulations).
- Valid inputs: each above 0.

### `subgrid_thermal_feedback_power_erg_s`

- Inputs: accretion_rate_msun_yr.
- Units: Mdot in solar masses for each year; result in erg/s.
- Result: `eps_f eps_r Mdot c^2` in erg/s, set `thermal_feedback` (default `bs09_feedback`); `Mdot` is the flow to the hole before the radiated part is taken off.
- Valid inputs: rate 0 or larger, in solar masses for each year.

### `tde_debris_energy_spread`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result in J/kg.
- Result: `k G M R / r_t^2` in J/kg; it does not depend on the penetration factor.
- Valid inputs: each above 0.

### `tde_fallback_rate_msun_yr`

- Inputs: time_yr, mass_msun, star_mass_msun, star_radius_rsun.
- Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
- Result: the peak times `(t / t_fb)^(-n)`; 0 before `t_fb`.
- Valid inputs: each above 0.

### `tde_fallback_time_yr`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result in Julian years.
- Result: `2 pi G M / (2 d_eps)^(3/2)` in years.
- Valid inputs: each above 0.

### `tde_hills_mass_msun`

- Inputs: star_mass_msun, star_radius_rsun.
- Units: star mass in solar masses, radius in solar radii; result in solar masses.
- Result: the black hole mass at which `r_t = x G M / c^2`, `x` = `hills_critical_radius_rg`, in solar masses; a Newtonian estimate with no spin.
- Valid inputs: each above 0.

### `tde_peak_fallback_eddington_ratio`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result has no unit.
- Result: the peak over `L_Edd / (q c^2)`.
- Valid inputs: each above 0.

### `tde_peak_fallback_rate_msun_yr`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result in solar masses for each year.
- Result: `(n - 1) w m / t_fb` in solar masses for each year.
- Valid inputs: each above 0.

### `tde_penetration_factor`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius.
- Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
- Result: `r_t / r_p`, `r_p` in metres; some papers (for example Lodato, King and Pringle 2009) use the inverse ratio.
- Valid inputs: each above 0.

### `tde_super_eddington_end_time_yr`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result in years.
- Result: `t_fb` times the ratio to the power `1/n`, in years.
- Valid inputs: each above 0; ratio of the peak at least 1, else `OutOfRange(mass_msun)`.

### `tde_tidal_radius`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: masses in solar masses, radius in solar radii; result in metres.
- Result: `R (eta^2 M / m)^(1/3)` in metres.
- Valid inputs: each above 0.

### `tde_tidal_radius_rg`

- Inputs: mass_msun, star_mass_msun, star_radius_rsun.
- Units: as tidal_radius; result has no unit.
- Result: `r_t c^2 / (G M)`.
- Valid inputs: each above 0.

### `binary_chirp_mass_msun`

- Inputs: mass1_msun, mass2_msun.
- Units: masses and result in solar masses.
- Result: `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses; a detector measures this times `(1 + z)`.
- Valid inputs: each mass above 0, else `OutOfRange`.

### `binary_eccentricity_enhancement`

- Inputs: eccentricity.
- Units: no unit.
- Result: `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)`, the orbit average of the radiated power per power of the circular orbit with the same `a`; `da/dt = -(64/5) G^3 m1 m2 M F / (c^5 a^3)`.
- Valid inputs: `0 <= e < 1`, else `OutOfRange(eccentricity)`.

### `binary_merger_time_yr`

- Inputs: mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity.
- Units: masses in solar masses, a in parsec; result in years.
- Result: `T = T_c (1 + sum of three terms c e^n) (1 - e^2)^(7/2)` in years, `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`; at `e = 0` it is `T_c` and does not use the set.
- Valid inputs: masses and `a` above 0, `0 <= e < 1`; warning `outside_calibration` above `e = 0.99999`.

### `binary_stellar_hardening_time_yr`

- Inputs: semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate.
- Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
- Result: `a / abs(da/dt) = sigma / (G rho H a)` in years, `H` defined by `d(1/a)/dt = G rho H / sigma`, no default for `H`.
- Valid inputs: each above 0.

### `gw_background_characteristic_strain`

- Inputs: frequency_hz, amplitude, reference_frequency_hz, spectral_exponent.
- Units: frequencies in hertz; amplitude and result have no unit.
- Result: `h_c = A (f / f_ref)^alpha`.
- Valid inputs: frequencies and amplitude above 0, exponent any finite number.

### `gw_gw_frequency_hz`

- Inputs: orbital_period_yr, redshift.
- Units: period in years (frame of the source), result in hertz.
- Result: `2 / (P (1 + z))` in hertz, the second harmonic; `P` in the frame of the source.
- Valid inputs: period above 0, redshift at least 0.

### `gw_hellings_downs`

- Inputs: separation_rad.
- Units: angle in radians; result has no unit.
- Result: `1/2 - x/4 + (3/2) x ln(x)`, `x = sin^2(angle / 2)`.
- Valid inputs: angle from 0 to pi.

### `gw_strain_amplitude_face_on`

- Inputs: chirp_mass_msun, gw_frequency_hz, distance_mpc.
- Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
- Result: `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)`, each polarisation of a circular binary seen face-on.
- Valid inputs: each above 0.

### `remnant_final_mass_fraction`

- Inputs: mass_ratio, spin1_parallel, spin2_parallel.
- Units: dimensionless.
- Result: `M_f / (m1 + m2) = 1 - E_rad / M`; here `at` has the denominator `(1 + q)^2`.
- Valid inputs: as `final_spin_aligned`.

### `remnant_final_spin`

- Inputs: mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad.
- Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
- Result: the length of `chit + nu l L`, at most 1.
- Valid inputs: spins 0 to 1, tilts 0 to pi, `delta_phi_rad` any finite number.

### `remnant_final_spin_aligned`

- Inputs: mass_ratio, spin1_parallel, spin2_parallel.
- Units: dimensionless; negative is opposite to L.
- Result: the final spin with a sign (negative: opposite to `L`); `at = (chi1 + q^2 chi2) / (1 + q^2)`; 1 with its sign when the formula gives a length above 1.
- Valid inputs: `q` in (0, 1], spins -1 to 1.

### `remnant_qnm_frequency_hz`

- Inputs: mode_key, mass_final_msun, spin_final.
- Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
- Result: `f = F c^3 / (2 pi G M_f)` in hertz, `F = f1 + f2 (1 - j)^f3`.
- Valid inputs: mass above 0, `0 <= spin_final < 1`; warning `outside_calibration` above 0.99.

### `remnant_qnm_quality_factor`

- Inputs: mode_key, spin_final.
- Units: dimensionless.
- Result: `Q = q1 + q2 (1 - j)^q3`; the damping time of the amplitude is `Q / (pi f)`.
- Valid inputs: `0 <= spin_final < 1`; no `_with` form (no constant).

### `remnant_recoil_speed_km_s`

- Inputs: mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad.
- Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
- Result: the recoil speed in km/s; `phase_rad` is the angle `Theta` of the paper: it is not known for a real merger, so the user draws it (the paper takes it uniform from 0 to pi); pi/2 removes the part along `L`.
- Valid inputs: as `final_spin`; `phase_rad` any finite number.

### `orbit_eccentric_anomaly_rad`

- Inputs: mean_anomaly_rad, eccentricity.
- Units: radians.
- Result: the solution `E` of `E - e sin E = m`; `E - m` is periodic in `m`.
- Valid inputs: `m` finite, `0 <= e < 1`.

### `orbit_orbital_period_yr`

- Inputs: mass_msun, semi_major_axis_au.
- Units: mass in solar masses, a in au; result in Julian years.
- Result: `2 pi sqrt(a^3 / (G M))` in years; `M` is the sum of both masses when the second body is not light.
- Valid inputs: both above 0.

### `orbit_radial_velocity_km_s`

- Inputs: mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
- Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
- Result: `dz/dt = K (cos(w + f) + e cos w)` in km/s, positive away from the observer; Newtonian, no light travel time.
- Valid inputs: see the module text.

### `orbit_relativistic_redshift`

- Inputs: mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad.
- Units: mass in solar masses, a in au; result has no dimension.
- Result: `(G M / c^2) (2/r - 1/(2a))`, no dimension, always positive; `c` times it is added to the radial velocity.
- Valid inputs: as above, `E` finite.

### `orbit_roemer_delay_s`

- Inputs: semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
- Units: a in au, angles in radians; result in seconds.
- Result: `z / c` in seconds at emission; positive when the star is farther away than the hole.
- Valid inputs: see the module text.

### `orbit_schwarzschild_precession_rad`

- Inputs: mass_msun, semi_major_axis_au, eccentricity.
- Units: mass in solar masses, a in au; result in radians.
- Result: `6 pi G M / (c^2 a (1 - e^2))` radians per orbit, first post-Newtonian order, no spin.
- Valid inputs: mass, `a` above 0, `0 <= e < 1`.

### `orbit_shapiro_delay_s`

- Inputs: mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad.
- Units: mass in solar masses, angles in radians; result in seconds.
- Result: `-(2 G M / c^3) ln((r - z) / a)` in seconds, relative to a point with `r - z = a`; it can be negative; first order.
- Valid inputs: `NotFinite` when `r - z` is 0 or less.

### `orbit_sky_offset_east_arcsec`

- Inputs: semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad.
- Units: a and result in arcseconds, angles in radians.
- Result: east offset (right ascension times cos(declination)), same arguments.
- Valid inputs: same.

### `orbit_sky_offset_north_arcsec`

- Inputs: semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad.
- Units: a and result in arcseconds, angles in radians.
- Result: north offset in arcseconds.
- Valid inputs: `a` above 0, `0 <= e < 1`, `0 <= i <= pi`, other angles finite.

### `orbit_true_anomaly_rad`

- Inputs: eccentric_anomaly_rad, eccentricity.
- Units: radians.
- Result: `f`, in the same turn as `E`.
- Valid inputs: `E` finite, `0 <= e < 1`.

<<<<<<< HEAD
## C number forms

These C forms have no Perl wrapper:

- `accretion_bondi_accretion_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `accretion_bondi_eigenvalue_f32` (plain): the forms of this language come with its own task
- `accretion_bondi_eigenvalue_i64` (plain): the forms of this language come with its own task
- `accretion_bondi_eigenvalue_ratio` (plain): the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `accretion_bondi_radius_f32` (plain): the forms of this language come with its own task
- `accretion_bondi_radius_i64` (plain): the forms of this language come with its own task
- `accretion_bondi_radius_ratio` (plain): the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_f32` (plain): the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_i64` (plain): the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_ratio` (plain): the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_f32` (plain): the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_i64` (plain): the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_ratio` (plain): the forms of this language come with its own task
- `accretion_thin_disc_flux_f32` (plain): the forms of this language come with its own task
- `accretion_thin_disc_flux_i64` (plain): the forms of this language come with its own task
- `accretion_thin_disc_flux_ratio` (plain): the forms of this language come with its own task
- `accretion_thin_disc_temperature_f32` (plain): the forms of this language come with its own task
- `accretion_thin_disc_temperature_i64` (plain): the forms of this language come with its own task
- `accretion_thin_disc_temperature_ratio` (plain): the forms of this language come with its own task
- `accretion_toomre_q_gas_f32` (plain): the forms of this language come with its own task
- `accretion_toomre_q_gas_i64` (plain): the forms of this language come with its own task
- `accretion_toomre_q_gas_ratio` (plain): the forms of this language come with its own task
- `binary_chirp_mass_msun_f32` (plain): the forms of this language come with its own task
- `binary_chirp_mass_msun_i64` (plain): the forms of this language come with its own task
- `binary_chirp_mass_msun_ratio` (plain): the forms of this language come with its own task
- `binary_eccentricity_enhancement_f32` (plain): the forms of this language come with its own task
- `binary_eccentricity_enhancement_i64` (plain): the forms of this language come with its own task
- `binary_eccentricity_enhancement_ratio` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_f32` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_i64` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_ratio` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_with_f32` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_with_i64` (plain): the forms of this language come with its own task
- `binary_merger_time_yr_with_ratio` (plain): the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_f32` (plain): the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_i64` (plain): the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_ratio` (plain): the forms of this language come with its own task
- `gw_background_characteristic_strain_f32` (plain): the forms of this language come with its own task
- `gw_background_characteristic_strain_i64` (plain): the forms of this language come with its own task
- `gw_background_characteristic_strain_ratio` (plain): the forms of this language come with its own task
- `gw_gw_frequency_hz_f32` (plain): the forms of this language come with its own task
- `gw_gw_frequency_hz_i64` (plain): the forms of this language come with its own task
- `gw_gw_frequency_hz_ratio` (plain): the forms of this language come with its own task
- `gw_hellings_downs_f32` (plain): the forms of this language come with its own task
- `gw_hellings_downs_i64` (plain): the forms of this language come with its own task
- `gw_hellings_downs_ratio` (plain): the forms of this language come with its own task
- `gw_strain_amplitude_face_on_f32` (plain): the forms of this language come with its own task
- `gw_strain_amplitude_face_on_i64` (plain): the forms of this language come with its own task
- `gw_strain_amplitude_face_on_ratio` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_f32` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_i64` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_ratio` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_with_f32` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_with_i64` (plain): the forms of this language come with its own task
- `kerr_gravitational_radius_with_ratio` (plain): the forms of this language come with its own task
- `kerr_horizon_radius_rg_f32` (plain): the forms of this language come with its own task
- `kerr_horizon_radius_rg_i64` (plain): the forms of this language come with its own task
- `kerr_horizon_radius_rg_ratio` (plain): the forms of this language come with its own task
- `kerr_isco_efficiency_f32` (plain): the forms of this language come with its own task
- `kerr_isco_efficiency_i64` (plain): the forms of this language come with its own task
- `kerr_isco_efficiency_ratio` (plain): the forms of this language come with its own task
- `kerr_isco_radius_rg_f32` (plain): the forms of this language come with its own task
- `kerr_isco_radius_rg_i64` (plain): the forms of this language come with its own task
- `kerr_isco_radius_rg_ratio` (plain): the forms of this language come with its own task
- `kerr_orbit_specific_energy_f32` (plain): the forms of this language come with its own task
- `kerr_orbit_specific_energy_i64` (plain): the forms of this language come with its own task
- `kerr_orbit_specific_energy_ratio` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_f32` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_i64` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_ratio` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_f32` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_i64` (plain): the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_ratio` (plain): the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_f32` (plain): the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_i64` (plain): the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_ratio` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_f32` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_i64` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_ratio` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_f32` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_i64` (plain): the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_ratio` (plain): the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_f32` (plain): the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_i64` (plain): the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_ratio` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_f32` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_i64` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_ratio` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_f32` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_i64` (plain): the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_ratio` (plain): the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_f32` (plain): the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_i64` (plain): the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_ratio` (plain): the forms of this language come with its own task
- `orbit_orbital_period_yr_f32` (plain): the forms of this language come with its own task
- `orbit_orbital_period_yr_i64` (plain): the forms of this language come with its own task
- `orbit_orbital_period_yr_ratio` (plain): the forms of this language come with its own task
- `orbit_radial_velocity_km_s_f32` (plain): the forms of this language come with its own task
- `orbit_radial_velocity_km_s_i64` (plain): the forms of this language come with its own task
- `orbit_radial_velocity_km_s_ratio` (plain): the forms of this language come with its own task
- `orbit_relativistic_redshift_f32` (plain): the forms of this language come with its own task
- `orbit_relativistic_redshift_i64` (plain): the forms of this language come with its own task
- `orbit_relativistic_redshift_ratio` (plain): the forms of this language come with its own task
- `orbit_roemer_delay_s_f32` (plain): the forms of this language come with its own task
- `orbit_roemer_delay_s_i64` (plain): the forms of this language come with its own task
- `orbit_roemer_delay_s_ratio` (plain): the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_f32` (plain): the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_i64` (plain): the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_ratio` (plain): the forms of this language come with its own task
- `orbit_shapiro_delay_s_f32` (plain): the forms of this language come with its own task
- `orbit_shapiro_delay_s_i64` (plain): the forms of this language come with its own task
- `orbit_shapiro_delay_s_ratio` (plain): the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_f32` (plain): the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_i64` (plain): the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_ratio` (plain): the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_f32` (plain): the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_i64` (plain): the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_ratio` (plain): the forms of this language come with its own task
- `orbit_true_anomaly_rad_f32` (plain): the forms of this language come with its own task
- `orbit_true_anomaly_rad_i64` (plain): the forms of this language come with its own task
- `orbit_true_anomaly_rad_ratio` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_f32` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_i64` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_ratio` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_with_f32` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_with_i64` (plain): the forms of this language come with its own task
- `remnant_final_mass_fraction_with_ratio` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_f32` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_i64` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_ratio` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_with_f32` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_with_i64` (plain): the forms of this language come with its own task
- `remnant_final_spin_aligned_with_ratio` (plain): the forms of this language come with its own task
- `remnant_final_spin_f32` (plain): the forms of this language come with its own task
- `remnant_final_spin_i64` (plain): the forms of this language come with its own task
- `remnant_final_spin_ratio` (plain): the forms of this language come with its own task
- `remnant_final_spin_with_f32` (plain): the forms of this language come with its own task
- `remnant_final_spin_with_i64` (plain): the forms of this language come with its own task
- `remnant_final_spin_with_ratio` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_f32` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_i64` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_ratio` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_f32` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_i64` (plain): the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_ratio` (plain): the forms of this language come with its own task
- `remnant_qnm_quality_factor_f32` (plain): the forms of this language come with its own task
- `remnant_qnm_quality_factor_i64` (plain): the forms of this language come with its own task
- `remnant_qnm_quality_factor_ratio` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_f32` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_i64` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_ratio` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_f32` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_i64` (plain): the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_ratio` (plain): the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_f32` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_i64` (plain): the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_ratio` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_f32` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_i64` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_ratio` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_with_f32` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_with_i64` (plain): the forms of this language come with its own task
- `subgrid_density_boost_factor_with_ratio` (plain): the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_f32` (plain): the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_i64` (plain): the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_ratio` (plain): the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_f32` (plain): the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_i64` (plain): the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_ratio` (plain): the forms of this language come with its own task
- `tde_debris_energy_spread_f32` (plain): the forms of this language come with its own task
- `tde_debris_energy_spread_i64` (plain): the forms of this language come with its own task
- `tde_debris_energy_spread_ratio` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_f32` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_i64` (plain): the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_ratio` (plain): the forms of this language come with its own task
- `tde_fallback_time_yr_f32` (plain): the forms of this language come with its own task
- `tde_fallback_time_yr_i64` (plain): the forms of this language come with its own task
- `tde_fallback_time_yr_ratio` (plain): the forms of this language come with its own task
- `tde_hills_mass_msun_f32` (plain): the forms of this language come with its own task
- `tde_hills_mass_msun_i64` (plain): the forms of this language come with its own task
- `tde_hills_mass_msun_ratio` (plain): the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_f32` (plain): the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_i64` (plain): the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_ratio` (plain): the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_f32` (plain): the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_i64` (plain): the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_ratio` (plain): the forms of this language come with its own task
- `tde_penetration_factor_f32` (plain): the forms of this language come with its own task
- `tde_penetration_factor_i64` (plain): the forms of this language come with its own task
- `tde_penetration_factor_ratio` (plain): the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_f32` (plain): the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_i64` (plain): the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_ratio` (plain): the forms of this language come with its own task
- `tde_tidal_radius_f32` (plain): the forms of this language come with its own task
- `tde_tidal_radius_i64` (plain): the forms of this language come with its own task
- `tde_tidal_radius_ratio` (plain): the forms of this language come with its own task
- `tde_tidal_radius_rg_f32` (plain): the forms of this language come with its own task
- `tde_tidal_radius_rg_i64` (plain): the forms of this language come with its own task
- `tde_tidal_radius_rg_ratio` (plain): the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_f32` (plain): the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_i64` (plain): the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_ratio` (plain): the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_f32` (plain): the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_i64` (plain): the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_ratio` (plain): the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_f32` (plain): the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_i64` (plain): the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_ratio` (plain): the forms of this language come with its own task
=======
### `batch_horizon_radius_rg`

- Inputs: spin (array references of equal length).
- Result: an array reference of values in input order.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_isco_radius_rg`

- Inputs: spin (array references of equal length).
- Result: an array reference of values in input order.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_photon_orbit_radius_rg`

- Inputs: spin (array references of equal length).
- Result: an array reference of values in input order.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_isco_efficiency`

- Inputs: spin (array references of equal length).
- Result: an array reference of values in input order.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_orbital_frequency_hz_with`

- Inputs: mass_msun, spin, radius_rg (array references of equal length).
- Result: an array reference of values in input order.
- Options: `settings`, as for the scalar call.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_gw_frequency_hz_with`

- Inputs: orbital_period_yr, redshift (array references of equal length).
- Result: an array reference of values in input order.
- Options: `settings`, as for the scalar call.
- Errors: an invalid element raises the same exception as the scalar call.

### `batch_strain_amplitude_face_on_with`

- Inputs: chirp_mass_msun, gw_frequency_hz, distance_mpc (array references of equal length).
- Result: an array reference of values in input order.
- Options: `settings`, as for the scalar call.
- Errors: an invalid element raises the same exception as the scalar call.
>>>>>>> 9f908e60c87ebc87a93a07609358a18be96aba66

<!-- functions:end -->

## Release notes

- 0.001: first version. One Perl function for each function of the C library, with `std_dev`, `correlation` and
  `settings`, the settings functions, and the error and uncertain result objects.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
