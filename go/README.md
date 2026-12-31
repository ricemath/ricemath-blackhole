<!-- user-page -->
# ricemath-blackhole for Go

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Formulas of black hole physics for Go programs: Kerr orbits, accretion, binaries, gravitational waves, mergers,
tidal disruption events, winds and stellar orbits. Each function gives a value and an error. Most functions can
also take numbers with an uncertainty. The library is pure Go: standard library only, no cgo.

## Install

The library is in the folder `go/` of the source tree. Use a `replace` line in the `go.mod` file of your program:

```text
require ricemath.com/blackhole v0.0.0
replace ricemath.com/blackhole => /path/to/ricemath-blackhole/go
```

You need Go 1.24 or later. The library has no other dependency.

## Example

```go
// Command readme is the example of go/README.md. The gate runs it and compares its output with the page.
package main

import (
	"errors"
	"fmt"

	blackhole "ricemath.com/blackhole"
)

func main() {
	// A plain call: the spin of a black hole gives the radius of its innermost stable circular orbit.
	r, err := blackhole.IscoRadiusRg(0.5)
	fmt.Printf("isco radius: %.6f rg, error: %v\n", r, err)

	// A call with an uncertainty: a value and its standard deviation.
	u, err := blackhole.TidalRadiusU(blackhole.Measured{Value: 1e6, SD: 1e5}, blackhole.Measured{Value: 1}, blackhole.Measured{Value: 1})
	fmt.Printf("tidal radius: %.4g +/- %.2g m, error: %v\n", u.Value, u.StdDev, err)

	// A quasinormal mode of the final black hole.
	f, err := blackhole.QnmFrequencyHz("berti06_l2_m2_n0", 10, 0)
	fmt.Printf("ringdown frequency: %.1f Hz, error: %v\n", f, err)

	// A setting: change the radiative efficiency for one call.
	s := blackhole.BuiltinSettings()
	if err := s.Set("radiative_efficiency", blackhole.Measured{Value: 0.2}); err != nil {
		fmt.Println(err)
		return
	}
	v, err := blackhole.EnergyDrivenShellSpeedKmS(200, 0.1, 0.5, &s)
	fmt.Printf("shell speed: %.2f km/s, error: %v\n", v, err)

	// An error: a spin above 1 is out of range.
	_, err = blackhole.IscoRadiusRg(1.5)
	var e *blackhole.Error
	if errors.As(err, &e) {
		fmt.Println("kind:", e.Kind, "argument:", e.Argument)
	}
	fmt.Println("out of range:", errors.Is(err, blackhole.KindOutOfRange))
}
```

The program prints:

```text
isco radius: 4.233003 rg, error: <nil>
tidal radius: 6.957e+10 +/- 2.3e+09 m, error: <nil>
ringdown frequency: 1190.1 Hz, error: <nil>
shell speed: 430.79 km/s, error: <nil>
kind: OutOfRange argument: spin
out of range: true
```

## How to read an error

A function gives a value and an error. When the error is not `nil`, the value is 0. The error has the type
`*blackhole.Error` with these fields: `Kind` (the class of the error), `Argument` (the name of the input that is
wrong), `Reason` and `Line` (for text that was read). The kinds are `OutOfRange`, `NotFinite`, `BadArgument`,
`BadStdDev`, `BadCorrelation`, `Unavailable`, `UnknownKey`, `UnknownSet`, `BadNumber` and `NegativeStdDev`.
Use `errors.Is(err, blackhole.KindOutOfRange)` to test the kind, and `errors.As(err, &e)` to read the fields.
A wrong input never stops the program.

## How to give an uncertainty

Each function has three forms:

- `Name(inputs...)` gives a value.
- `NameU(Measured...)` takes one `Measured{Value, SD}` for each input (the value and its standard deviation).
  It gives an `Uncertain` result: `Value`, `StdDev` and `Warning` (`nil` for none). The warning `near_limit` means
  that an input plus or minus 2 standard deviations leaves its range. The warning `outside_calibration` means
  that an input is outside the range where a fit holds.
- `NamePropagate(values, stdDevs, correlation)` takes the values and the standard deviations as lists, and an
  optional correlation matrix (`nil` for none). It gives the result and the gradient: the partial derivative of
  the result for each input.

