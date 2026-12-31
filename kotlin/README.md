<!-- user-page -->
# ricemath-blackhole for Kotlin

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Kotlin package `com.ricemath.blackhole.kotlin` for black hole astrophysics: Kerr orbits, accretion, winds,
sub-grid models, tidal disruption, binaries, gravitational waves, remnants and orbits. It is a thin layer over the
Java package of this library. It does no calculation of its own and makes no native call of its own. It adds named
arguments, default arguments and KDoc. It runs on the desktop and server JVM with Java 22 or later. It does not
run on Android.

## Install

You need Java 22 or later, `kotlinc` and a C library file. Build the C library, then build the package from the
source folder with `javac` and `kotlinc`:

```sh
cargo build --release -p ricemath-blackhole-capi
javac --release 22 -d out/java $(find java/src java/generated -name '*.java')
kotlinc -jvm-target 22 -cp out/java -d out/kotlin.jar kotlin/src/main/kotlin Example.kt
```

Run your program with `out/java`, `out/kotlin.jar` and `kotlin-stdlib.jar` on the class path. Give the C library
file and allow native access:

```sh
java --enable-native-access=ALL-UNNAMED -Dricemath.blackhole.lib=target/release/libricemath_blackhole_capi.so \
  -cp out/java:out/kotlin.jar:kotlin-stdlib.jar ExampleKt
```

## Example

```kotlin
import com.ricemath.blackhole.kotlin.BlackholeException
import com.ricemath.blackhole.kotlin.Measured
import com.ricemath.blackhole.kotlin.kerr_isco_radius_rg
import com.ricemath.blackhole.kotlin.kerr_isco_radius_rg_u

fun main() {
    println(kerr_isco_radius_rg(spin = 0.5))
    val r = kerr_isco_radius_rg_u(spin = Measured(0.5, 0.01))
    println("${r.value} +- ${r.stdDev}")
    try {
        kerr_isco_radius_rg(spin = 2.0)
    } catch (e: BlackholeException) {
        println("${e.kind()} ${e.argument()}")
    }
}
```

```text
4.233002529530825
4.233002529530825 +- 0.03914788803437801
OutOfRange spin
```

Each function is a top-level function with the name of the C function without the prefix, for example
`kerr_isco_radius_rg`. All numbers are `Double`. A function that needs a quasinormal mode takes the key of the mode
(a `String`) as its first argument. A function that uses a constant of a paper has the optional argument
`settings`; when you give none, the default settings are used.

## Errors

A wrong input throws `BlackholeException`. Your program goes on. Read `kind()` (for example `OutOfRange` or
`NotFinite`), `argument()` (the name of the wrong argument), `reason()` and, for a config text, `line()` (the first
line is 1). A call that fails changes nothing.

## Uncertain numbers

Give an input with its standard deviation as `Measured(value, stdDev)`. The function with the suffix `_u` takes
`Measured` arguments and returns an `Uncertain` with `value`, `stdDev`, `warning` (null, or a `Warning` with `kind`
and `input`) and `gradient`. The note `warning` tells you when an input is near a limit of the formula
(`NearLimit`) or outside the range of its calibration (`OutsideCalibration`). `Uncertain.measured()` makes the
input of the next call. The function with the suffix `_propagate` takes the arrays `values` and `stdDevs` and a
`correlation` matrix (null for no correlation). Its `gradient` has the partial derivatives of the result for each
input.

## Settings

`Settings` is the class of the Java package. `Settings.defaults()`, `Settings.fromFile(path)` and
`Settings.fromEnv(System.getenv())` make settings. `settings.get(key)`, `settings.set(key, value, stdDev)` and
`settings.yaml()` read and change them. See `docs/pages/settings.md` for the keys.

## Functions

Each function has the plain form. The forms `_u` and `_propagate` give an uncertain result. The form `settings`
has the optional argument `settings`. The formulas, units and ranges are the words of `docs/pages/functions.md`.
A call for a whole column (`batch_`) is not in this package; the last table gives the reason for each call that
this package does not have.

