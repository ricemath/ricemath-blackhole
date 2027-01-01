<!-- user-page -->
# ricemath-blackhole for Java

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Java package `com.ricemath.blackhole` for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid
models, tidal disruption, binaries, gravitational waves, remnants and orbits. The package calls the C library of
ricemath-blackhole with the Foreign Function and Memory API. It has no other dependency. A Java result has the
same bits as the result of the C library.

## Install

Use Java 22 or later. The Maven jar contains the native libraries; no separate C installation is needed.
Allow native access when you start Java: `--enable-native-access=ALL-UNNAMED`.

Maven:

```xml
<dependency>
  <groupId>com.ricemath</groupId>
  <artifactId>ricemath-blackhole</artifactId>
  <version>0.1.0</version>
</dependency>
```

Gradle:

```groovy
implementation com.ricemath:ricemath-blackhole:0.1.0
```

Bundled platforms: Linux x86_64 and aarch64 (glibc), macOS x86_64 and aarch64, Windows x86_64.
Windows aarch64 and other platforms need an explicit native library path.
The jar reads `native/<os>-<arch>/<file>`, extracts the library into a private temporary directory,
and removes it when Java exits. The system property `ricemath.blackhole.lib` takes precedence over
`RICEMATH_BLACKHOLE_LIB`; either can select your own native library. A missing platform names the
platform and the system property in its error.

To build from source instead:

```sh
cargo build --offline --locked --release -j 2 -p ricemath-blackhole-capi
javac --release 22 -d out $(find java/src java/generated -name *.java)
java --enable-native-access=ALL-UNNAMED -Dricemath.blackhole.lib=target/release/libricemath_blackhole_capi.so -cp out:. Example
```

## Example

```java
import com.ricemath.blackhole.Blackhole;
import com.ricemath.blackhole.BlackholeException;
import com.ricemath.blackhole.Measured;
import com.ricemath.blackhole.Uncertain;

public class Example {
    public static void main(String[] args) {
        System.out.println(Blackhole.kerr_isco_radius_rg(0.5));
        Uncertain r = Blackhole.kerr_isco_radius_rg_u(new Measured(0.5, 0.01));
        System.out.println(r.value() + " +- " + r.stdDev());
        try {
            Blackhole.kerr_isco_radius_rg(2.0);
        } catch (BlackholeException e) {
            System.out.println(e.kind() + " " + e.argument());
        }
    }
}
```

```text
4.233002529530825
4.233002529530825 +- 0.03914788803437801
OutOfRange spin
```

Each function is a static method of `Blackhole`. The name is the module and the function, for example
`kerr_isco_radius_rg`. All numbers are `double`. A function that needs a quasinormal mode takes the key of the mode
(a `String`) as its first argument.

## Errors

A wrong input throws `BlackholeException`. It is not a checked exception, and your program goes on. It has
`kind()` (for example `OutOfRange` or `NotFinite`), `argument()` (the name of the wrong argument), `reason()` and,
for a config text, `line()` (the first line is 1). A call that fails changes nothing.

## Uncertain numbers

Give an input with its standard deviation as `new Measured(value, stdDev)`. The method with the suffix `_u` takes
`Measured` arguments and returns an `Uncertain` with `value()`, `stdDev()` and `warning()` (null, or a `Warning`
with `kind()` and `input()`). `Uncertain` has the method `measured()`, so a result can be the input of
the next call. The method with the suffix `_propagate` takes the arrays `values`, `stdDevs` and a `correlation`
matrix (or null for no correlation). It returns an `Uncertain` whose `gradient()` has the partial derivatives
of the result for each input.

## Settings

A function that uses a constant of a paper has a second form with `Settings` as the first argument. A call without
`Settings` uses `Settings.getDefault()`.