A standard deviation of a setting adds to the standard deviation of the result. An input with the standard
deviation 0 is exact. The rules are in `spec/uncertainty.md`.

## Settings

A function that uses a constant or a fitted number takes the settings as its last, optional argument. With no
settings it uses the default settings.

```go
s := blackhole.BuiltinSettings()
err := s.Set("radiative_efficiency", blackhole.Measured{Value: 0.2})
v, err := blackhole.EnergyDrivenShellSpeedKmS(200, 0.1, 0.5, &s)
```

You can read the settings from YAML text (`FromYAML`), from a file (`SettingsFromFile`) and from variables
`RICEMATH_BLACKHOLE_*` (`SettingsFromEnv`). `Settings.YAML` writes them. `Settings.Describe` and `Info` list
each setting with its unit and its source. `SetDefaultSettings` changes the default settings of the process. The
settings and their format are in `docs/pages/settings.md`; the fitted sets are in `docs/pages/calibrations.md`.

## Functions

The name of a function is its C name without the module, in PascalCase. All lengths, times and masses use the
units in the input names: `_msun` solar masses, `_au` astronomical units, `_yr` years, `_hz` hertz, `_km_s` km/s,
`_rad` radians. An input with no unit in its name is in SI units or has no dimension. `_rg` is a length in units of
`G M / c^2`.

### Module `kerr`

- `GravitationalRadius(massMsun, settings)`: inputs `mass_msun` (solar masses). Result: `G M / c^2` in metres. Range and errors: mass above 0.
  Forms: `GravitationalRadiusU` and `GravitationalRadiusPropagate`.
- `HorizonRadiusRg(spin)`: inputs `spin` (no unit). Result: `1 + sqrt((1 - a)(1 + a))`. Range and errors: spin -1 to 1.
  Forms: `HorizonRadiusRgU` and `HorizonRadiusRgPropagate`.
- `IscoRadiusRg(spin)`: inputs `spin` (no unit). Result: innermost stable circular orbit. Range and errors: spin -1 to 1.
  Forms: `IscoRadiusRgU` and `IscoRadiusRgPropagate`.
- `PhotonOrbitRadiusRg(spin)`: inputs `spin` (no unit). Result: circular photon orbit. Range and errors: spin -1 to 1.
  Forms: `PhotonOrbitRadiusRgU` and `PhotonOrbitRadiusRgPropagate`.
- `OrbitSpecificEnergy(spin, radiusRg)`: inputs `spin` (no unit), `radius_rg` (gravitational radii). Result: energy per unit of rest-mass energy (above 1 is unbound). Range and errors: radius above the photon orbit.
  Forms: `OrbitSpecificEnergyU` and `OrbitSpecificEnergyPropagate`.
- `IscoEfficiency(spin)`: inputs `spin` (no unit). Result: radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included. Range and errors: spin -1 to 1.
  Forms: `IscoEfficiencyU` and `IscoEfficiencyPropagate`.
- `OrbitalFrequencyHz(massMsun, spin, radiusRg, settings)`: inputs `mass_msun` (solar masses), `spin` (no unit), `radius_rg` (gravitational radii). Result: frequency for a distant observer, in hertz. Range and errors: radius above the photon orbit.
  Forms: `OrbitalFrequencyHzU` and `OrbitalFrequencyHzPropagate`.
- `RadialEpicyclicFrequencyHz(massMsun, spin, radiusRg, settings)`: inputs `mass_msun` (solar masses), `spin` (no unit), `radius_rg` (gravitational radii). Result: radial epicyclic frequency; 0 at the ISCO. Range and errors: radius at or above the ISCO.
  Forms: `RadialEpicyclicFrequencyHzU` and `RadialEpicyclicFrequencyHzPropagate`.
- `VerticalEpicyclicFrequencyHz(massMsun, spin, radiusRg, settings)`: inputs `mass_msun` (solar masses), `spin` (no unit), `radius_rg` (gravitational radii). Result: vertical epicyclic frequency. Range and errors: radius above the photon orbit.
  Forms: `VerticalEpicyclicFrequencyHzU` and `VerticalEpicyclicFrequencyHzPropagate`.