<!-- functions -->

### Module `kerr`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `kerr_gravitational_radius` | mass_msun: Double | `Double` | plain, settings, _u, _propagate | r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. |
| `kerr_horizon_radius_rg` | spin: Double | `Double` | plain, _u, _propagate | 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. |
| `kerr_isco_efficiency` | spin: Double | `Double` | plain, _u, _propagate | 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. |
| `kerr_isco_radius_rg` | spin: Double | `Double` | plain, _u, _propagate | r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for \|a\| &lt;= 99/100. Units: spin has no unit; result in G M / c^2. |
| `kerr_orbit_specific_energy` | spin: Double, radius_rg: Double | `Double` | plain, _u, _propagate | (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. |
| `kerr_orbital_frequency_hz` | mass_msun: Double, spin: Double, radius_rg: Double | `Double` | plain, settings, _u, _propagate | c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. |
| `kerr_photon_orbit_radius_rg` | spin: Double | `Double` | plain, _u, _propagate | 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. |
| `kerr_radial_epicyclic_frequency_hz` | mass_msun: Double, spin: Double, radius_rg: Double | `Double` | plain, settings, _u, _propagate | orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. |
| `kerr_spin_from_isco_efficiency` | efficiency: Double | `Double` | plain, _u, _propagate | r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. |
| `kerr_vertical_epicyclic_frequency_hz` | mass_msun: Double, spin: Double, radius_rg: Double | `Double` | plain, settings, _u, _propagate | orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. |

### Module `accretion`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `accretion_bondi_accretion_rate_msun_yr` | mass_msun: Double, density: Double, sound_speed: Double, adiabatic_index: Double | `Double` | plain, settings, _u, _propagate | Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. |
| `accretion_bondi_eigenvalue` | adiabatic_index: Double | `Double` | plain, _u, _propagate | ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. |
| `accretion_bondi_hoyle_lyttleton_rate_msun_yr` | mass_msun: Double, density: Double, sound_speed: Double, relative_speed: Double | `Double` | plain, settings, _u, _propagate | Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. |
| `accretion_bondi_radius` | mass_msun: Double, sound_speed: Double | `Double` | plain, settings, _u, _propagate | R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. |
| `accretion_disc_viscous_time_yr` | mass_msun: Double, radius_rg: Double, viscosity_alpha: Double, aspect_ratio: Double | `Double` | plain, settings, _u, _propagate | t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. |
| `accretion_eddington_accretion_rate_msun_yr` | mass_msun: Double | `Double` | plain, settings, _u, _propagate | Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. |
| `accretion_eddington_luminosity_erg_s` | mass_msun: Double | `Double` | plain, settings, _u, _propagate | L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. |
| `accretion_thin_disc_flux` | mass_msun: Double, accretion_rate_msun_yr: Double, radius_rg: Double, inner_radius_rg: Double | `Double` | plain, settings, _u, _propagate | F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. |
| `accretion_thin_disc_temperature` | mass_msun: Double, accretion_rate_msun_yr: Double, radius_rg: Double, inner_radius_rg: Double | `Double` | plain, settings, _u, _propagate | T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. |
| `accretion_toomre_q_gas` | sound_speed: Double, epicyclic_frequency: Double, surface_density: Double | `Double` | plain, settings, _u, _propagate | Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. |

### Module `winds`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `winds_energy_driven_outflow_speed_km_s` | velocity_dispersion_km_s: Double, eddington_ratio: Double, gas_fraction_ratio: Double, adiabatic_index: Double | `Double` | plain, settings, _u, _propagate | v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. |
| `winds_energy_driven_shell_speed_km_s` | velocity_dispersion_km_s: Double, eddington_ratio: Double, gas_fraction_ratio: Double | `Double` | plain, settings, _u, _propagate | v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. |
| `winds_momentum_driven_critical_mass_msun` | velocity_dispersion_km_s: Double, gas_fraction: Double | `Double` | plain, settings, _u, _propagate | M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. |

### Module `subgrid`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `subgrid_black_hole_growth_rate_msun_yr` | accretion_rate_msun_yr: Double | `Double` | plain, settings, _u, _propagate | (1 - eps_r) Mdot. Units: solar masses for each year. |
| `subgrid_capped_bondi_rate_msun_yr` | mass_msun: Double, density: Double, sound_speed: Double, relative_speed: Double, boost_factor: Double | `Double` | plain, settings, _u, _propagate | min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. |
| `subgrid_density_boost_factor` | hydrogen_density_cm3: Double | `Double` | plain, settings, _u, _propagate | 1 for n &lt;= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. |
| `subgrid_rotation_limited_accretion_factor` | sound_speed: Double, rotation_speed: Double, viscosity_parameter: Double | `Double` | plain, _u, _propagate | min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. |
| `subgrid_thermal_feedback_power_erg_s` | accretion_rate_msun_yr: Double | `Double` | plain, settings, _u, _propagate | eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. |

### Module `tde`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `tde_debris_energy_spread` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. |
| `tde_fallback_rate_msun_yr` | time_yr: Double, mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | h(t) = peak (t / t_fb)^(-n) for t &gt;= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. |
| `tde_fallback_time_yr` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. |
| `tde_hills_mass_msun` | star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. |
| `tde_peak_fallback_eddington_ratio` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. |
| `tde_peak_fallback_rate_msun_yr` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. |
| `tde_penetration_factor` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double, pericentre_radius: Double | `Double` | plain, settings, _u, _propagate | beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. |
| `tde_super_eddington_end_time_yr` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. |
| `tde_tidal_radius` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. |
| `tde_tidal_radius_rg` | mass_msun: Double, star_mass_msun: Double, star_radius_rsun: Double | `Double` | plain, settings, _u, _propagate | r_t c^2 / (G M). Units: as tidal_radius; result has no unit. |

### Module `binary`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `binary_chirp_mass_msun` | mass1_msun: Double, mass2_msun: Double | `Double` | plain, _u, _propagate | Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. |
| `binary_eccentricity_enhancement` | eccentricity: Double | `Double` | plain, _u, _propagate | F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. |
| `binary_merger_time_yr` | mass1_msun: Double, mass2_msun: Double, semi_major_axis_pc: Double, eccentricity: Double | `Double` | plain, settings, _u, _propagate | T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. |
| `binary_stellar_hardening_time_yr` | semi_major_axis_pc: Double, stellar_density_msun_pc3: Double, velocity_dispersion_km_s: Double, hardening_rate: Double | `Double` | plain, settings, _u, _propagate | a / \|da/dt\| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. |

### Module `gw`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `gw_background_characteristic_strain` | frequency_hz: Double, amplitude: Double, reference_frequency_hz: Double, spectral_exponent: Double | `Double` | plain, _u, _propagate | h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. |
| `gw_gw_frequency_hz` | orbital_period_yr: Double, redshift: Double | `Double` | plain, settings, _u, _propagate | f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. |
| `gw_hellings_downs` | separation_rad: Double | `Double` | plain, _u, _propagate | Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. |
| `gw_strain_amplitude_face_on` | chirp_mass_msun: Double, gw_frequency_hz: Double, distance_mpc: Double | `Double` | plain, settings, _u, _propagate | h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. |

### Module `remnant`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `remnant_final_mass_fraction` | mass_ratio: Double, spin1_parallel: Double, spin2_parallel: Double | `Double` | plain, settings, _u, _propagate | M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. |
| `remnant_final_spin` | mass_ratio: Double, spin1: Double, spin2: Double, tilt1_rad: Double, tilt2_rad: Double, delta_phi_rad: Double | `Double` | plain, settings, _u, _propagate | chi_f = min(1, \|chit + nu l L\|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). |
| `remnant_final_spin_aligned` | mass_ratio: Double, spin1_parallel: Double, spin2_parallel: Double | `Double` | plain, settings, _u, _propagate | a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; \|a\| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. |
| `remnant_qnm_frequency_hz` | modeKey: String, mass_final_msun: Double, spin_final: Double | `Double` | plain, settings, _u, _propagate | f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. |
| `remnant_qnm_quality_factor` | modeKey: String, spin_final: Double | `Double` | plain, _u, _propagate | Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. |
| `remnant_recoil_speed_km_s` | mass_ratio: Double, spin1: Double, spin2: Double, tilt1_rad: Double, tilt2_rad: Double, delta_phi_rad: Double, phase_rad: Double | `Double` | plain, settings, _u, _propagate | v = \|(vm + vs cos(zeta), vs sin(zeta), vp)\|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). |