- `Settings.defaults()` makes the defaults of the library.
- `Settings.fromFile(path)` applies a config file (the section `blackhole`).
- `Settings.fromEnv(System.getenv())` applies the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.setDefault(settings)` sets the default settings of the process.
- `settings.yaml()` writes the settings as YAML; `settings.applyYaml(text)` reads it.
- `settings.describe()` gives one line for each key: value, standard deviation, unit, citation and source.
- `settings.get(key)`, `settings.set(key, value, stdDev)` and `settings.setNamed(key, setKey)` read and change one value.
- `settings.setFraction(key, numerator, denominator)` sets an exact fraction; `settings.validate()` checks all ranges.
- Java has no batch call: loop over the plain method.

The first default settings of the process are the defaults, then the file that the variable `RICEMATH_CONFIG`
names, then the variables `RICEMATH_BLACKHOLE_*`. The C library reads the text; the package has no second parser.
See `docs/pages/settings.md` for the keys.

## Functions

Each function has the plain method; the methods `_u` and `_propagate` are the forms with an uncertainty; the form
with `Settings` is marked "settings". The formulas, units and ranges are the words of `docs/pages/functions.md`.

## Release notes

- First version: all functions of the C header, the forms `_u` and `_propagate`, the settings calls, and the
  exception `BlackholeException`.

<!-- functions -->

### Module `kerr`

- `kerr_gravitational_radius(double mass_msun)` (plain, settings, _u, _propagate): r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. Result: `double`.
- `kerr_horizon_radius_rg(double spin)` (plain, _u, _propagate): 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. Result: `double`.
- `kerr_isco_efficiency(double spin)` (plain, _u, _propagate): 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. Result: `double`.
- `kerr_isco_radius_rg(double spin)` (plain, _u, _propagate): r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. Result: `double`.
- `kerr_orbit_specific_energy(double spin, double radius_rg)` (plain, _u, _propagate): (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. Result: `double`.
- `kerr_orbital_frequency_hz(double mass_msun, double spin, double radius_rg)` (plain, settings, _u, _propagate): c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `double`.
- `kerr_photon_orbit_radius_rg(double spin)` (plain, _u, _propagate): 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. Result: `double`.
- `kerr_radial_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg)` (plain, settings, _u, _propagate): orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `double`.
- `kerr_spin_from_isco_efficiency(double efficiency)` (plain, _u, _propagate): r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. Result: `double`.
- `kerr_vertical_epicyclic_frequency_hz(double mass_msun, double spin, double radius_rg)` (plain, settings, _u, _propagate): orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: `double`.

### Module `accretion`

- `accretion_bondi_accretion_rate_msun_yr(double mass_msun, double density, double sound_speed, double adiabatic_index)` (plain, settings, _u, _propagate): Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. Result: `double`.
- `accretion_bondi_eigenvalue(double adiabatic_index)` (plain, _u, _propagate): ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. Result: `double`.
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed)` (plain, settings, _u, _propagate): Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: `double`.
- `accretion_bondi_radius(double mass_msun, double sound_speed)` (plain, settings, _u, _propagate): R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. Result: `double`.
- `accretion_disc_viscous_time_yr(double mass_msun, double radius_rg, double viscosity_alpha, double aspect_ratio)` (plain, settings, _u, _propagate): t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. Result: `double`.
- `accretion_eddington_accretion_rate_msun_yr(double mass_msun)` (plain, settings, _u, _propagate): Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. Result: `double`.
- `accretion_eddington_luminosity_erg_s(double mass_msun)` (plain, settings, _u, _propagate): L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. Result: `double`.
- `accretion_thin_disc_flux(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg)` (plain, settings, _u, _propagate): F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. Result: `double`.
- `accretion_thin_disc_temperature(double mass_msun, double accretion_rate_msun_yr, double radius_rg, double inner_radius_rg)` (plain, settings, _u, _propagate): T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. Result: `double`.
- `accretion_toomre_q_gas(double sound_speed, double epicyclic_frequency, double surface_density)` (plain, settings, _u, _propagate): Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. Result: `double`.

### Module `winds`

- `winds_energy_driven_outflow_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio, double adiabatic_index)` (plain, settings, _u, _propagate): v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. Result: `double`.
- `winds_energy_driven_shell_speed_km_s(double velocity_dispersion_km_s, double eddington_ratio, double gas_fraction_ratio)` (plain, settings, _u, _propagate): v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. Result: `double`.
- `winds_momentum_driven_critical_mass_msun(double velocity_dispersion_km_s, double gas_fraction)` (plain, settings, _u, _propagate): M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. Result: `double`.

