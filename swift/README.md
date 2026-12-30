<!-- user-page -->
# ricemath-blackhole for Swift

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Swift package `RiceMathBlackhole` for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid
models, tidal disruption, binaries, gravitational waves, remnants and orbits. The package calls the C library of
ricemath-blackhole. It has no other dependency. A Swift result has the same bits as the result of the C library.

This release is for Swift 6 on Linux. The parts for iPhone and Mac are not in this release.

## Install

You need Swift 6 on Linux, Rust with cargo, and a C library file. Build the C library, then use the `swift/`
folder as a path dependency:

```sh
cargo build --release -p ricemath-blackhole-capi
```

```swift
// In Package.swift of your program:
dependencies: [.package(path: "../ricemath-blackhole/swift")],
targets: [.executableTarget(name: "App", dependencies: [
    .product(name: "RiceMathBlackhole", package: "swift")
])]
```

When you build your program, tell the linker where the C library is, and where the program finds it when it runs:

```sh
swift build -Xlinker -L../ricemath-blackhole/target/release \
    -Xlinker -rpath -Xlinker ../ricemath-blackhole/target/release
```

The package is not on a package index. Use the path dependency.

## Example

```swift
import RiceMathBlackhole

print(try Blackhole.kerr_isco_radius_rg(0.5))
let r = try Blackhole.kerr_isco_radius_rg_u(Measured(0.5, stdDev: 0.01))
print("\(r.value) +- \(r.stdDev)")
do {
    _ = try Blackhole.kerr_isco_radius_rg(2.0)
} catch let error as BlackholeError {
    print("\(error.kind) \(error.argument)")
}
```

```text
4.233002529530825
4.233002529530825 +- 0.03914788803437801
outOfRange spin
```

Each function is a static function of `Blackhole`. The name is the module and the function, for example
`kerr_isco_radius_rg`. The plain form takes `Double` or `Float` and gives the same type. The input of a mode
function (a quasinormal mode) starts with the key of the mode, a `String`.

## Errors

A wrong input makes the function throw `BlackholeError`. It has `kind` (the enum `BlackholeErrorKind`, for example
`outOfRange` or `notFinite`), `argument` (the name of the wrong argument), `reason` and, for a config text,
`line` (the first line is 1). A call that fails changes nothing. Use `do` and `catch let error as BlackholeError`.

## Results with a standard deviation

Give an input with its standard deviation as `Measured(value, stdDev: sd)`. The function with the suffix `_u`
takes `Measured` arguments and gives an `Uncertain` with `value`, `stdDev` and `warning`. The `warning` is `nil` or
a note with `kind` (`nearLimit` or `outsideCalibration`) and `input` (the name of the input that causes it). A
result with a note is still a result: read the note before you use the number. `Uncertain` has `measured`, so a
result can be the input of the next call. The function with the suffix `_propagate` takes the arrays `values` and
`stdDevs` and an optional `correlation` matrix (row by row). It gives a `Propagated` with `result` and `gradient`
(the partial derivative of the value for each input).

## Settings

A function that uses a constant of a paper has a second form with a `Settings` value as the first argument. A call
without `Settings` uses the default settings of the process. `Settings.defaults()` makes the defaults of the
library. See `docs/pages/settings.md` for the keys.

## Batch calls

A function with the prefix `batch_` takes arrays of the same length and gives one result for each row. It throws
when the arrays have different lengths.

## Functions

Each line is one function. The `Double` and `Float` forms, the form with `Settings` (marked "settings"), and the
forms with a standard deviation (`_u` and `_propagate`) share the line. The formulas, units and ranges are the words
of `docs/pages/functions.md`.

<!-- functions -->

### Module `kerr`