- `SpinFromIscoEfficiency(efficiency)`: inputs `efficiency` (no unit). Result: inverse of `isco_efficiency`, closed form. Range and errors: `1 - sqrt(25/27)` to `1 - sqrt(1/3)`.
  Forms: `SpinFromIscoEfficiencyU` and `SpinFromIscoEfficiencyPropagate`.

### Module `accretion`

- `EddingtonLuminosityErgS(massMsun, settings)`: inputs `mass_msun` (solar masses). Result: `4 pi G M m_p c mu_e / sigma_T` in erg/s. Range and errors: mass above 0.
  Forms: `EddingtonLuminosityErgSU` and `EddingtonLuminosityErgSPropagate`.
- `EddingtonAccretionRateMsunYr(massMsun, settings)`: inputs `mass_msun` (solar masses). Result: Eddington luminosity over `eddington_rate_efficiency c^2`. Range and errors: mass above 0.
  Forms: `EddingtonAccretionRateMsunYrU` and `EddingtonAccretionRateMsunYrPropagate`.
- `ThinDiscFlux(massMsun, accretionRateMsunYr, radiusRg, innerRadiusRg, settings)`: inputs `mass_msun` (solar masses), `accretion_rate_msun_yr` (years), `radius_rg` (gravitational radii), `inner_radius_rg` (gravitational radii). Result: energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction. Range and errors: rate 0 or more, inner radius 1 or more, radius at least the inner radius.
  Forms: `ThinDiscFluxU` and `ThinDiscFluxPropagate`.
- `ThinDiscTemperature(massMsun, accretionRateMsunYr, radiusRg, innerRadiusRg, settings)`: inputs `mass_msun` (solar masses), `accretion_rate_msun_yr` (years), `radius_rg` (gravitational radii), `inner_radius_rg` (gravitational radii). Result: effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0. Range and errors: as the flux.
  Forms: `ThinDiscTemperatureU` and `ThinDiscTemperaturePropagate`.
- `DiscViscousTimeYr(massMsun, radiusRg, viscosityAlpha, aspectRatio, settings)`: inputs `mass_msun` (solar masses), `radius_rg` (gravitational radii), `viscosity_alpha` (no unit), `aspect_ratio` (no unit). Result: `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time. Range and errors: alpha and aspect ratio above 0, at most 1.
  Forms: `DiscViscousTimeYrU` and `DiscViscousTimeYrPropagate`.
- `ToomreQGas(soundSpeed, epicyclicFrequency, surfaceDensity, settings)`: inputs `sound_speed` (no unit), `epicyclic_frequency` (no unit), `surface_density` (no unit). Result: `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances. Range and errors: each above 0.
  Forms: `ToomreQGasU` and `ToomreQGasPropagate`.
- `BondiRadius(massMsun, soundSpeed, settings)`: inputs `mass_msun` (solar masses), `sound_speed` (no unit). Result: `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives. Range and errors: both above 0.
  Forms: `BondiRadiusU` and `BondiRadiusPropagate`.
- `BondiEigenvalue(adiabaticIndex)`: inputs `adiabatic_index` (no unit). Result: factor lambda of the largest steady spherical inflow. Range and errors: 1 to 5/3.
  Forms: `BondiEigenvalueU` and `BondiEigenvaluePropagate`.
- `BondiAccretionRateMsunYr(massMsun, density, soundSpeed, adiabaticIndex, settings)`: inputs `mass_msun` (solar masses), `density` (no unit), `sound_speed` (no unit), `adiabatic_index` (no unit). Result: `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole. Range and errors: as above.
  Forms: `BondiAccretionRateMsunYrU` and `BondiAccretionRateMsunYrPropagate`.
- `BondiHoyleLyttletonRateMsunYr(massMsun, density, soundSpeed, relativeSpeed, settings)`: inputs `mass_msun` (solar masses), `density` (no unit), `sound_speed` (no unit), `relative_speed` (no unit). Result: `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue. Range and errors: speed 0 or more.
  Forms: `BondiHoyleLyttletonRateMsunYrU` and `BondiHoyleLyttletonRateMsunYrPropagate`.

### Module `binary`

- `ChirpMassMsun(mass1Msun, mass2Msun)`: inputs `mass1_msun` (solar masses), `mass2_msun` (solar masses). Result: `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses; a detector measures this times `(1 + z)`. Range and errors: each mass above 0, else `OutOfRange`.
  Forms: `ChirpMassMsunU` and `ChirpMassMsunPropagate`.