### Module `subgrid`

- `subgrid_black_hole_growth_rate_msun_yr(double accretion_rate_msun_yr)` (plain, settings, _u, _propagate): (1 - eps_r) Mdot. Units: solar masses for each year. Result: `double`.
- `subgrid_capped_bondi_rate_msun_yr(double mass_msun, double density, double sound_speed, double relative_speed, double boost_factor)` (plain, settings, _u, _propagate): min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: `double`.
- `subgrid_density_boost_factor(double hydrogen_density_cm3)` (plain, settings, _u, _propagate): 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. Result: `double`.
- `subgrid_rotation_limited_accretion_factor(double sound_speed, double rotation_speed, double viscosity_parameter)` (plain, _u, _propagate): min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. Result: `double`.
- `subgrid_thermal_feedback_power_erg_s(double accretion_rate_msun_yr)` (plain, settings, _u, _propagate): eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. Result: `double`.

### Module `tde`

- `tde_debris_energy_spread(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. Result: `double`.
- `tde_fallback_rate_msun_yr(double time_yr, double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. Result: `double`.
- `tde_fallback_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. Result: `double`.
- `tde_hills_mass_msun(double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. Result: `double`.
- `tde_peak_fallback_eddington_ratio(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. Result: `double`.
- `tde_peak_fallback_rate_msun_yr(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. Result: `double`.
- `tde_penetration_factor(double mass_msun, double star_mass_msun, double star_radius_rsun, double pericentre_radius)` (plain, settings, _u, _propagate): beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. Result: `double`.
- `tde_super_eddington_end_time_yr(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. Result: `double`.
- `tde_tidal_radius(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. Result: `double`.
- `tde_tidal_radius_rg(double mass_msun, double star_mass_msun, double star_radius_rsun)` (plain, settings, _u, _propagate): r_t c^2 / (G M). Units: as tidal_radius; result has no unit. Result: `double`.

### Module `binary`

- `binary_chirp_mass_msun(double mass1_msun, double mass2_msun)` (plain, _u, _propagate): Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. Result: `double`.
- `binary_eccentricity_enhancement(double eccentricity)` (plain, _u, _propagate): F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. Result: `double`.
- `binary_merger_time_yr(double mass1_msun, double mass2_msun, double semi_major_axis_pc, double eccentricity)` (plain, settings, _u, _propagate): T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. Result: `double`.
- `binary_stellar_hardening_time_yr(double semi_major_axis_pc, double stellar_density_msun_pc3, double velocity_dispersion_km_s, double hardening_rate)` (plain, settings, _u, _propagate): a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. Result: `double`.

### Module `gw`

- `gw_background_characteristic_strain(double frequency_hz, double amplitude, double reference_frequency_hz, double spectral_exponent)` (plain, _u, _propagate): h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. Result: `double`.
- `gw_gw_frequency_hz(double orbital_period_yr, double redshift)` (plain, settings, _u, _propagate): f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. Result: `double`.
- `gw_hellings_downs(double separation_rad)` (plain, _u, _propagate): Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. Result: `double`.
- `gw_strain_amplitude_face_on(double chirp_mass_msun, double gw_frequency_hz, double distance_mpc)` (plain, settings, _u, _propagate): h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Result: `double`.

### Module `remnant`

- `remnant_final_mass_fraction(double mass_ratio, double spin1_parallel, double spin2_parallel)` (plain, settings, _u, _propagate): M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. Result: `double`.
- `remnant_final_spin(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad)` (plain, settings, _u, _propagate): chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). Result: `double`.
- `remnant_final_spin_aligned(double mass_ratio, double spin1_parallel, double spin2_parallel)` (plain, settings, _u, _propagate): a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. Result: `double`.
- `remnant_qnm_frequency_hz(String modeKey, double mass_final_msun, double spin_final)` (plain, settings, _u, _propagate): f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. Result: `double`.
- `remnant_qnm_quality_factor(String modeKey, double spin_final)` (plain, _u, _propagate): Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. Result: `double`.
- `remnant_recoil_speed_km_s(double mass_ratio, double spin1, double spin2, double tilt1_rad, double tilt2_rad, double delta_phi_rad, double phase_rad)` (plain, settings, _u, _propagate): v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). Result: `double`.

### Module `orbit`

- `orbit_eccentric_anomaly_rad(double mean_anomaly_rad, double eccentricity)` (plain, _u, _propagate): E - e sin E = m. Units: radians. Result: `double`.
- `orbit_orbital_period_yr(double mass_msun, double semi_major_axis_au)` (plain, settings, _u, _propagate): P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. Result: `double`.
- `orbit_radial_velocity_km_s(double mass_msun, double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad)` (plain, settings, _u, _propagate): dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. Result: `double`.
- `orbit_relativistic_redshift(double mass_msun, double semi_major_axis_au, double eccentricity, double eccentric_anomaly_rad)` (plain, settings, _u, _propagate): z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. Result: `double`.
- `orbit_roemer_delay_s(double semi_major_axis_au, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad)` (plain, settings, _u, _propagate): delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. Result: `double`.
- `orbit_schwarzschild_precession_rad(double mass_msun, double semi_major_axis_au, double eccentricity)` (plain, settings, _u, _propagate): d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. Result: `double`.
- `orbit_shapiro_delay_s(double mass_msun, double eccentricity, double inclination_rad, double pericentre_rad, double eccentric_anomaly_rad)` (plain, settings, _u, _propagate): delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. Result: `double`.
- `orbit_sky_offset_east_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad)` (plain, _u, _propagate): east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. Result: `double`.
- `orbit_sky_offset_north_arcsec(double semi_major_axis_arcsec, double eccentricity, double inclination_rad, double node_rad, double pericentre_rad, double eccentric_anomaly_rad)` (plain, _u, _propagate): north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. Result: `double`.
- `orbit_true_anomaly_rad(double eccentric_anomaly_rad, double eccentricity)` (plain, _u, _propagate): f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. Result: `double`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## C number forms

Not provided: `accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
Not provided: `accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
Not provided: `accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
Not provided: `accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_flux_f32`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_flux_i64`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
Not provided: `accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
Not provided: `accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
Not provided: `accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
Not provided: `accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
Not provided: `accretion_toomre_q_gas_f32`: the forms of this language come with its own task
Not provided: `accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
Not provided: `accretion_toomre_q_gas_i64`: the forms of this language come with its own task
Not provided: `accretion_bondi_radius_f32`: the forms of this language come with its own task
Not provided: `accretion_bondi_radius_ratio`: the forms of this language come with its own task
Not provided: `accretion_bondi_radius_i64`: the forms of this language come with its own task
Not provided: `accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
Not provided: `accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
Not provided: `accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
Not provided: `accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `binary_chirp_mass_msun_f32`: the forms of this language come with its own task
Not provided: `binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
Not provided: `binary_chirp_mass_msun_i64`: the forms of this language come with its own task
Not provided: `binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
Not provided: `binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
Not provided: `binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_f32`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_ratio`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_i64`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_with_f32`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
Not provided: `binary_merger_time_yr_with_i64`: the forms of this language come with its own task
Not provided: `binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
Not provided: `binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
Not provided: `binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
Not provided: `gw_gw_frequency_hz_f32`: the forms of this language come with its own task
Not provided: `gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
Not provided: `gw_gw_frequency_hz_i64`: the forms of this language come with its own task
Not provided: `gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
Not provided: `gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
Not provided: `gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
Not provided: `gw_background_characteristic_strain_f32`: the forms of this language come with its own task
Not provided: `gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
Not provided: `gw_background_characteristic_strain_i64`: the forms of this language come with its own task
Not provided: `gw_hellings_downs_f32`: the forms of this language come with its own task
Not provided: `gw_hellings_downs_ratio`: the forms of this language come with its own task
Not provided: `gw_hellings_downs_i64`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_f32`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_ratio`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_i64`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
Not provided: `kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
Not provided: `kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
Not provided: `kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
Not provided: `kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
Not provided: `kerr_isco_radius_rg_f32`: the forms of this language come with its own task
Not provided: `kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
Not provided: `kerr_isco_radius_rg_i64`: the forms of this language come with its own task
Not provided: `kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
Not provided: `kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
Not provided: `kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
Not provided: `kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
Not provided: `kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
Not provided: `kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
Not provided: `kerr_isco_efficiency_f32`: the forms of this language come with its own task
Not provided: `kerr_isco_efficiency_ratio`: the forms of this language come with its own task
Not provided: `kerr_isco_efficiency_i64`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
Not provided: `kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not provided: `kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not provided: `kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not provided: `kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
Not provided: `kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
Not provided: `kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
Not provided: `orbit_orbital_period_yr_f32`: the forms of this language come with its own task
Not provided: `orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
Not provided: `orbit_orbital_period_yr_i64`: the forms of this language come with its own task
Not provided: `orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
Not provided: `orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
Not provided: `orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
Not provided: `orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
Not provided: `orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
Not provided: `orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
Not provided: `orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
Not provided: `orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
Not provided: `orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
Not provided: `orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
Not provided: `orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
Not provided: `orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
Not provided: `orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
Not provided: `orbit_relativistic_redshift_f32`: the forms of this language come with its own task
Not provided: `orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
Not provided: `orbit_relativistic_redshift_i64`: the forms of this language come with its own task
Not provided: `orbit_roemer_delay_s_f32`: the forms of this language come with its own task
Not provided: `orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
Not provided: `orbit_roemer_delay_s_i64`: the forms of this language come with its own task
Not provided: `orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
Not provided: `orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
Not provided: `orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_f32`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_i64`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
Not provided: `remnant_final_spin_f32`: the forms of this language come with its own task
Not provided: `remnant_final_spin_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_spin_i64`: the forms of this language come with its own task
Not provided: `remnant_final_spin_with_f32`: the forms of this language come with its own task
Not provided: `remnant_final_spin_with_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_spin_with_i64`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_f32`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_i64`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
Not provided: `remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
Not provided: `remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
Not provided: `remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
Not provided: `remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
Not provided: `remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
Not provided: `remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not provided: `subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not provided: `subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
Not provided: `subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
Not provided: `subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_f32`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_i64`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
Not provided: `subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
Not provided: `subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
Not provided: `subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
Not provided: `subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
Not provided: `subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_f32`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_ratio`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_i64`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_rg_f32`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
Not provided: `tde_tidal_radius_rg_i64`: the forms of this language come with its own task
Not provided: `tde_penetration_factor_f32`: the forms of this language come with its own task
Not provided: `tde_penetration_factor_ratio`: the forms of this language come with its own task
Not provided: `tde_penetration_factor_i64`: the forms of this language come with its own task
Not provided: `tde_hills_mass_msun_f32`: the forms of this language come with its own task
Not provided: `tde_hills_mass_msun_ratio`: the forms of this language come with its own task
Not provided: `tde_hills_mass_msun_i64`: the forms of this language come with its own task
Not provided: `tde_debris_energy_spread_f32`: the forms of this language come with its own task
Not provided: `tde_debris_energy_spread_ratio`: the forms of this language come with its own task
Not provided: `tde_debris_energy_spread_i64`: the forms of this language come with its own task
Not provided: `tde_fallback_time_yr_f32`: the forms of this language come with its own task
Not provided: `tde_fallback_time_yr_ratio`: the forms of this language come with its own task
Not provided: `tde_fallback_time_yr_i64`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not provided: `tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
Not provided: `tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
Not provided: `tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
Not provided: `tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
Not provided: `tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
Not provided: `winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
Not provided: `winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
Not provided: `winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
Not provided: `winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
Not provided: `winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
Not provided: `winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
Not provided: `winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
Not provided: `winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
Not provided: `winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