- `kerr_gravitational_radius(mass_msun)` (Double, Float, settings, _u, _propagate): r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. Result: `Double`.
- `kerr_horizon_radius_rg(spin)` (Double, Float, _u, _propagate): 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. Result: `Double`.
- `kerr_isco_efficiency(spin)` (Double, Float, _u, _propagate): 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. Result: `Double`.
- `kerr_isco_radius_rg(spin)` (Double, Float, _u, _propagate): r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. Result: `Double`.
- `kerr_orbit_specific_energy(spin, radius_rg)` (Double, Float, _u, _propagate): (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. Result: `Double`.
- `kerr_orbital_frequency_hz(mass_msun, spin, radius_rg)` (Double, Float, settings, _u, _propagate): c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `Double`.
- `kerr_photon_orbit_radius_rg(spin)` (Double, Float, _u, _propagate): 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. Result: `Double`.
- `kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg)` (Double, Float, settings, _u, _propagate): orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `Double`.
- `kerr_spin_from_isco_efficiency(efficiency)` (Double, Float, _u, _propagate): r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. Result: `Double`.
- `kerr_vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg)` (Double, Float, settings, _u, _propagate): orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `Double`.

### Module `accretion`

- `accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index)` (Double, Float, settings, _u, _propagate): Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. Result: `Double`.
- `accretion_bondi_eigenvalue(adiabatic_index)` (Double, Float, _u, _propagate): ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. Result: `Double`.
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed)` (Double, Float, settings, _u, _propagate): Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: `Double`.
- `accretion_bondi_radius(mass_msun, sound_speed)` (Double, Float, settings, _u, _propagate): R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. Result: `Double`.
- `accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio)` (Double, Float, settings, _u, _propagate): t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. Result: `Double`.
- `accretion_eddington_accretion_rate_msun_yr(mass_msun)` (Double, Float, settings, _u, _propagate): Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. Result: `Double`.
- `accretion_eddington_luminosity_erg_s(mass_msun)` (Double, Float, settings, _u, _propagate): L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. Result: `Double`.
- `accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)` (Double, Float, settings, _u, _propagate): F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. Result: `Double`.
- `accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg)` (Double, Float, settings, _u, _propagate): T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. Result: `Double`.
- `accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density)` (Double, Float, settings, _u, _propagate): Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. Result: `Double`.

### Module `winds`

- `winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index)` (Double, Float, settings, _u, _propagate): v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. Result: `Double`.
- `winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio)` (Double, Float, settings, _u, _propagate): v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. Result: `Double`.
- `winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction)` (Double, Float, settings, _u, _propagate): M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. Result: `Double`.

### Module `subgrid`

- `subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr)` (Double, Float, settings, _u, _propagate): (1 - eps_r) Mdot. Units: solar masses for each year. Result: `Double`.
- `subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor)` (Double, Float, settings, _u, _propagate): min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: `Double`.
- `subgrid_density_boost_factor(hydrogen_density_cm3)` (Double, Float, settings, _u, _propagate): 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. Result: `Double`.
- `subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter)` (Double, Float, _u, _propagate): min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. Result: `Double`.
- `subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr)` (Double, Float, settings, _u, _propagate): eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. Result: `Double`.

### Module `tde`

- `tde_debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. Result: `Double`.
- `tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. Result: `Double`.
- `tde_fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. Result: `Double`.
- `tde_hills_mass_msun(star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. Result: `Double`.
- `tde_peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. Result: `Double`.
- `tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. Result: `Double`.
- `tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius)` (Double, Float, settings, _u, _propagate): beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. Result: `Double`.
- `tde_super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. Result: `Double`.
- `tde_tidal_radius(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. Result: `Double`.
- `tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun)` (Double, Float, settings, _u, _propagate): r_t c^2 / (G M). Units: as tidal_radius; result has no unit. Result: `Double`.

### Module `binary`

- `binary_chirp_mass_msun(mass1_msun, mass2_msun)` (Double, Float, _u, _propagate): Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. Result: `Double`.
- `binary_eccentricity_enhancement(eccentricity)` (Double, Float, _u, _propagate): F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. Result: `Double`.
- `binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity)` (Double, Float, settings, _u, _propagate): T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. Result: `Double`.
- `binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate)` (Double, Float, settings, _u, _propagate): a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. Result: `Double`.

### Module `gw`

- `gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent)` (Double, Float, _u, _propagate): h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. Result: `Double`.
- `gw_gw_frequency_hz(orbital_period_yr, redshift)` (Double, Float, settings, _u, _propagate): f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. Result: `Double`.
- `gw_hellings_downs(separation_rad)` (Double, Float, _u, _propagate): Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. Result: `Double`.
- `gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc)` (Double, Float, settings, _u, _propagate): h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Result: `Double`.

### Module `remnant`

- `remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel)` (Double, Float, settings, _u, _propagate): M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. Result: `Double`.
- `remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad)` (Double, Float, settings, _u, _propagate): chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). Result: `Double`.
- `remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel)` (Double, Float, settings, _u, _propagate): a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. Result: `Double`.
- `remnant_qnm_frequency_hz(modeKey, mass_final_msun, spin_final)` (Double, Float, settings, _u, _propagate): f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. Result: `Double`.
- `remnant_qnm_quality_factor(modeKey, spin_final)` (Double, Float, _u, _propagate): Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. Result: `Double`.
- `remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad)` (Double, Float, settings, _u, _propagate): v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). Result: `Double`.

### Module `orbit`

- `orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity)` (Double, Float, _u, _propagate): E - e sin E = m. Units: radians. Result: `Double`.
- `orbit_orbital_period_yr(mass_msun, semi_major_axis_au)` (Double, Float, settings, _u, _propagate): P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. Result: `Double`.
- `orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` (Double, Float, settings, _u, _propagate): dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. Result: `Double`.
- `orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad)` (Double, Float, settings, _u, _propagate): z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. Result: `Double`.
- `orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` (Double, Float, settings, _u, _propagate): delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. Result: `Double`.
- `orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity)` (Double, Float, settings, _u, _propagate): d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. Result: `Double`.
- `orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad)` (Double, Float, settings, _u, _propagate): delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. Result: `Double`.
- `orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)` (Double, Float, _u, _propagate): east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. Result: `Double`.
- `orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad)` (Double, Float, _u, _propagate): north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. Result: `Double`.
- `orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity)` (Double, Float, _u, _propagate): f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. Result: `Double`.

### Batch calls

- `batch_horizon_radius_rg(spin)`: one result for each row of the arrays; the arrays have the same length. 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. Result: `[Double]`.
- `batch_isco_radius_rg(spin)`: one result for each row of the arrays; the arrays have the same length. r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. Result: `[Double]`.
- `batch_photon_orbit_radius_rg(spin)`: one result for each row of the arrays; the arrays have the same length. 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. Result: `[Double]`.
- `batch_isco_efficiency(spin)`: one result for each row of the arrays; the arrays have the same length. 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. Result: `[Double]`.
- `batch_orbital_frequency_hz(mass_msun, spin, radius_rg)` (settings): one result for each row of the arrays; the arrays have the same length. c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `[Double]`.
- `batch_gw_frequency_hz(orbital_period_yr, redshift)` (settings): one result for each row of the arrays; the arrays have the same length. f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. Result: `[Double]`.
- `batch_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc)` (settings): one result for each row of the arrays; the arrays have the same length. h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Result: `[Double]`.

### Settings

- `Settings()` and `Settings.defaults()`: the settings with the defaults of the library.
- `settings.get(key)`: a `Measured` with the value and the standard deviation of one setting.
- `settings.set(key, value:, stdDev:)` and `settings.set(key, numerator:, denominator:)`: change one setting (an exact fraction in the second form).
- `settings.setNamed(key, setKey:)`: set a setting to a named set of values.
- `settings.applyYaml(text)` and `settings.applyEnvironment(environment)`: apply a YAML text or the variables `RICEMATH_BLACKHOLE_*`; the result is the number of settings used.
- `settings.yaml()`, `settings.fingerprint()` and `settings.validate()`: write the settings as YAML, give a number for the same settings, and check them.
- `Settings.infoCount()` and `Settings.info(index)`: the number of settings and the description of one (key, unit, citation, locator, text, exact).

<!-- end functions -->

## Release notes

- First version: all functions of the C header, the forms `_u` and `_propagate`, the batch calls, the settings calls,
  and the error `BlackholeError`. Swift 6 on Linux only.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