- `EccentricityEnhancement(eccentricity)`: inputs `eccentricity` (no unit). Result: `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)`, the orbit average of the radiated power per power of the circular orbit with the same `a`; `da/dt = -(64/5) G^3 m1 m2 M F / (c^5 a^3)`. Range and errors: `0 <= e < 1`, else `OutOfRange(eccentricity)`.
  Forms: `EccentricityEnhancementU` and `EccentricityEnhancementPropagate`.
- `MergerTimeYr(mass1Msun, mass2Msun, semiMajorAxisPc, eccentricity, settings)`: inputs `mass1_msun` (solar masses), `mass2_msun` (solar masses), `semi_major_axis_pc` (parsec), `eccentricity` (no unit). Result: `T = T_c (1 + sum of three terms c e^n) (1 - e^2)^(7/2)` in years, `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`; at `e = 0` it is `T_c` and does not use the set. Range and errors: masses and `a` above 0, `0 <= e < 1`; warning `outside_calibration` above `e = 0.99999`.
  Forms: `MergerTimeYrU` and `MergerTimeYrPropagate`.
- `StellarHardeningTimeYr(semiMajorAxisPc, stellarDensityMsunPc3, velocityDispersionKmS, hardeningRate, settings)`: inputs `semi_major_axis_pc` (parsec), `stellar_density_msun_pc3` (solar masses per pc^3), `velocity_dispersion_km_s` (km/s), `hardening_rate` (no unit). Result: `a / abs(da/dt) = sigma / (G rho H a)` in years, `H` defined by `d(1/a)/dt = G rho H / sigma`, no default for `H`. Range and errors: each above 0.
  Forms: `StellarHardeningTimeYrU` and `StellarHardeningTimeYrPropagate`.

### Module `gw`

- `GwFrequencyHz(orbitalPeriodYr, redshift, settings)`: inputs `orbital_period_yr` (years), `redshift` (no unit). Result: `2 / (P (1 + z))` in hertz, the second harmonic; `P` in the frame of the source. Range and errors: period above 0, redshift at least 0.
  Forms: `GwFrequencyHzU` and `GwFrequencyHzPropagate`.
- `StrainAmplitudeFaceOn(chirpMassMsun, gwFrequencyHz, distanceMpc, settings)`: inputs `chirp_mass_msun` (solar masses), `gw_frequency_hz` (hertz), `distance_mpc` (megaparsec). Result: `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)`, each polarisation of a circular binary seen face-on. Range and errors: each above 0.
  Forms: `StrainAmplitudeFaceOnU` and `StrainAmplitudeFaceOnPropagate`.
- `BackgroundCharacteristicStrain(frequencyHz, amplitude, referenceFrequencyHz, spectralExponent)`: inputs `frequency_hz` (hertz), `amplitude` (no unit), `reference_frequency_hz` (hertz), `spectral_exponent` (no unit). Result: `h_c = A (f / f_ref)^alpha`. Range and errors: frequencies and amplitude above 0, exponent any finite number.
  Forms: `BackgroundCharacteristicStrainU` and `BackgroundCharacteristicStrainPropagate`.
- `HellingsDowns(separationRad)`: inputs `separation_rad` (radians). Result: `1/2 - x/4 + (3/2) x ln(x)`, `x = sin^2(angle / 2)`. Range and errors: angle from 0 to pi.
  Forms: `HellingsDownsU` and `HellingsDownsPropagate`.

### Module `orbit`

- `OrbitalPeriodYr(massMsun, semiMajorAxisAu, settings)`: inputs `mass_msun` (solar masses), `semi_major_axis_au` (au). Result: `2 pi sqrt(a^3 / (G M))` in years; `M` is the sum of both masses when the second body is not light. Range and errors: both above 0.
  Forms: `OrbitalPeriodYrU` and `OrbitalPeriodYrPropagate`.
- `EccentricAnomalyRad(meanAnomalyRad, eccentricity)`: inputs `mean_anomaly_rad` (radians), `eccentricity` (no unit). Result: the solution `E` of `E - e sin E = m`; `E - m` is periodic in `m`. Range and errors: `m` finite, `0 <= e < 1`.
  Forms: `EccentricAnomalyRadU` and `EccentricAnomalyRadPropagate`.
