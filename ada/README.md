<!-- user-page -->
# ricemath_blackhole for Ada

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Ada library `ricemath_blackhole` for black hole astrophysics: Kerr orbits, accretion, winds, sub-grid models,
tidal disruption, binaries, gravitational waves, remnants and orbits. It is written in Ada 2022. It has no
other dependency, and it is not a binding to a C library. Each function gives the number and an outcome. A bad
input never raises an exception.

## Install

You need `alr` (Alire), `gnat` and `gprbuild`. Use the source folder `ada/` of the library:

```sh
cd ada
alr build
```

To use the library in your own project, add its project file to your project file:

```gpr
with "ricemath_blackhole.gpr";
```

Give the path to `ada/ricemath_blackhole.gpr` in the `with` line, or add the folder `ada/` to `GPR_PROJECT_PATH`.
Compile your own code with `-gnat2022`.

## Example

```ada
with Ada.Text_IO;                 use Ada.Text_IO;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Accretion; use Ricemath_Blackhole.Accretion;
with Ricemath_Blackhole.Kerr;      use Ricemath_Blackhole.Kerr;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

procedure Example is
   Good, Bad, Plain, Wide : Real_Result;
   S              : Settings_Type;
   Outcome        : Result;
begin
   Good := Kerr_Isco_Radius_Rg (0.5);
   Put_Line ("isco radius:" & Real'Image (Good.Value));

   Bad := Kerr_Isco_Radius_Rg (2.0);
   Put_Line (Message (Bad.Outcome));

   Plain := Accretion_Bondi_Radius (1.0e6, 1.0e5);
   Put_Line ("bondi radius:" & Real'Image (Plain.Value));

   Settings_From_Yaml ("blackhole:" & ASCII.LF & "  bondi_radius_factor: 2" & ASCII.LF, S, Outcome);
   Put_Line ("settings: " & Kind_Name (Outcome.Status));
   Wide := Accretion_Bondi_Radius_With (S, 1.0e6, 1.0e5);
   Put_Line ("bondi radius, factor 2:" & Real'Image (Wide.Value));
end Example;
```

The program writes this text:

```text
isco radius: 4.23300252953083E+00
OutOfRange: outside the range (spin)
bondi radius: 1.32712440000000E+16
settings: Ok
bondi radius, factor 2: 2.65424880000000E+16
```

`Real` is `Long_Float`. A call gives a `Real_Result`: `Value` is the number and `Outcome` is the outcome.

## Errors

Each call that can fail gives a `Result` or a `Real_Result`. Read `Outcome.Status` first. `Is_Ok (Outcome)` is true
when the call worked. After an error, `Value` is 0.0 and all other outputs stay as they were.

- `Outcome.Status` is the kind: for example `Out_Of_Range` or `Not_Finite` for a wrong number, `Unknown_Key` or
  `Bad_Syntax` for a wrong config text. `Kind_Name (Status)` gives the name that the other languages use, for
  example `OutOfRange`.
- `Outcome.Argument` is the name of the wrong argument.
- `Outcome.Reason` is a short text. For config text, `Outcome.Line` is the line (the first line is 1).
- `Message (Outcome)` gives one text with all of these.

## Uncertainty

The Ada library has no type for a number with a standard deviation. Give an uncertainty in one of two ways.

1. For a function input: call the plain function at the value, at the value plus the standard deviation and at the
   value minus the standard deviation. Half of the difference of the last two results is the standard deviation
   of the result for a small input uncertainty. Do this for each input in turn, then add the squares.
2. For a setting: a setting has a value and a standard deviation. `Settings_Get` and `Settings_Set` read and
   change the value with the key `name`, and the standard deviation with the key `name_sd`. `Measured` holds
   the pair (`Value` and `SD`).

The other languages of the library have the forms `_u` and `_propagate`. Their names are in the section
Functions without an Ada function.

## Settings

A function that uses a constant of a paper has a second form with the suffix `_With`. Its first argument is
`S : Settings_Type`. The plain form uses `Default_Settings`.

- `Settings_Default` gives the defaults of the library.
- `Settings_From_Yaml (Text, S, Outcome)` and `Settings_From_File (Path, S, Outcome)` read the section `blackhole`
  of a config text or file.