### Module `orbit`

| Function | Inputs | Result | Forms | Formula and units |
|---|---|---|---|---|
| `orbit_eccentric_anomaly_rad` | mean_anomaly_rad: Double, eccentricity: Double | `Double` | plain, _u, _propagate | E - e sin E = m. Units: radians. |
| `orbit_orbital_period_yr` | mass_msun: Double, semi_major_axis_au: Double | `Double` | plain, settings, _u, _propagate | P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. |
| `orbit_radial_velocity_km_s` | mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double | `Double` | plain, settings, _u, _propagate | dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. |
| `orbit_relativistic_redshift` | mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double, eccentric_anomaly_rad: Double | `Double` | plain, settings, _u, _propagate | z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. |
| `orbit_roemer_delay_s` | semi_major_axis_au: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double | `Double` | plain, settings, _u, _propagate | delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. |
| `orbit_schwarzschild_precession_rad` | mass_msun: Double, semi_major_axis_au: Double, eccentricity: Double | `Double` | plain, settings, _u, _propagate | d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. |
| `orbit_shapiro_delay_s` | mass_msun: Double, eccentricity: Double, inclination_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double | `Double` | plain, settings, _u, _propagate | delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. |
| `orbit_sky_offset_east_arcsec` | semi_major_axis_arcsec: Double, eccentricity: Double, inclination_rad: Double, node_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double | `Double` | plain, _u, _propagate | east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. |
| `orbit_sky_offset_north_arcsec` | semi_major_axis_arcsec: Double, eccentricity: Double, inclination_rad: Double, node_rad: Double, pericentre_rad: Double, eccentric_anomaly_rad: Double | `Double` | plain, _u, _propagate | north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. |
| `orbit_true_anomaly_rad` | eccentric_anomaly_rad: Double, eccentricity: Double | `Double` | plain, _u, _propagate | f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. |