- `TrueAnomalyRad(eccentricAnomalyRad, eccentricity)`: inputs `eccentric_anomaly_rad` (radians), `eccentricity` (no unit). Result: `f`, in the same turn as `E`. Range and errors: `E` finite, `0 <= e < 1`.
  Forms: `TrueAnomalyRadU` and `TrueAnomalyRadPropagate`.
- `SkyOffsetNorthArcsec(semiMajorAxisArcsec, eccentricity, inclinationRad, nodeRad, pericentreRad, eccentricAnomalyRad)`: inputs `semi_major_axis_arcsec` (arcseconds), `eccentricity` (no unit), `inclination_rad` (radians), `node_rad` (radians), `pericentre_rad` (radians), `eccentric_anomaly_rad` (radians). Result: north offset in arcseconds. Range and errors: `a` above 0, `0 <= e < 1`, `0 <= i <= pi`, other angles finite.
  Forms: `SkyOffsetNorthArcsecU` and `SkyOffsetNorthArcsecPropagate`.
- `SkyOffsetEastArcsec(semiMajorAxisArcsec, eccentricity, inclinationRad, nodeRad, pericentreRad, eccentricAnomalyRad)`: inputs `semi_major_axis_arcsec` (arcseconds), `eccentricity` (no unit), `inclination_rad` (radians), `node_rad` (radians), `pericentre_rad` (radians), `eccentric_anomaly_rad` (radians). Result: east offset (right ascension times cos(declination)), same arguments. Range and errors: same.
  Forms: `SkyOffsetEastArcsecU` and `SkyOffsetEastArcsecPropagate`.
- `RadialVelocityKmS(massMsun, semiMajorAxisAu, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad, settings)`: inputs `mass_msun` (solar masses), `semi_major_axis_au` (au), `eccentricity` (no unit), `inclination_rad` (radians), `pericentre_rad` (radians), `eccentric_anomaly_rad` (radians). Result: `dz/dt = K (cos(w + f) + e cos w)` in km/s, positive away from the observer; Newtonian, no light travel time. Range and errors: see the module text.
  Forms: `RadialVelocityKmSU` and `RadialVelocityKmSPropagate`.
- `SchwarzschildPrecessionRad(massMsun, semiMajorAxisAu, eccentricity, settings)`: inputs `mass_msun` (solar masses), `semi_major_axis_au` (au), `eccentricity` (no unit). Result: `6 pi G M / (c^2 a (1 - e^2))` radians per orbit, first post-Newtonian order, no spin. Range and errors: mass, `a` above 0, `0 <= e < 1`.
  Forms: `SchwarzschildPrecessionRadU` and `SchwarzschildPrecessionRadPropagate`.
- `RelativisticRedshift(massMsun, semiMajorAxisAu, eccentricity, eccentricAnomalyRad, settings)`: inputs `mass_msun` (solar masses), `semi_major_axis_au` (au), `eccentricity` (no unit), `eccentric_anomaly_rad` (radians). Result: `(G M / c^2) (2/r - 1/(2a))`, no dimension, always positive; `c` times it is added to the radial velocity. Range and errors: as above, `E` finite.
  Forms: `RelativisticRedshiftU` and `RelativisticRedshiftPropagate`.
- `RoemerDelayS(semiMajorAxisAu, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad, settings)`: inputs `semi_major_axis_au` (au), `eccentricity` (no unit), `inclination_rad` (radians), `pericentre_rad` (radians), `eccentric_anomaly_rad` (radians). Result: `z / c` in seconds at emission; positive when the star is farther away than the hole. Range and errors: see the module text.
  Forms: `RoemerDelaySU` and `RoemerDelaySPropagate`.
- `ShapiroDelayS(massMsun, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad, settings)`: inputs `mass_msun` (solar masses), `eccentricity` (no unit), `inclination_rad` (radians), `pericentre_rad` (radians), `eccentric_anomaly_rad` (radians). Result: `-(2 G M / c^3) ln((r - z) / a)` in seconds, relative to a point with `r - z = a`; it can be negative; first order. Range and errors: `NotFinite` when `r - z` is 0 or less.
  Forms: `ShapiroDelaySU` and `ShapiroDelaySPropagate`.