- `Settings_From_Env (S, Outcome)` reads the variables `RICEMATH_BLACKHOLE_*`.
- `Settings_From_Config (S, Outcome)` reads the file that the variable `RICEMATH_CONFIG` names, then the variables.
- `Set_Default_Settings (S, Outcome)` sets the default settings of the program.
- `Settings_Yaml (S)` writes the settings as YAML. `Settings_Describe (S)` gives one description for each key.
- `Settings_Get`, `Settings_Set` and `Settings_Set_Named` read and change one value.
- `Settings_Apply_Env_Text` and `Settings_Apply_Env_Var` apply variable text. `Settings_Validate` checks the settings and `Settings_Fingerprint` gives a number that names them.

The keys, units and sources are in `docs/pages/settings.md`. The calibration sets are in `docs/pages/calibrations.md`.

## Functions

All functions are in child packages of `Ricemath_Blackhole`. Each line gives the function with its inputs, the
plain form and the form `_With` (it takes `S : Settings_Type` as the first argument; a function with no `_With` form uses no setting), the formula, the units and the
result. All inputs are `Real`. The words are the words of `docs/pages/functions.md`.

### Package `Ricemath_Blackhole.Kerr`
- `Kerr_Gravitational_Radius (Mass_Msun)` and `Kerr_Gravitational_Radius_With (S, Mass_Msun)`: r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Horizon_Radius_Rg (Spin)`: 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Isco_Efficiency (Spin)`: 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Isco_Radius_Rg (Spin)`: r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Orbit_Specific_Energy (Spin, Radius_Rg)`: (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Orbital_Frequency_Hz (Mass_Msun, Spin, Radius_Rg)` and `Kerr_Orbital_Frequency_Hz_With (S, Mass_Msun, Spin, Radius_Rg)`: c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Photon_Orbit_Radius_Rg (Spin)`: 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Radial_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg)` and `Kerr_Radial_Epicyclic_Frequency_Hz_With (S, Mass_Msun, Spin, Radius_Rg)`: orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Spin_From_Isco_Efficiency (Efficiency)`: r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. Result: a `Real_Result` (`Value` and `Outcome`).
- `Kerr_Vertical_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg)` and `Kerr_Vertical_Epicyclic_Frequency_Hz_With (S, Mass_Msun, Spin, Radius_Rg)`: orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Accretion`
- `Accretion_Bondi_Accretion_Rate_Msun_Yr (Mass_Msun, Density, Sound_Speed, Adiabatic_Index)` and `Accretion_Bondi_Accretion_Rate_Msun_Yr_With (S, Mass_Msun, Density, Sound_Speed, Adiabatic_Index)`: Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Bondi_Eigenvalue (Adiabatic_Index)`: ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr (Mass_Msun, Density, Sound_Speed, Relative_Speed)` and `Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With (S, Mass_Msun, Density, Sound_Speed, Relative_Speed)`: Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Bondi_Radius (Mass_Msun, Sound_Speed)` and `Accretion_Bondi_Radius_With (S, Mass_Msun, Sound_Speed)`: R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Disc_Viscous_Time_Yr (Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio)` and `Accretion_Disc_Viscous_Time_Yr_With (S, Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio)`: t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Eddington_Accretion_Rate_Msun_Yr (Mass_Msun)` and `Accretion_Eddington_Accretion_Rate_Msun_Yr_With (S, Mass_Msun)`: Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Eddington_Luminosity_Erg_S (Mass_Msun)` and `Accretion_Eddington_Luminosity_Erg_S_With (S, Mass_Msun)`: L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Thin_Disc_Flux (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg)` and `Accretion_Thin_Disc_Flux_With (S, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg)`: F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Thin_Disc_Temperature (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg)` and `Accretion_Thin_Disc_Temperature_With (S, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg)`: T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. Result: a `Real_Result` (`Value` and `Outcome`).
- `Accretion_Toomre_Q_Gas (Sound_Speed, Epicyclic_Frequency, Surface_Density)` and `Accretion_Toomre_Q_Gas_With (S, Sound_Speed, Epicyclic_Frequency, Surface_Density)`: Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Winds`
- `Winds_Energy_Driven_Outflow_Speed_Km_S (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index)` and `Winds_Energy_Driven_Outflow_Speed_Km_S_With (S, Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index)`: v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. Result: a `Real_Result` (`Value` and `Outcome`).
- `Winds_Energy_Driven_Shell_Speed_Km_S (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio)` and `Winds_Energy_Driven_Shell_Speed_Km_S_With (S, Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio)`: v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. Result: a `Real_Result` (`Value` and `Outcome`).
- `Winds_Momentum_Driven_Critical_Mass_Msun (Velocity_Dispersion_Km_S, Gas_Fraction)` and `Winds_Momentum_Driven_Critical_Mass_Msun_With (S, Velocity_Dispersion_Km_S, Gas_Fraction)`: M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Subgrid`
- `Subgrid_Black_Hole_Growth_Rate_Msun_Yr (Accretion_Rate_Msun_Yr)` and `Subgrid_Black_Hole_Growth_Rate_Msun_Yr_With (S, Accretion_Rate_Msun_Yr)`: (1 - eps_r) Mdot. Units: solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Subgrid_Capped_Bondi_Rate_Msun_Yr (Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor)` and `Subgrid_Capped_Bondi_Rate_Msun_Yr_With (S, Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor)`: min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Subgrid_Density_Boost_Factor (Hydrogen_Density_Cm3)` and `Subgrid_Density_Boost_Factor_With (S, Hydrogen_Density_Cm3)`: 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. Result: a `Real_Result` (`Value` and `Outcome`).
- `Subgrid_Rotation_Limited_Accretion_Factor (Sound_Speed, Rotation_Speed, Viscosity_Parameter)`: min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. Result: a `Real_Result` (`Value` and `Outcome`).
- `Subgrid_Thermal_Feedback_Power_Erg_S (Accretion_Rate_Msun_Yr)` and `Subgrid_Thermal_Feedback_Power_Erg_S_With (S, Accretion_Rate_Msun_Yr)`: eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Tde`
- `Tde_Debris_Energy_Spread (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Debris_Energy_Spread_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Fallback_Rate_Msun_Yr (Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Fallback_Rate_Msun_Yr_With (S, Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Fallback_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Fallback_Time_Yr_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Hills_Mass_Msun (Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Hills_Mass_Msun_With (S, Star_Mass_Msun, Star_Radius_Rsun)`: G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Peak_Fallback_Eddington_Ratio (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Peak_Fallback_Eddington_Ratio_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Peak_Fallback_Rate_Msun_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Peak_Fallback_Rate_Msun_Yr_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Penetration_Factor (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius)` and `Tde_Penetration_Factor_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius)`: beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Super_Eddington_End_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Super_Eddington_End_Time_Yr_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Tidal_Radius (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Tidal_Radius_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. Result: a `Real_Result` (`Value` and `Outcome`).
- `Tde_Tidal_Radius_Rg (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)` and `Tde_Tidal_Radius_Rg_With (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun)`: r_t c^2 / (G M). Units: as tidal_radius; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Binary`
- `Binary_Chirp_Mass_Msun (Mass1_Msun, Mass2_Msun)`: Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. Result: a `Real_Result` (`Value` and `Outcome`).
- `Binary_Eccentricity_Enhancement (Eccentricity)`: F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Binary_Merger_Time_Yr (Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity)` and `Binary_Merger_Time_Yr_With (S, Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity)`: T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. Result: a `Real_Result` (`Value` and `Outcome`).
- `Binary_Stellar_Hardening_Time_Yr (Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate)` and `Binary_Stellar_Hardening_Time_Yr_With (S, Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate)`: a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Gw`
- `Gw_Background_Characteristic_Strain (Frequency_Hz, Amplitude, Reference_Frequency_Hz, Spectral_Exponent)`: h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Gw_Gw_Frequency_Hz (Orbital_Period_Yr, Redshift)` and `Gw_Gw_Frequency_Hz_With (S, Orbital_Period_Yr, Redshift)`: f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. Result: a `Real_Result` (`Value` and `Outcome`).
- `Gw_Hellings_Downs (Separation_Rad)`: Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
- `Gw_Strain_Amplitude_Face_On (Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc)` and `Gw_Strain_Amplitude_Face_On_With (S, Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc)`: h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Remnant`
- `Remnant_Final_Mass_Fraction (Mass_Ratio, Spin1_Parallel, Spin2_Parallel)` and `Remnant_Final_Mass_Fraction_With (S, Mass_Ratio, Spin1_Parallel, Spin2_Parallel)`: M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. Result: a `Real_Result` (`Value` and `Outcome`).
- `Remnant_Final_Spin (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad)` and `Remnant_Final_Spin_With (S, Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad)`: chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). Result: a `Real_Result` (`Value` and `Outcome`).
- `Remnant_Final_Spin_Aligned (Mass_Ratio, Spin1_Parallel, Spin2_Parallel)` and `Remnant_Final_Spin_Aligned_With (S, Mass_Ratio, Spin1_Parallel, Spin2_Parallel)`: a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. Result: a `Real_Result` (`Value` and `Outcome`).
- `Remnant_Qnm_Frequency_Hz (Mode_Key, Mass_Final_Msun, Spin_Final)` and `Remnant_Qnm_Frequency_Hz_With (S, Mode_Key, Mass_Final_Msun, Spin_Final)`: f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. Result: a `Real_Result` (`Value` and `Outcome`).
- `Remnant_Qnm_Quality_Factor (Mode_Key, Spin_Final)`: Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. Result: a `Real_Result` (`Value` and `Outcome`).
- `Remnant_Recoil_Speed_Km_S (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad)` and `Remnant_Recoil_Speed_Km_S_With (S, Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad)`: v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). Result: a `Real_Result` (`Value` and `Outcome`).
### Package `Ricemath_Blackhole.Orbit`
- `Orbit_Eccentric_Anomaly_Rad (Mean_Anomaly_Rad, Eccentricity)`: E - e sin E = m. Units: radians. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Orbital_Period_Yr (Mass_Msun, Semi_Major_Axis_Au)` and `Orbit_Orbital_Period_Yr_With (S, Mass_Msun, Semi_Major_Axis_Au)`: P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Radial_Velocity_Km_S (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)` and `Orbit_Radial_Velocity_Km_S_With (S, Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)`: dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Relativistic_Redshift (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad)` and `Orbit_Relativistic_Redshift_With (S, Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad)`: z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Roemer_Delay_S (Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)` and `Orbit_Roemer_Delay_S_With (S, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)`: delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Schwarzschild_Precession_Rad (Mass_Msun, Semi_Major_Axis_Au, Eccentricity)` and `Orbit_Schwarzschild_Precession_Rad_With (S, Mass_Msun, Semi_Major_Axis_Au, Eccentricity)`: d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Shapiro_Delay_S (Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)` and `Orbit_Shapiro_Delay_S_With (S, Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)`: delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Sky_Offset_East_Arcsec (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)`: east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_Sky_Offset_North_Arcsec (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad)`: north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. Result: a `Real_Result` (`Value` and `Outcome`).
- `Orbit_True_Anomaly_Rad (Eccentric_Anomaly_Rad, Eccentricity)`: f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. Result: a `Real_Result` (`Value` and `Outcome`).

