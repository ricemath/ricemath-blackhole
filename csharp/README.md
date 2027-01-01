<!-- user-page -->
# Ricemath.Blackhole for C#

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

The assembly `Ricemath.Blackhole` has the functions of the ricemath black hole library for .NET: Kerr orbits,
accretion, winds, sub-grid models, tidal disruption, binaries, gravitational waves, remnants and orbits.
The assembly calls the C library of ricemath-blackhole, so a C# result has the same bits as the Rust result.
The assembly has 62 functions. Each function has a plain call, a call with uncertain numbers, and a
call that gives the gradient.

## Install

Add the package to a .NET 10 project:

```sh
dotnet add package RiceMath.Blackhole
```

The package includes the native library for Linux x64 (`linux-x64`), Linux ARM64 (`linux-arm64`),
macOS x64 (`osx-x64`), macOS ARM64 (`osx-arm64`) and Windows x64 (`win-x64`).
.NET loads the native library automatically; no library variable or separate C installation is needed.
The namespace and assembly name are `Ricemath.Blackhole`.

To build from source, build the C library and run `bash csharp/pack.sh`. The package is written to
`target/csharp/pkg`. A source project reference can use `RMB_CAPI_LIBRARY` to name a native library.

## Example

This program is `csharp/example/Program.cs`.

```csharp
using System.Globalization;
using Ricemath.Blackhole;

CultureInfo.CurrentCulture = CultureInfo.InvariantCulture;

// A plain call.
Console.WriteLine(Blackhole.KerrIscoRadiusRg(0.5).ToString("F6"));

// A call with an uncertainty: the spin 0.5 with a standard deviation of 0.01.
Uncertain u = Blackhole.KerrIscoRadiusRgU(new Measured(0.5, 0.01));
Console.WriteLine($"{u.Value:F6} +/- {u.StdDev:F6}");

// An error: the spin must be in the range -1 to 1.
try
{
    Blackhole.KerrIscoRadiusRg(2);
}
catch (BlackholeException e)
{
    Console.WriteLine($"{e.Kind} {e.Argument}");
}

// A setting: a new speed of light changes the gravitational radius.
Settings s = Settings.Defaults().With("constants.speed_of_light", 3e8);
Console.WriteLine(Blackhole.KerrGravitationalRadius(1, s).ToString("F3"));
```

The program prints:

```text
4.233003
4.233003 +/- 0.039148
OutOfRange spin
1474.583
```

## Use

Each function is a static method of the class `Blackhole`. The name is the module and the function in Pascal
case: the C function `kerr_isco_radius_rg` is `Blackhole.KerrIscoRadiusRg`. The inputs are `double` numbers.
Each method has these forms:

- `KerrIscoRadiusRg(spin)`: plain numbers, the result is a `double`.
- `KerrIscoRadiusRgU(new Measured(0.5, 0.01))`: each input is a `Measured` (a value and a standard deviation).
  The result is an `Uncertain` with `Value`, `StdDev`, `Warning` and `WarningInput`.
- `KerrIscoRadiusRgPropagate(values, stdDevs, correlation)`: arrays with one number for each input, and an
  optional correlation matrix (`double[,]`, one row and one column for each input). The result is a `Propagated`
  with `Output` and `Gradient`.

A function of the module `remnant` that uses a mode takes the key of the mode (a text such as
`berti06_l2_m2_n0`) before the numbers. Each method takes the optional last argument `settings`.
The table `Blackhole.Functions` lists all functions with their names, modules and number of inputs.

## Errors

A call that the library rejects throws `BlackholeException`. It has `Kind` (for example `OutOfRange`,
`NotFinite`, `BadStdDev`, `BadCorrelation`, `Unavailable`, `UnknownKey`), `Argument` (the name of the argument that
is wrong) and `Reason`. For a text, `Line` is the line of the text that is wrong. The process does not stop.

```csharp
try { Blackhole.KerrIscoRadiusRg(2); }
catch (BlackholeException e) { Console.WriteLine($"{e.Kind} {e.Argument}"); }
```

## Uncertainty