### Module `remnant`

- `FinalSpinAligned(massRatio, spin1Parallel, spin2Parallel, settings)`: inputs `mass_ratio` (no unit), `spin1_parallel` (no unit), `spin2_parallel` (no unit). Result: the final spin with a sign (negative: opposite to `L`); `at = (chi1 + q^2 chi2) / (1 + q^2)`; 1 with its sign when the formula gives a length above 1. Range and errors: `q` in (0, 1], spins -1 to 1.
  Forms: `FinalSpinAlignedU` and `FinalSpinAlignedPropagate`.
- `FinalSpin(massRatio, spin1, spin2, tilt1Rad, tilt2Rad, deltaPhiRad, settings)`: inputs `mass_ratio` (no unit), `spin1` (no unit), `spin2` (no unit), `tilt1_rad` (radians), `tilt2_rad` (radians), `delta_phi_rad` (radians). Result: the length of `chit + nu l L`, at most 1. Range and errors: spins 0 to 1, tilts 0 to pi, `delta_phi_rad` any finite number.
  Forms: `FinalSpinU` and `FinalSpinPropagate`.
- `FinalMassFraction(massRatio, spin1Parallel, spin2Parallel, settings)`: inputs `mass_ratio` (no unit), `spin1_parallel` (no unit), `spin2_parallel` (no unit). Result: `M_f / (m1 + m2) = 1 - E_rad / M`; here `at` has the denominator `(1 + q)^2`. Range and errors: as `final_spin_aligned`.
  Forms: `FinalMassFractionU` and `FinalMassFractionPropagate`.
- `RecoilSpeedKmS(massRatio, spin1, spin2, tilt1Rad, tilt2Rad, deltaPhiRad, phaseRad, settings)`: inputs `mass_ratio` (no unit), `spin1` (no unit), `spin2` (no unit), `tilt1_rad` (radians), `tilt2_rad` (radians), `delta_phi_rad` (radians), `phase_rad` (radians). Result: the recoil speed in km/s; `phase_rad` is the angle `Theta` of the paper: it is not known for a real merger, so the user draws it (the paper takes it uniform from 0 to pi); pi/2 removes the part along `L`. Range and errors: as `final_spin`; `phase_rad` any finite number.
  Forms: `RecoilSpeedKmSU` and `RecoilSpeedKmSPropagate`.
- `QnmFrequencyHz(modeKey string, massFinalMsun, spinFinal, settings)`: inputs `mode_key` (no unit), `mass_final_msun` (solar masses), `spin_final` (no unit). Result: `f = F c^3 / (2 pi G M_f)` in hertz, `F = f1 + f2 (1 - j)^f3`. Range and errors: mass above 0, `0 <= spin_final < 1`; warning `outside_calibration` above 0.99.
  Forms: `QnmFrequencyHzU` and `QnmFrequencyHzPropagate`.
- `QnmQualityFactor(modeKey string, spinFinal)`: inputs `mode_key` (no unit), `spin_final` (no unit). Result: `Q = q1 + q2 (1 - j)^q3`; the damping time of the amplitude is `Q / (pi f)`. Range and errors: `0 <= spin_final < 1`; no `_with` form (no constant).
  Forms: `QnmQualityFactorU` and `QnmQualityFactorPropagate`.

### Module `subgrid`

- `CappedBondiRateMsunYr(massMsun, density, soundSpeed, relativeSpeed, boostFactor, settings)`: inputs `mass_msun` (solar masses), `density` (no unit), `sound_speed` (no unit), `relative_speed` (no unit), `boost_factor` (no unit). Result: the smaller of `boost_factor` times the Bondi-Hoyle-Lyttleton rate and the Eddington accretion rate, in solar masses for each year; density in kg/m^3, speeds in m/s. Range and errors: each above 0; `relative_speed` 0 or larger.
  Forms: `CappedBondiRateMsunYrU` and `CappedBondiRateMsunYrPropagate`.
- `RotationLimitedAccretionFactor(soundSpeed, rotationSpeed, viscosityParameter)`: inputs `sound_speed` (no unit), `rotation_speed` (no unit), `viscosity_parameter` (no unit). Result: `min(1, (c_s / V_phi)^3 / C_visc)`; `C_visc` has no default (record `eagle_parameters` lists the values of three simulations). Range and errors: each above 0.
  Forms: `RotationLimitedAccretionFactorU` and `RotationLimitedAccretionFactorPropagate`.