## Functions without an Ada function

Each line names a function of the C header that the Ada library does not have, with the reason.

- `settings_size`: the C settings record has a size in bytes; the Ada record Settings_Type needs no size query
- `settings_align`: the C settings record has an alignment; the Ada record Settings_Type needs no alignment query
- `settings_set_fraction`: Settings_Apply_Yaml accepts a fraction as text (a/b), so Ada needs no second call for it
- `settings_info_count`: Settings_Describe gives all descriptions in one array, so a count call is not needed
- `settings_info`: Settings_Describe gives all descriptions in one array, so an index call is not needed
- `accretion_bondi_accretion_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_accretion_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_eigenvalue_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_eigenvalue_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_radius_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_bondi_radius_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_disc_viscous_time_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_disc_viscous_time_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_eddington_accretion_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_eddington_accretion_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_eddington_luminosity_erg_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_eddington_luminosity_erg_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_thin_disc_flux_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_thin_disc_flux_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_thin_disc_temperature_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_thin_disc_temperature_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_toomre_q_gas_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `accretion_toomre_q_gas_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_chirp_mass_msun_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_chirp_mass_msun_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_eccentricity_enhancement_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_eccentricity_enhancement_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_merger_time_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_merger_time_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_stellar_hardening_time_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `binary_stellar_hardening_time_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_background_characteristic_strain_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_background_characteristic_strain_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_gw_frequency_hz_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_gw_frequency_hz_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_hellings_downs_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_hellings_downs_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_strain_amplitude_face_on_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `gw_strain_amplitude_face_on_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_gravitational_radius_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_gravitational_radius_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_horizon_radius_rg_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_horizon_radius_rg_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_isco_efficiency_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_isco_efficiency_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_isco_radius_rg_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_isco_radius_rg_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_orbit_specific_energy_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_orbit_specific_energy_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_orbital_frequency_hz_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_orbital_frequency_hz_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_photon_orbit_radius_rg_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_photon_orbit_radius_rg_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_radial_epicyclic_frequency_hz_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_radial_epicyclic_frequency_hz_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_spin_from_isco_efficiency_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_spin_from_isco_efficiency_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_vertical_epicyclic_frequency_hz_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `kerr_vertical_epicyclic_frequency_hz_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_eccentric_anomaly_rad_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_eccentric_anomaly_rad_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_orbital_period_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_orbital_period_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_radial_velocity_km_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_radial_velocity_km_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_relativistic_redshift_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_relativistic_redshift_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_roemer_delay_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_roemer_delay_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_schwarzschild_precession_rad_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_schwarzschild_precession_rad_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_shapiro_delay_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_shapiro_delay_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_sky_offset_east_arcsec_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_sky_offset_east_arcsec_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_sky_offset_north_arcsec_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_sky_offset_north_arcsec_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_true_anomaly_rad_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `orbit_true_anomaly_rad_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_mass_fraction_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_mass_fraction_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_spin_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_spin_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_spin_aligned_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_final_spin_aligned_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_recoil_speed_km_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_recoil_speed_km_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_black_hole_growth_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_black_hole_growth_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_capped_bondi_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_capped_bondi_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_density_boost_factor_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_density_boost_factor_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_rotation_limited_accretion_factor_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_rotation_limited_accretion_factor_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_thermal_feedback_power_erg_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `subgrid_thermal_feedback_power_erg_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_debris_energy_spread_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_debris_energy_spread_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_fallback_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_fallback_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_fallback_time_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_fallback_time_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_hills_mass_msun_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_hills_mass_msun_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_peak_fallback_eddington_ratio_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_peak_fallback_eddington_ratio_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_peak_fallback_rate_msun_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_peak_fallback_rate_msun_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_penetration_factor_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_penetration_factor_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_super_eddington_end_time_yr_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_super_eddington_end_time_yr_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_tidal_radius_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_tidal_radius_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_tidal_radius_rg_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `tde_tidal_radius_rg_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_energy_driven_outflow_speed_km_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_energy_driven_outflow_speed_km_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_energy_driven_shell_speed_km_s_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_energy_driven_shell_speed_km_s_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_momentum_driven_critical_mass_msun_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `winds_momentum_driven_critical_mass_msun_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_qnm_frequency_hz_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_qnm_frequency_hz_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_qnm_quality_factor_u`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `remnant_qnm_quality_factor_propagate`: the Ada library has no type for a number with an uncertainty; give the uncertainty with the plain function as the section Uncertainty shows
- `batch_horizon_radius_rg`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_isco_radius_rg`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_photon_orbit_radius_rg`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_isco_efficiency`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_orbital_frequency_hz_with`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_gw_frequency_hz_with`: a C entry point for arrays and lengths; an Ada program loops over the plain function
- `batch_strain_amplitude_face_on_with`: a C entry point for arrays and lengths; an Ada program loops over the plain function

<!-- C number forms: generated -->
## C number forms

- `accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
- `accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `accretion_thin_disc_flux_f32`: the forms of this language come with its own task
- `accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
- `accretion_thin_disc_flux_i64`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
- `accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
- `accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
- `accretion_toomre_q_gas_f32`: the forms of this language come with its own task
- `accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
- `accretion_toomre_q_gas_i64`: the forms of this language come with its own task
- `accretion_bondi_radius_f32`: the forms of this language come with its own task
- `accretion_bondi_radius_ratio`: the forms of this language come with its own task
- `accretion_bondi_radius_i64`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
- `accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
- `binary_chirp_mass_msun_f32`: the forms of this language come with its own task
- `binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
- `binary_chirp_mass_msun_i64`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
- `binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
- `binary_merger_time_yr_f32`: the forms of this language come with its own task
- `binary_merger_time_yr_ratio`: the forms of this language come with its own task
- `binary_merger_time_yr_i64`: the forms of this language come with its own task
- `binary_merger_time_yr_with_f32`: the forms of this language come with its own task
- `binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
- `binary_merger_time_yr_with_i64`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
- `binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
- `gw_gw_frequency_hz_f32`: the forms of this language come with its own task
- `gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
- `gw_gw_frequency_hz_i64`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
- `gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
- `gw_background_characteristic_strain_f32`: the forms of this language come with its own task
- `gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
- `gw_background_characteristic_strain_i64`: the forms of this language come with its own task
- `gw_hellings_downs_f32`: the forms of this language come with its own task
- `gw_hellings_downs_ratio`: the forms of this language come with its own task
- `gw_hellings_downs_i64`: the forms of this language come with its own task
- `kerr_gravitational_radius_f32`: the forms of this language come with its own task
- `kerr_gravitational_radius_ratio`: the forms of this language come with its own task
- `kerr_gravitational_radius_i64`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
- `kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
- `kerr_isco_radius_rg_f32`: the forms of this language come with its own task
- `kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_isco_radius_rg_i64`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
- `kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
- `kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
- `kerr_isco_efficiency_f32`: the forms of this language come with its own task
- `kerr_isco_efficiency_ratio`: the forms of this language come with its own task
- `kerr_isco_efficiency_i64`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
- `kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
- `orbit_orbital_period_yr_f32`: the forms of this language come with its own task
- `orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
- `orbit_orbital_period_yr_i64`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
- `orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
- `orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
- `orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
- `orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
- `orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
- `orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
- `orbit_relativistic_redshift_f32`: the forms of this language come with its own task
- `orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
- `orbit_relativistic_redshift_i64`: the forms of this language come with its own task
- `orbit_roemer_delay_s_f32`: the forms of this language come with its own task
- `orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
- `orbit_roemer_delay_s_i64`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
- `orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
- `remnant_final_spin_aligned_f32`: the forms of this language come with its own task
- `remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
- `remnant_final_spin_aligned_i64`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
- `remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
- `remnant_final_spin_f32`: the forms of this language come with its own task
- `remnant_final_spin_ratio`: the forms of this language come with its own task
- `remnant_final_spin_i64`: the forms of this language come with its own task
- `remnant_final_spin_with_f32`: the forms of this language come with its own task
- `remnant_final_spin_with_ratio`: the forms of this language come with its own task
- `remnant_final_spin_with_i64`: the forms of this language come with its own task
- `remnant_final_mass_fraction_f32`: the forms of this language come with its own task
- `remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
- `remnant_final_mass_fraction_i64`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
- `remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
- `remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
- `remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
- `remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
- `subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
- `subgrid_density_boost_factor_f32`: the forms of this language come with its own task
- `subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
- `subgrid_density_boost_factor_i64`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
- `subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
- `subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
- `subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_tidal_radius_f32`: the forms of this language come with its own task
- `tde_tidal_radius_ratio`: the forms of this language come with its own task
- `tde_tidal_radius_i64`: the forms of this language come with its own task
- `tde_tidal_radius_rg_f32`: the forms of this language come with its own task
- `tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
- `tde_tidal_radius_rg_i64`: the forms of this language come with its own task
- `tde_penetration_factor_f32`: the forms of this language come with its own task
- `tde_penetration_factor_ratio`: the forms of this language come with its own task
- `tde_penetration_factor_i64`: the forms of this language come with its own task
- `tde_hills_mass_msun_f32`: the forms of this language come with its own task
- `tde_hills_mass_msun_ratio`: the forms of this language come with its own task
- `tde_hills_mass_msun_i64`: the forms of this language come with its own task
- `tde_debris_energy_spread_f32`: the forms of this language come with its own task
- `tde_debris_energy_spread_ratio`: the forms of this language come with its own task
- `tde_debris_energy_spread_i64`: the forms of this language come with its own task
- `tde_fallback_time_yr_f32`: the forms of this language come with its own task
- `tde_fallback_time_yr_ratio`: the forms of this language come with its own task
- `tde_fallback_time_yr_i64`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
- `tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
- `tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
- `winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
- `winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
- `winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
<!-- C number forms: end -->

## Release notes

- First version: the plain and `_With` forms of the packages `Kerr`, `Accretion`, `Winds`, `Subgrid`, `Tde`,
  `Binary`, `Gw`, `Remnant` and `Orbit`, the result record, the settings, and the example of this page.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