### Calls that this package does not have

| Function | Reason |
|---|---|
| `accretion_bondi_accretion_rate_msun_yr_f32` | the forms of this language come with its own task |
| `accretion_bondi_accretion_rate_msun_yr_i64` | the forms of this language come with its own task |
| `accretion_bondi_accretion_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `accretion_bondi_eigenvalue_f32` | the forms of this language come with its own task |
| `accretion_bondi_eigenvalue_i64` | the forms of this language come with its own task |
| `accretion_bondi_eigenvalue_ratio` | the forms of this language come with its own task |
| `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32` | the forms of this language come with its own task |
| `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64` | the forms of this language come with its own task |
| `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `accretion_bondi_radius_f32` | the forms of this language come with its own task |
| `accretion_bondi_radius_i64` | the forms of this language come with its own task |
| `accretion_bondi_radius_ratio` | the forms of this language come with its own task |
| `accretion_disc_viscous_time_yr_f32` | the forms of this language come with its own task |
| `accretion_disc_viscous_time_yr_i64` | the forms of this language come with its own task |
| `accretion_disc_viscous_time_yr_ratio` | the forms of this language come with its own task |
| `accretion_eddington_accretion_rate_msun_yr_f32` | the forms of this language come with its own task |
| `accretion_eddington_accretion_rate_msun_yr_i64` | the forms of this language come with its own task |
| `accretion_eddington_accretion_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `accretion_eddington_luminosity_erg_s_f32` | the forms of this language come with its own task |
| `accretion_eddington_luminosity_erg_s_i64` | the forms of this language come with its own task |
| `accretion_eddington_luminosity_erg_s_ratio` | the forms of this language come with its own task |
| `accretion_thin_disc_flux_f32` | the forms of this language come with its own task |
| `accretion_thin_disc_flux_i64` | the forms of this language come with its own task |
| `accretion_thin_disc_flux_ratio` | the forms of this language come with its own task |
| `accretion_thin_disc_temperature_f32` | the forms of this language come with its own task |
| `accretion_thin_disc_temperature_i64` | the forms of this language come with its own task |
| `accretion_thin_disc_temperature_ratio` | the forms of this language come with its own task |
| `accretion_toomre_q_gas_f32` | the forms of this language come with its own task |
| `accretion_toomre_q_gas_i64` | the forms of this language come with its own task |
| `accretion_toomre_q_gas_ratio` | the forms of this language come with its own task |
| `batch_gw_frequency_hz` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_horizon_radius_rg` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_isco_efficiency` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_isco_radius_rg` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_orbital_frequency_hz` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_photon_orbit_radius_rg` | The Java package has no call for a whole column; call the function in a loop. |
| `batch_strain_amplitude_face_on` | The Java package has no call for a whole column; call the function in a loop. |
| `binary_chirp_mass_msun_f32` | the forms of this language come with its own task |
| `binary_chirp_mass_msun_i64` | the forms of this language come with its own task |
| `binary_chirp_mass_msun_ratio` | the forms of this language come with its own task |
| `binary_eccentricity_enhancement_f32` | the forms of this language come with its own task |
| `binary_eccentricity_enhancement_i64` | the forms of this language come with its own task |
| `binary_eccentricity_enhancement_ratio` | the forms of this language come with its own task |
| `binary_merger_time_yr_f32` | the forms of this language come with its own task |
| `binary_merger_time_yr_i64` | the forms of this language come with its own task |
| `binary_merger_time_yr_ratio` | the forms of this language come with its own task |
| `binary_merger_time_yr_with_f32` | the forms of this language come with its own task |
| `binary_merger_time_yr_with_i64` | the forms of this language come with its own task |
| `binary_merger_time_yr_with_ratio` | the forms of this language come with its own task |
| `binary_stellar_hardening_time_yr_f32` | the forms of this language come with its own task |
| `binary_stellar_hardening_time_yr_i64` | the forms of this language come with its own task |
| `binary_stellar_hardening_time_yr_ratio` | the forms of this language come with its own task |
| `gw_background_characteristic_strain_f32` | the forms of this language come with its own task |
| `gw_background_characteristic_strain_i64` | the forms of this language come with its own task |
| `gw_background_characteristic_strain_ratio` | the forms of this language come with its own task |
| `gw_gw_frequency_hz_f32` | the forms of this language come with its own task |
| `gw_gw_frequency_hz_i64` | the forms of this language come with its own task |
| `gw_gw_frequency_hz_ratio` | the forms of this language come with its own task |
| `gw_hellings_downs_f32` | the forms of this language come with its own task |
| `gw_hellings_downs_i64` | the forms of this language come with its own task |
| `gw_hellings_downs_ratio` | the forms of this language come with its own task |
| `gw_strain_amplitude_face_on_f32` | the forms of this language come with its own task |
| `gw_strain_amplitude_face_on_i64` | the forms of this language come with its own task |
| `gw_strain_amplitude_face_on_ratio` | the forms of this language come with its own task |
| `kerr_gravitational_radius_f32` | the forms of this language come with its own task |
| `kerr_gravitational_radius_i64` | the forms of this language come with its own task |
| `kerr_gravitational_radius_ratio` | the forms of this language come with its own task |
| `kerr_gravitational_radius_with_f32` | the forms of this language come with its own task |
| `kerr_gravitational_radius_with_i64` | the forms of this language come with its own task |
| `kerr_gravitational_radius_with_ratio` | the forms of this language come with its own task |
| `kerr_horizon_radius_rg_f32` | the forms of this language come with its own task |
| `kerr_horizon_radius_rg_i64` | the forms of this language come with its own task |
| `kerr_horizon_radius_rg_ratio` | the forms of this language come with its own task |
| `kerr_isco_efficiency_f32` | the forms of this language come with its own task |
| `kerr_isco_efficiency_i64` | the forms of this language come with its own task |
| `kerr_isco_efficiency_ratio` | the forms of this language come with its own task |
| `kerr_isco_radius_rg_f32` | the forms of this language come with its own task |
| `kerr_isco_radius_rg_i64` | the forms of this language come with its own task |
| `kerr_isco_radius_rg_ratio` | the forms of this language come with its own task |
| `kerr_orbit_specific_energy_f32` | the forms of this language come with its own task |
| `kerr_orbit_specific_energy_i64` | the forms of this language come with its own task |
| `kerr_orbit_specific_energy_ratio` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_f32` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_i64` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_ratio` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_with_f32` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_with_i64` | the forms of this language come with its own task |
| `kerr_orbital_frequency_hz_with_ratio` | the forms of this language come with its own task |
| `kerr_photon_orbit_radius_rg_f32` | the forms of this language come with its own task |
| `kerr_photon_orbit_radius_rg_i64` | the forms of this language come with its own task |
| `kerr_photon_orbit_radius_rg_ratio` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_f32` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_i64` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_ratio` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_with_f32` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_with_i64` | the forms of this language come with its own task |
| `kerr_radial_epicyclic_frequency_hz_with_ratio` | the forms of this language come with its own task |
| `kerr_spin_from_isco_efficiency_f32` | the forms of this language come with its own task |
| `kerr_spin_from_isco_efficiency_i64` | the forms of this language come with its own task |
| `kerr_spin_from_isco_efficiency_ratio` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_f32` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_i64` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_ratio` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_with_f32` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_with_i64` | the forms of this language come with its own task |
| `kerr_vertical_epicyclic_frequency_hz_with_ratio` | the forms of this language come with its own task |
| `orbit_eccentric_anomaly_rad_f32` | the forms of this language come with its own task |
| `orbit_eccentric_anomaly_rad_i64` | the forms of this language come with its own task |
| `orbit_eccentric_anomaly_rad_ratio` | the forms of this language come with its own task |
| `orbit_orbital_period_yr_f32` | the forms of this language come with its own task |
| `orbit_orbital_period_yr_i64` | the forms of this language come with its own task |
| `orbit_orbital_period_yr_ratio` | the forms of this language come with its own task |
| `orbit_radial_velocity_km_s_f32` | the forms of this language come with its own task |
| `orbit_radial_velocity_km_s_i64` | the forms of this language come with its own task |
| `orbit_radial_velocity_km_s_ratio` | the forms of this language come with its own task |
| `orbit_relativistic_redshift_f32` | the forms of this language come with its own task |
| `orbit_relativistic_redshift_i64` | the forms of this language come with its own task |
| `orbit_relativistic_redshift_ratio` | the forms of this language come with its own task |
| `orbit_roemer_delay_s_f32` | the forms of this language come with its own task |
| `orbit_roemer_delay_s_i64` | the forms of this language come with its own task |
| `orbit_roemer_delay_s_ratio` | the forms of this language come with its own task |
| `orbit_schwarzschild_precession_rad_f32` | the forms of this language come with its own task |
| `orbit_schwarzschild_precession_rad_i64` | the forms of this language come with its own task |
| `orbit_schwarzschild_precession_rad_ratio` | the forms of this language come with its own task |
| `orbit_shapiro_delay_s_f32` | the forms of this language come with its own task |
| `orbit_shapiro_delay_s_i64` | the forms of this language come with its own task |
| `orbit_shapiro_delay_s_ratio` | the forms of this language come with its own task |
| `orbit_sky_offset_east_arcsec_f32` | the forms of this language come with its own task |
| `orbit_sky_offset_east_arcsec_i64` | the forms of this language come with its own task |
| `orbit_sky_offset_east_arcsec_ratio` | the forms of this language come with its own task |
| `orbit_sky_offset_north_arcsec_f32` | the forms of this language come with its own task |
| `orbit_sky_offset_north_arcsec_i64` | the forms of this language come with its own task |
| `orbit_sky_offset_north_arcsec_ratio` | the forms of this language come with its own task |
| `orbit_true_anomaly_rad_f32` | the forms of this language come with its own task |
| `orbit_true_anomaly_rad_i64` | the forms of this language come with its own task |
| `orbit_true_anomaly_rad_ratio` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_f32` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_i64` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_ratio` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_with_f32` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_with_i64` | the forms of this language come with its own task |
| `remnant_final_mass_fraction_with_ratio` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_f32` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_i64` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_ratio` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_with_f32` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_with_i64` | the forms of this language come with its own task |
| `remnant_final_spin_aligned_with_ratio` | the forms of this language come with its own task |
| `remnant_final_spin_f32` | the forms of this language come with its own task |
| `remnant_final_spin_i64` | the forms of this language come with its own task |
| `remnant_final_spin_ratio` | the forms of this language come with its own task |
| `remnant_final_spin_with_f32` | the forms of this language come with its own task |
| `remnant_final_spin_with_i64` | the forms of this language come with its own task |
| `remnant_final_spin_with_ratio` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_f32` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_i64` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_ratio` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_with_f32` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_with_i64` | the forms of this language come with its own task |
| `remnant_qnm_frequency_hz_with_ratio` | the forms of this language come with its own task |
| `remnant_qnm_quality_factor_f32` | the forms of this language come with its own task |
| `remnant_qnm_quality_factor_i64` | the forms of this language come with its own task |
| `remnant_qnm_quality_factor_ratio` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_f32` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_i64` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_ratio` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_with_f32` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_with_i64` | the forms of this language come with its own task |
| `remnant_recoil_speed_km_s_with_ratio` | the forms of this language come with its own task |
| `settings_align` | Use the class Settings: it makes this call for you. |
| `settings_apply_env_text` | Use the class Settings: it makes this call for you. |
| `settings_apply_env_var` | Use the class Settings: it makes this call for you. |
| `settings_apply_yaml` | Use the class Settings: it makes this call for you. |
| `settings_default` | Use the class Settings: it makes this call for you. |
| `settings_fingerprint` | Use the class Settings: it makes this call for you. |
| `settings_get` | Use the class Settings: it makes this call for you. |
| `settings_info` | Use the class Settings: it makes this call for you. |
| `settings_info_count` | Use the class Settings: it makes this call for you. |
| `settings_set` | Use the class Settings: it makes this call for you. |
| `settings_set_fraction` | Use the class Settings: it makes this call for you. |
| `settings_set_named` | Use the class Settings: it makes this call for you. |
| `settings_size` | Use the class Settings: it makes this call for you. |
| `settings_validate` | Use the class Settings: it makes this call for you. |
| `settings_yaml` | Use the class Settings: it makes this call for you. |
| `subgrid_black_hole_growth_rate_msun_yr_f32` | the forms of this language come with its own task |
| `subgrid_black_hole_growth_rate_msun_yr_i64` | the forms of this language come with its own task |
| `subgrid_black_hole_growth_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_f32` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_i64` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_with_f32` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_with_i64` | the forms of this language come with its own task |
| `subgrid_capped_bondi_rate_msun_yr_with_ratio` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_f32` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_i64` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_ratio` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_with_f32` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_with_i64` | the forms of this language come with its own task |
| `subgrid_density_boost_factor_with_ratio` | the forms of this language come with its own task |
| `subgrid_rotation_limited_accretion_factor_f32` | the forms of this language come with its own task |
| `subgrid_rotation_limited_accretion_factor_i64` | the forms of this language come with its own task |
| `subgrid_rotation_limited_accretion_factor_ratio` | the forms of this language come with its own task |
| `subgrid_thermal_feedback_power_erg_s_f32` | the forms of this language come with its own task |
| `subgrid_thermal_feedback_power_erg_s_i64` | the forms of this language come with its own task |
| `subgrid_thermal_feedback_power_erg_s_ratio` | the forms of this language come with its own task |
| `tde_debris_energy_spread_f32` | the forms of this language come with its own task |
| `tde_debris_energy_spread_i64` | the forms of this language come with its own task |
| `tde_debris_energy_spread_ratio` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_f32` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_i64` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_with_f32` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_with_i64` | the forms of this language come with its own task |
| `tde_fallback_rate_msun_yr_with_ratio` | the forms of this language come with its own task |
| `tde_fallback_time_yr_f32` | the forms of this language come with its own task |
| `tde_fallback_time_yr_i64` | the forms of this language come with its own task |
| `tde_fallback_time_yr_ratio` | the forms of this language come with its own task |
| `tde_hills_mass_msun_f32` | the forms of this language come with its own task |
| `tde_hills_mass_msun_i64` | the forms of this language come with its own task |
| `tde_hills_mass_msun_ratio` | the forms of this language come with its own task |
| `tde_peak_fallback_eddington_ratio_f32` | the forms of this language come with its own task |
| `tde_peak_fallback_eddington_ratio_i64` | the forms of this language come with its own task |
| `tde_peak_fallback_eddington_ratio_ratio` | the forms of this language come with its own task |
| `tde_peak_fallback_rate_msun_yr_f32` | the forms of this language come with its own task |
| `tde_peak_fallback_rate_msun_yr_i64` | the forms of this language come with its own task |
| `tde_peak_fallback_rate_msun_yr_ratio` | the forms of this language come with its own task |
| `tde_penetration_factor_f32` | the forms of this language come with its own task |
| `tde_penetration_factor_i64` | the forms of this language come with its own task |
| `tde_penetration_factor_ratio` | the forms of this language come with its own task |
| `tde_super_eddington_end_time_yr_f32` | the forms of this language come with its own task |
| `tde_super_eddington_end_time_yr_i64` | the forms of this language come with its own task |
| `tde_super_eddington_end_time_yr_ratio` | the forms of this language come with its own task |
| `tde_tidal_radius_f32` | the forms of this language come with its own task |
| `tde_tidal_radius_i64` | the forms of this language come with its own task |
| `tde_tidal_radius_ratio` | the forms of this language come with its own task |
| `tde_tidal_radius_rg_f32` | the forms of this language come with its own task |
| `tde_tidal_radius_rg_i64` | the forms of this language come with its own task |
| `tde_tidal_radius_rg_ratio` | the forms of this language come with its own task |
| `winds_energy_driven_outflow_speed_km_s_f32` | the forms of this language come with its own task |
| `winds_energy_driven_outflow_speed_km_s_i64` | the forms of this language come with its own task |
| `winds_energy_driven_outflow_speed_km_s_ratio` | the forms of this language come with its own task |
| `winds_energy_driven_shell_speed_km_s_f32` | the forms of this language come with its own task |
| `winds_energy_driven_shell_speed_km_s_i64` | the forms of this language come with its own task |
| `winds_energy_driven_shell_speed_km_s_ratio` | the forms of this language come with its own task |
| `winds_momentum_driven_critical_mass_msun_f32` | the forms of this language come with its own task |
| `winds_momentum_driven_critical_mass_msun_i64` | the forms of this language come with its own task |
| `winds_momentum_driven_critical_mass_msun_ratio` | the forms of this language come with its own task |

<!-- end functions -->

## Release notes

- First version: all functions of the Java package, with named and default arguments, and the tests that replay
  the reference data.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