- `DensityBoostFactor(hydrogenDensityCm3, settings)`: inputs `hydrogen_density_cm3` (cm^-3). Result: 1 at and below the threshold `n*`, else `(n / n*)^slope`, with the set `density_boost` (default `bs09_boost`); continuous at `n*`, derivative not (seam). Range and errors: density above 0, in hydrogen atoms for each cm^3.
  Forms: `DensityBoostFactorU` and `DensityBoostFactorPropagate`.
- `ThermalFeedbackPowerErgS(accretionRateMsunYr, settings)`: inputs `accretion_rate_msun_yr` (years). Result: `eps_f eps_r Mdot c^2` in erg/s, set `thermal_feedback` (default `bs09_feedback`); `Mdot` is the flow to the hole before the radiated part is taken off. Range and errors: rate 0 or larger, in solar masses for each year.
  Forms: `ThermalFeedbackPowerErgSU` and `ThermalFeedbackPowerErgSPropagate`.
- `BlackHoleGrowthRateMsunYr(accretionRateMsunYr, settings)`: inputs `accretion_rate_msun_yr` (years). Result: `(1 - eps_r) Mdot` in solar masses for each year, `eps_r` of the set `thermal_feedback`. Range and errors: rate 0 or larger.
  Forms: `BlackHoleGrowthRateMsunYrU` and `BlackHoleGrowthRateMsunYrPropagate`.

### Module `tde`