Give a number with its standard deviation as `new Measured(value, stdDev)`. A standard deviation of 0 means an
exact number. A standard deviation that is negative, infinite or not a number gives `BadStdDev`. The result
`Uncertain` has a warning when an input is near the limit of the range (`NearLimit`) or outside the range of a
calibration (`OutsideCalibration`); `WarningInput` is the name of that input. When the derivative is not finite,
the call throws `Unavailable`. A correlation matrix that the library refuses throws `BadCorrelation`.

## Settings

A function that uses a constant of a paper has a setting for it. The class `Settings` holds them. A `Settings`
object never changes; each change gives a new object. The C library reads all text.

```csharp
Settings s = Settings.Defaults().With("constants.speed_of_light", 3e8);
double r = Blackhole.KerrGravitationalRadius(1, s);
Settings.SetDefault(s);
```

- `Settings.Defaults()`: the values of the library.
- `Settings.Current`: the settings that a call without a settings argument uses. At first use they are the
  defaults, then the file that the variable `RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.FromFile(path)`: the defaults with the YAML text of a file.
- `Settings.FromEnvironment()`: the defaults with the variables `RICEMATH_BLACKHOLE_*`.
- `Settings.SetDefault(settings)`: the settings of the calls without a settings argument.
- `settings.With(key, value, stdDev)` and `settings.With(key, setName)`: change one key, or choose a named set.
- `settings.Get(key)`: the value and the standard deviation of a key.
- `settings.ToYaml()`: the settings as YAML text.
- `settings.Describe()`: for each setting, the key, value, unit, citation and description.

See `docs/pages/settings.md` for the keys.

## Functions

The units: an input with no unit in its name is in SI units or has no dimension.

### Module `kerr`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `KerrGravitationalRadius` | massMsun | mass in solar masses; result in metres | `G M / c^2` in metres | mass above 0 |
| `KerrHorizonRadiusRg` | spin | spin has no unit; result in G M / c^2 | `1 + sqrt((1 - a)(1 + a))` | spin -1 to 1 |
| `KerrIscoEfficiency` | spin | spin has no unit; result has no unit | radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included | spin -1 to 1 |
| `KerrIscoRadiusRg` | spin | spin has no unit; result in G M / c^2 | innermost stable circular orbit | spin -1 to 1 |
| `KerrOrbitSpecificEnergy` | spin, radiusRg | spin has no unit; radius in G M / c^2; result in units of the rest-mass energy | energy per unit of rest-mass energy (above 1 is unbound) | radius above the photon orbit |
| `KerrOrbitalFrequencyHz` | massMsun, spin, radiusRg | mass in solar masses; radius in G M / c^2; result in hertz | frequency for a distant observer, in hertz | radius above the photon orbit |
| `KerrPhotonOrbitRadiusRg` | spin | spin has no unit; result in G M / c^2 | circular photon orbit | spin -1 to 1 |
| `KerrRadialEpicyclicFrequencyHz` | massMsun, spin, radiusRg | mass in solar masses; radius in G M / c^2; result in hertz | radial epicyclic frequency; 0 at the ISCO | radius at or above the ISCO |
| `KerrSpinFromIscoEfficiency` | efficiency | efficiency has no unit; result is the spin | inverse of `isco_efficiency`, closed form | `1 - sqrt(25/27)` to `1 - sqrt(1/3)` |
| `KerrVerticalEpicyclicFrequencyHz` | massMsun, spin, radiusRg | mass in solar masses; radius in G M / c^2; result in hertz | vertical epicyclic frequency | radius above the photon orbit |