- `TidalRadius(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `R (eta^2 M / m)^(1/3)` in metres. Range and errors: each above 0.
  Forms: `TidalRadiusU` and `TidalRadiusPropagate`.
- `TidalRadiusRg(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `r_t c^2 / (G M)`. Range and errors: each above 0.
  Forms: `TidalRadiusRgU` and `TidalRadiusRgPropagate`.
- `PenetrationFactor(massMsun, starMassMsun, starRadiusRsun, pericentreRadius, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii), `pericentre_radius` (no unit). Result: `r_t / r_p`, `r_p` in metres; some papers (for example Lodato, King and Pringle 2009) use the inverse ratio. Range and errors: each above 0.
  Forms: `PenetrationFactorU` and `PenetrationFactorPropagate`.
- `HillsMassMsun(starMassMsun, starRadiusRsun, settings)`: inputs `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: the black hole mass at which `r_t = x G M / c^2`, `x` = `hills_critical_radius_rg`, in solar masses; a Newtonian estimate with no spin. Range and errors: each above 0.
  Forms: `HillsMassMsunU` and `HillsMassMsunPropagate`.
- `DebrisEnergySpread(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `k G M R / r_t^2` in J/kg; it does not depend on the penetration factor. Range and errors: each above 0.
  Forms: `DebrisEnergySpreadU` and `DebrisEnergySpreadPropagate`.
- `FallbackTimeYr(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `2 pi G M / (2 d_eps)^(3/2)` in years. Range and errors: each above 0.
  Forms: `FallbackTimeYrU` and `FallbackTimeYrPropagate`.
- `PeakFallbackRateMsunYr(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `(n - 1) w m / t_fb` in solar masses for each year. Range and errors: each above 0.
  Forms: `PeakFallbackRateMsunYrU` and `PeakFallbackRateMsunYrPropagate`.
- `FallbackRateMsunYr(timeYr, massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `time_yr` (years), `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: the peak times `(t / t_fb)^(-n)`; 0 before `t_fb`. Range and errors: each above 0.
  Forms: `FallbackRateMsunYrU` and `FallbackRateMsunYrPropagate`.
- `PeakFallbackEddingtonRatio(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: the peak over `L_Edd / (q c^2)`. Range and errors: each above 0.
  Forms: `PeakFallbackEddingtonRatioU` and `PeakFallbackEddingtonRatioPropagate`.
- `SuperEddingtonEndTimeYr(massMsun, starMassMsun, starRadiusRsun, settings)`: inputs `mass_msun` (solar masses), `star_mass_msun` (solar masses), `star_radius_rsun` (solar radii). Result: `t_fb` times the ratio to the power `1/n`, in years. Range and errors: each above 0; ratio of the peak at least 1, else `OutOfRange(mass_msun)`.
  Forms: `SuperEddingtonEndTimeYrU` and `SuperEddingtonEndTimeYrPropagate`.

### Module `winds`

- `MomentumDrivenCriticalMassMsun(velocityDispersionKmS, gasFraction, settings)`: inputs `velocity_dispersion_km_s` (km/s), `gas_fraction` (no unit). Result: `f_g kappa sigma^4 / (pi G^2)` in solar masses, `kappa = sigma_T / (m_p mu_e)`. Range and errors: sigma above 0; gas fraction above 0, at most 1.
  Forms: `MomentumDrivenCriticalMassMsunU` and `MomentumDrivenCriticalMassMsunPropagate`.
- `EnergyDrivenShellSpeedKmS(velocityDispersionKmS, eddingtonRatio, gasFractionRatio, settings)`: inputs `velocity_dispersion_km_s` (km/s), `eddington_ratio` (no unit), `gas_fraction_ratio` (no unit). Result: `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, `eta` = `radiative_efficiency`, `q = f_c / f_g`. Range and errors: each above 0.
  Forms: `EnergyDrivenShellSpeedKmSU` and `EnergyDrivenShellSpeedKmSPropagate`.
- `EnergyDrivenOutflowSpeedKmS(velocityDispersionKmS, eddingtonRatio, gasFractionRatio, adiabaticIndex, settings)`: inputs `velocity_dispersion_km_s` (km/s), `eddington_ratio` (no unit), `gas_fraction_ratio` (no unit), `adiabatic_index` (no unit). Result: the shell speed times `(gamma + 1) / 2`, in km/s; the index has no default, 5/3 is a monatomic gas. Range and errors: as above; index 1 to 5/3.
  Forms: `EnergyDrivenOutflowSpeedKmSU` and `EnergyDrivenOutflowSpeedKmSPropagate`.

## Not in Go, or with another name

Each line names a function of the C library that has no function of the same name in Go, with the reason.

- `settings_size`: Go has the type `Settings`; the size of the C structure has no use there
- `settings_align`: Go has the type `Settings`; the alignment of the C structure has no use there
- `settings_default`: use `BuiltinSettings()` or `DefaultSettings()`
- `settings_get`: use `Settings.Get`
- `settings_set`: use `Settings.Set`
- `settings_set_fraction`: give the quotient of two numbers to `Settings.Set`; Go has no separate call for an exact fraction
- `settings_set_named`: use `Settings.SetNamed`
- `settings_apply_yaml`: use `Settings.ApplyYAML` or `FromYAML`
- `settings_apply_env_text`: use `Settings.ApplyEnvText`
- `settings_apply_env_var`: use `Settings.ApplyEnvVar`
- `settings_yaml`: use `Settings.YAML`
- `settings_fingerprint`: use `Settings.Fingerprint`
- `settings_validate`: use `Settings.Validate`
- `settings_info_count`: use `len(Info())`
- `settings_info`: use `Info()`
- `batch_horizon_radius_rg`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_isco_radius_rg`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_photon_orbit_radius_rg`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_isco_efficiency`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_orbital_frequency_hz_with`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_gw_frequency_hz_with`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function
- `batch_strain_amplitude_face_on_with`: Go has no batch call: a batch call saves the cost of crossing from C into Rust, and Go has no such cost; loop over the plain function

<!-- C number forms: generated -->
The C number forms below are excluded from this Go package:

- `tde_peak_fallback_eddington_ratio`: the forms of this language come with its own task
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

- This is the first version of the Go package. It has the modules `kerr`, `accretion`, `binary`, `gw`,
  `orbit`, `remnant`, `subgrid`, `tde` and `winds`.
- A function of the module `subgrid` that takes the lower or the higher of two formulas (`CappedBondiRateMsunYr`,
  `RotationLimitedAccretionFactor`, `DensityBoostFactor`) gives the formula that is active. Near the point where the two
  formulas are equal, the uncertain forms do not widen the standard deviation and do not give the warning
  `near_limit`. The same holds for `FallbackRateMsunYr` at the fallback time, and for `FinalSpinAligned` and
  `FinalSpin` where the formula gives a spin of 1.
- The `_budget` forms of the C library are not in Go.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->