### Module `accretion`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `AccretionBondiAccretionRateMsunYr` | massMsun, density, soundSpeed, adiabaticIndex | mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year | `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole | as above |
| `AccretionBondiEigenvalue` | adiabaticIndex | no unit | factor lambda of the largest steady spherical inflow | 1 to 5/3 |
| `AccretionBondiHoyleLyttletonRateMsunYr` | massMsun, density, soundSpeed, relativeSpeed | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue | speed 0 or more |
| `AccretionBondiRadius` | massMsun, soundSpeed | mass in solar masses; sound speed in m/s; result in metres | `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives | both above 0 |
| `AccretionDiscViscousTimeYr` | massMsun, radiusRg, viscosityAlpha, aspectRatio | mass in solar masses; radius in G M / c^2; result in Julian years | `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time | alpha and aspect ratio above 0, at most 1 |
| `AccretionEddingtonAccretionRateMsunYr` | massMsun | mass in solar masses; result in solar masses for each year | Eddington luminosity over `eddington_rate_efficiency c^2` | mass above 0 |
| `AccretionEddingtonLuminosityErgS` | massMsun | mass in solar masses; result in erg/s | `4 pi G M m_p c mu_e / sigma_T` in erg/s | mass above 0 |
| `AccretionThinDiscFlux` | massMsun, accretionRateMsunYr, radiusRg, innerRadiusRg | mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2 | energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction | rate 0 or more, inner radius 1 or more, radius at least the inner radius |
| `AccretionThinDiscTemperature` | massMsun, accretionRateMsunYr, radiusRg, innerRadiusRg | as thin_disc_flux; result in K | effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0 | as the flux |
| `AccretionToomreQGas` | soundSpeed, epicyclicFrequency, surfaceDensity | sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit | `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances | each above 0 |

### Module `winds`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `WindsEnergyDrivenOutflowSpeedKmS` | velocityDispersionKmS, eddingtonRatio, gasFractionRatio, adiabaticIndex | sigma in km/s; result in km/s | the shell speed times `(gamma + 1) / 2`, in km/s; the index has no default, 5/3 is a monatomic gas | as above; index 1 to 5/3 |
| `WindsEnergyDrivenShellSpeedKmS` | velocityDispersionKmS, eddingtonRatio, gasFractionRatio | sigma in km/s; result in km/s | `(2 eta l q sigma^2 c / 3)^(1/3)` in km/s, `eta` = `radiative_efficiency`, `q = f_c / f_g` | each above 0 |
| `WindsMomentumDrivenCriticalMassMsun` | velocityDispersionKmS, gasFraction | sigma in km/s; result in solar masses | `f_g kappa sigma^4 / (pi G^2)` in solar masses, `kappa = sigma_T / (m_p mu_e)` | sigma above 0; gas fraction above 0, at most 1 |

### Module `subgrid`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `SubgridBlackHoleGrowthRateMsunYr` | accretionRateMsunYr | solar masses for each year | `(1 - eps_r) Mdot` in solar masses for each year, `eps_r` of the set `thermal_feedback` | rate 0 or larger |
| `SubgridCappedBondiRateMsunYr` | massMsun, density, soundSpeed, relativeSpeed, boostFactor | mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year | the smaller of `boost_factor` times the Bondi-Hoyle-Lyttleton rate and the Eddington accretion rate, in solar masses for each year; density in kg/m^3, speeds in m/s | each above 0; `relative_speed` 0 or larger |
| `SubgridDensityBoostFactor` | hydrogenDensityCm3 | n in hydrogen atoms for each cm^3; no unit for the result | 1 at and below the threshold `n*`, else `(n / n*)^slope`, with the set `density_boost` (default `bs09_boost`); continuous at `n*`, derivative not (seam) | density above 0, in hydrogen atoms for each cm^3 |
| `SubgridRotationLimitedAccretionFactor` | soundSpeed, rotationSpeed, viscosityParameter | speeds in one unit; no unit for the result | `min(1, (c_s / V_phi)^3 / C_visc)`; `C_visc` has no default (record `eagle_parameters` lists the values of three simulations) | each above 0 |
| `SubgridThermalFeedbackPowerErgS` | accretionRateMsunYr | Mdot in solar masses for each year; result in erg/s | `eps_f eps_r Mdot c^2` in erg/s, set `thermal_feedback` (default `bs09_feedback`); `Mdot` is the flow to the hole before the radiated part is taken off | rate 0 or larger, in solar masses for each year |

### Module `tde`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `TdeDebrisEnergySpread` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result in J/kg | `k G M R / r_t^2` in J/kg; it does not depend on the penetration factor | each above 0 |
| `TdeFallbackRateMsunYr` | timeYr, massMsun, starMassMsun, starRadiusRsun | time in years, star arguments as tidal_radius; result in solar masses for each year | the peak times `(t / t_fb)^(-n)`; 0 before `t_fb` | each above 0 |
| `TdeFallbackTimeYr` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result in Julian years | `2 pi G M / (2 d_eps)^(3/2)` in years | each above 0 |
| `TdeHillsMassMsun` | starMassMsun, starRadiusRsun | star mass in solar masses, radius in solar radii; result in solar masses | the black hole mass at which `r_t = x G M / c^2`, `x` = `hills_critical_radius_rg`, in solar masses; a Newtonian estimate with no spin | each above 0 |
| `TdePeakFallbackEddingtonRatio` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result has no unit | the peak over `L_Edd / (q c^2)` | each above 0 |
| `TdePeakFallbackRateMsunYr` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result in solar masses for each year | `(n - 1) w m / t_fb` in solar masses for each year | each above 0 |
| `TdePenetrationFactor` | massMsun, starMassMsun, starRadiusRsun, pericentreRadius | star arguments as tidal_radius; pericentre_radius in metres; result has no unit | `r_t / r_p`, `r_p` in metres; some papers (for example Lodato, King and Pringle 2009) use the inverse ratio | each above 0 |
| `TdeSuperEddingtonEndTimeYr` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result in years | `t_fb` times the ratio to the power `1/n`, in years | each above 0; ratio of the peak at least 1, else `OutOfRange(mass_msun)` |
| `TdeTidalRadius` | massMsun, starMassMsun, starRadiusRsun | masses in solar masses, radius in solar radii; result in metres | `R (eta^2 M / m)^(1/3)` in metres | each above 0 |
| `TdeTidalRadiusRg` | massMsun, starMassMsun, starRadiusRsun | as tidal_radius; result has no unit | `r_t c^2 / (G M)` | each above 0 |

### Module `binary`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `BinaryChirpMassMsun` | mass1Msun, mass2Msun | masses and result in solar masses | `(m1 m2)^(3/5) / (m1 + m2)^(1/5)` in solar masses; a detector measures this times `(1 + z)` | each mass above 0, else `OutOfRange` |
| `BinaryEccentricityEnhancement` | eccentricity | no unit | `F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2)`, the orbit average of the radiated power per power of the circular orbit with the same `a`; `da/dt = -(64/5) G^3 m1 m2 M F / (c^5 a^3)` | `0 <= e < 1`, else `OutOfRange(eccentricity)` |
| `BinaryMergerTimeYr` | mass1Msun, mass2Msun, semiMajorAxisPc, eccentricity | masses in solar masses, a in parsec; result in years | `T = T_c (1 + sum of three terms c e^n) (1 - e^2)^(7/2)` in years, `T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M)`; at `e = 0` it is `T_c` and does not use the set | masses and `a` above 0, `0 <= e < 1`; warning `outside_calibration` above `e = 0.99999` |
| `BinaryStellarHardeningTimeYr` | semiMajorAxisPc, stellarDensityMsunPc3, velocityDispersionKmS, hardeningRate | a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years | `a / abs(da/dt) = sigma / (G rho H a)` in years, `H` defined by `d(1/a)/dt = G rho H / sigma`, no default for `H` | each above 0 |

### Module `gw`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `GwBackgroundCharacteristicStrain` | frequencyHz, amplitude, referenceFrequencyHz, spectralExponent | frequencies in hertz; amplitude and result have no unit | `h_c = A (f / f_ref)^alpha` | frequencies and amplitude above 0, exponent any finite number |
| `GwGwFrequencyHz` | orbitalPeriodYr, redshift | period in years (frame of the source), result in hertz | `2 / (P (1 + z))` in hertz, the second harmonic; `P` in the frame of the source | period above 0, redshift at least 0 |
| `GwHellingsDowns` | separationRad | angle in radians; result has no unit | `1/2 - x/4 + (3/2) x ln(x)`, `x = sin^2(angle / 2)` | angle from 0 to pi |
| `GwStrainAmplitudeFaceOn` | chirpMassMsun, gwFrequencyHz, distanceMpc | chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit | `h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D)`, each polarisation of a circular binary seen face-on | each above 0 |

### Module `remnant`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `RemnantFinalMassFraction` | massRatio, spin1Parallel, spin2Parallel | dimensionless | `M_f / (m1 + m2) = 1 - E_rad / M`; here `at` has the denominator `(1 + q)^2` | as `final_spin_aligned` |
| `RemnantFinalSpin` | massRatio, spin1, spin2, tilt1Rad, tilt2Rad, deltaPhiRad | dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less) | the length of `chit + nu l L`, at most 1 | spins 0 to 1, tilts 0 to pi, `delta_phi_rad` any finite number |
| `RemnantFinalSpinAligned` | massRatio, spin1Parallel, spin2Parallel | dimensionless; negative is opposite to L | the final spin with a sign (negative: opposite to `L`); `at = (chi1 + q^2 chi2) / (1 + q^2)`; 1 with its sign when the formula gives a length above 1 | `q` in (0, 1], spins -1 to 1 |
| `RemnantQnmFrequencyHz` | modeKey, massFinalMsun, spinFinal | mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz | `f = F c^3 / (2 pi G M_f)` in hertz, `F = f1 + f2 (1 - j)^f3` | mass above 0, `0 <= spin_final < 1`; warning `outside_calibration` above 0.99 |
| `RemnantQnmQualityFactor` | modeKey, spinFinal | dimensionless | `Q = q1 + q2 (1 - j)^q3`; the damping time of the amplitude is `Q / (pi f)` | `0 <= spin_final < 1`; no `_with` form (no constant) |
| `RemnantRecoilSpeedKmS` | massRatio, spin1, spin2, tilt1Rad, tilt2Rad, deltaPhiRad, phaseRad | km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L) | the recoil speed in km/s; `phase_rad` is the angle `Theta` of the paper: it is not known for a real merger, so the user draws it (the paper takes it uniform from 0 to pi); pi/2 removes the part along `L` | as `final_spin`; `phase_rad` any finite number |

### Module `orbit`

| Method | Inputs | Units | Result | Range |
|---|---|---|---|---|
| `OrbitEccentricAnomalyRad` | meanAnomalyRad, eccentricity | radians | the solution `E` of `E - e sin E = m`; `E - m` is periodic in `m` | `m` finite, `0 <= e < 1` |
| `OrbitOrbitalPeriodYr` | massMsun, semiMajorAxisAu | mass in solar masses, a in au; result in Julian years | `2 pi sqrt(a^3 / (G M))` in years; `M` is the sum of both masses when the second body is not light | both above 0 |
| `OrbitRadialVelocityKmS` | massMsun, semiMajorAxisAu, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad | mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer | `dz/dt = K (cos(w + f) + e cos w)` in km/s, positive away from the observer; Newtonian, no light travel time | see the module text |
| `OrbitRelativisticRedshift` | massMsun, semiMajorAxisAu, eccentricity, eccentricAnomalyRad | mass in solar masses, a in au; result has no dimension | `(G M / c^2) (2/r - 1/(2a))`, no dimension, always positive; `c` times it is added to the radial velocity | as above, `E` finite |
| `OrbitRoemerDelayS` | semiMajorAxisAu, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad | a in au, angles in radians; result in seconds | `z / c` in seconds at emission; positive when the star is farther away than the hole | see the module text |
| `OrbitSchwarzschildPrecessionRad` | massMsun, semiMajorAxisAu, eccentricity | mass in solar masses, a in au; result in radians | `6 pi G M / (c^2 a (1 - e^2))` radians per orbit, first post-Newtonian order, no spin | mass, `a` above 0, `0 <= e < 1` |
| `OrbitShapiroDelayS` | massMsun, eccentricity, inclinationRad, pericentreRad, eccentricAnomalyRad | mass in solar masses, angles in radians; result in seconds | `-(2 G M / c^3) ln((r - z) / a)` in seconds, relative to a point with `r - z = a`; it can be negative; first order | `NotFinite` when `r - z` is 0 or less |
| `OrbitSkyOffsetEastArcsec` | semiMajorAxisArcsec, eccentricity, inclinationRad, nodeRad, pericentreRad, eccentricAnomalyRad | a and result in arcseconds, angles in radians | east offset (right ascension times cos(declination)), same arguments | same |
| `OrbitSkyOffsetNorthArcsec` | semiMajorAxisArcsec, eccentricity, inclinationRad, nodeRad, pericentreRad, eccentricAnomalyRad | a and result in arcseconds, angles in radians | north offset in arcseconds | `a` above 0, `0 <= e < 1`, `0 <= i <= pi`, other angles finite |
| `OrbitTrueAnomalyRad` | eccentricAnomalyRad, eccentricity | radians | `f`, in the same turn as `E` | `E` finite, `0 <= e < 1` |

## Batch calls

Each method returns a `double[]` in input order. Input arrays must have equal lengths.
Empty arrays return an empty result. A null array gives `ArgumentNullException`.
An invalid element throws `BlackholeException`; no partial result is returned.

| Method | Input arrays |
|---|---|
| `BatchHorizonRadiusRg` | spin |
| `BatchIscoRadiusRg` | spin |
| `BatchPhotonOrbitRadiusRg` | spin |
| `BatchIscoEfficiency` | spin |
| `BatchOrbitalFrequencyHz` | massMsun, spin, radiusRg, settings (optional) |
| `BatchGwFrequencyHz` | orbitalPeriodYr, redshift, settings (optional) |
| `BatchStrainAmplitudeFaceOn` | chirpMassMsun, gwFrequencyHz, distanceMpc, settings (optional) |

## Exact settings and validation

- `settings.WithFraction(key, numerator, denominator)`: returns a new settings object with an exact fraction; the original is unchanged.
- `settings.Fingerprint()`: returns the native 64-bit FNV-1a fingerprint of the settings YAML; this is not a security hash.
- `settings.Validate()`: checks the native settings ranges and throws `BlackholeException` for invalid settings.
## Release notes

- 0.1.0: first release of the C# assembly, with all functions of the C library in the plain form, the uncertain
  form and the propagate form, the settings functions, and `BlackholeException`.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## C number forms

- `rm_blackhole_accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_flux_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_flux_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_toomre_q_gas_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_toomre_q_gas_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_radius_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_radius_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_radius_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_binary_chirp_mass_msun_f32`: the forms of this language come with its own task
- `rm_blackhole_binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
- `rm_blackhole_binary_chirp_mass_msun_i64`: the forms of this language come with its own task
- `rm_blackhole_binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
- `rm_blackhole_binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
- `rm_blackhole_binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_with_f32`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_binary_merger_time_yr_with_i64`: the forms of this language come with its own task
- `rm_blackhole_binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_gw_gw_frequency_hz_f32`: the forms of this language come with its own task
- `rm_blackhole_gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
- `rm_blackhole_gw_gw_frequency_hz_i64`: the forms of this language come with its own task
- `rm_blackhole_gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
- `rm_blackhole_gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
- `rm_blackhole_gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
- `rm_blackhole_gw_background_characteristic_strain_f32`: the forms of this language come with its own task
- `rm_blackhole_gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
- `rm_blackhole_gw_background_characteristic_strain_i64`: the forms of this language come with its own task
- `rm_blackhole_gw_hellings_downs_f32`: the forms of this language come with its own task
- `rm_blackhole_gw_hellings_downs_ratio`: the forms of this language come with its own task
- `rm_blackhole_gw_hellings_downs_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_radius_rg_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_radius_rg_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_efficiency_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_efficiency_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_isco_efficiency_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
- `rm_blackhole_kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
- `rm_blackhole_kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
- `rm_blackhole_kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_orbital_period_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_orbital_period_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_relativistic_redshift_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_relativistic_redshift_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_roemer_delay_s_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_roemer_delay_s_i64`: the forms of this language come with its own task
- `rm_blackhole_orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
- `rm_blackhole_orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_with_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_spin_with_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
- `rm_blackhole_remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_rg_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_tidal_radius_rg_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_penetration_factor_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_penetration_factor_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_penetration_factor_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_hills_mass_msun_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_hills_mass_msun_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_hills_mass_msun_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_debris_energy_spread_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_debris_energy_spread_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_debris_energy_spread_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_time_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_time_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_time_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
- `rm_blackhole_tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
- `rm_blackhole_tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
- `rm_blackhole_tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
- `rm_blackhole_winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
- `rm_blackhole_winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
