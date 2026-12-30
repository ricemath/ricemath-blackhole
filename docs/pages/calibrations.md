# Calibration sets

Rule: a set is shipped only when the task that adds it has read its source and its reading equals the planner
record. Each coefficient has a line in `spec/calibrations/shipped.tsv` and a citation.

The module `kerr` ships no calibration set: its functions are exact formulas. The module `accretion` ships none either.

## Module `subgrid`: two kinds of set

The scatter of each set is 0, and the sources give no valid range (the limits are infinite). The standard deviation
of each coefficient is 0: the sources print a value for each parameter and no uncertainty. The default of each field is a
choice of the library; change it with `Settings::set_named`.

### Kind `DensityBoost` (field `density_boost`, default `bs09_boost`)

`threshold_density_cm3` (hydrogen atoms for each cm^3, above 0) and `slope` (0 or larger).

| Key | Paper | Values | Sample |
|---|---|---|---|
| `bs09_boost` | Booth and Schaye 2009, arXiv:0904.2572, Eq. 4 and Section 2.2 | 0.1 cm^-3; exponent beta = 2 (the fiducial value) | cosmological simulations of black hole growth; the paper also runs other values of beta |
| `dubois12_boost` | Dubois et al. 2012, arXiv:1108.0110, Section 2.1.2 | 0.1 H cm^-3; exponent 2 | galaxy simulations; the paper points to Booth and Schaye 2009 for the form |

The two sets print the same numbers; each is a set of its own because each simulation has its own citation.
The efficiency of 0.1 that the record `dubois12_boost` names is not part of this kind.

### Kind `ThermalFeedback` (field `thermal_feedback`, default `bs09_feedback`)

`radiative_efficiency` (eps_r, above 0 and below 1) and `coupling_efficiency` (eps_f, above 0 and at most 1).

| Key | Paper | Values | Sample |
|---|---|---|---|
| `bs09_feedback` | Booth and Schaye 2009, arXiv:0904.2572, Eq. 6 and Table 1 | eps_r = 0.1; eps_f = 0.15 | tuned there to the black hole mass of halos at redshift 0 |
| `sdh05_feedback` | Springel, Di Matteo and Hernquist 2005, arXiv:astro-ph/0411108, Eq. 34 and text | eps_r = 0.1; eps_f about 0.05 (the paper writes "characteristically ~ 0.05") | galaxy merger simulations; the seed mass of that record is not part of this kind |

Functions that are not named sets: the forms of `kp15_momentum_shell`, `kp15_outflow_velocity`,
`zk12_energy_shell_speed`, `bs09_accretion` and `eagle_accretion` are in `docs/pages/functions.md`.

The module `tde` ships no named set. Its functions use the forms of the records `stone_metzger16_tidal_radius`,
`gezari21_tidal_radius_eta`, `stone_metzger16_hills_mass`, `stone13_energy_spread_frozen_tidal`,
`stone_metzger16_energy_spread` and `lodato09_fallback_rate` with settings (`docs/pages/settings.md`). The rounded forms of
`stone_metzger16_fallback_time`, `stone_metzger16_peak_fallback_eddington` and `stone_metzger16_eddington_duration` are used
only to compare: the tests accept 3 % and 5 % (the first record states a prefactor accuracy of about a factor of 2).
Valid range: order-of-magnitude estimates for a star disrupted on a parabolic orbit by a non-spinning black hole.

## Module `binary`: one kind of set, `EccentricMergerTime`

The set `mandel21_merger_time_fit` follows Mandel 2021 (RNAAS, arXiv:2110.09254 v3), Eq. 5: the factor
`1 + 0.27 e^10 + 0.33 e^20 + 0.2 e^1000` of the circular merger time `T_c`, with `(1 - e^2)^(7/2)`. The paper gives
the fit for two point masses at 0PN (the formula of Peters 1964) and states that it is accurate to within 3 % of the
integral of its Eq. 1 for initial eccentricities from 0 to 0.99999; the set has `valid_min.eccentricity` 0 and
`valid_max.eccentricity` 0.99999. The paper gives no scatter, so the `scatter` is 0, and no standard deviation for a
coefficient (each is 0). Above the range the functions return the value with the warning `outside_calibration`. The
default of the field `eccentric_merger_time` is a choice of the library and no judgment about papers; change it with
`Settings::set_named`. The two related records `mandel21_circular_merger_time` (`e = 0`) and `mandel21_high_e_limit`
are not sets: the first is the `T_c` of the function and the second is not built.

## Module `remnant`: four kinds of sets

Each set holds the numbers of one paper. No record gives an intrinsic scatter, so `scatter` is 0 for each set. The
default of each field is a choice of the library and no judgment about papers; change it with `Settings::set_named`.

- `RemnantSpin`, set `barausse09_spin_aligned` (field `remnant_spin`): Barausse & Rezzolla 2009 (ApJL,
  arXiv:0904.2577), Eqs. 1-3: `s4 = -0.1229`, `s5 = 0.4537`, `t0 = -2.8904`, `t2 = -3.5171`, `t3 = 2.5763` with the
  standard deviations the paper prints. The paper gives a residual of at most 0.0085 for aligned spins. `final_spin`
  uses the same coefficients in the form of Gerosa & Kesden 2016.
- `RadiatedEnergy`, set `bmr12_radiated_energy_equal_mass` (field `radiated_energy`): Barausse, Morozova & Rezzolla
  2012 (ApJ, arXiv:1206.3803), Eq. 12: `p0 = 0.04827 (0.00039)`, `p1 = 0.01707 (0.00032)`, fitted for equal masses
  with aligned spins; `final_mass_fraction` uses them in the general form of their Eq. 18.
- `Recoil`, set `gerosa_kesden16_kick` (field `recoil`): Gerosa & Kesden 2016 (Phys. Rev. D, arXiv:1605.01067),
  Eqs. 44-47: ten coefficients with no standard deviation; the paper states separations of about 10 M or less.
- `QuasinormalMode` (field `quasinormal_mode`): Berti, Cardoso & Will 2006 (Phys. Rev. D 73, 064030,
  arXiv:gr-qc/0512160), Tables VIII to X. Each row is a set, valid for `0 <= j <= 0.99` (`valid_min.spin_final`,
  `valid_max.spin_final`); above the range the functions give the value with the warning `outside_calibration`. The
  largest fit error of each row (frequency, quality factor) is: `berti06_l2_m2_n0` 1.85 %, 0.88 %;
  `berti06_l2_m2_n1` 1.56 %, 1.69 %; `berti06_l2_m2_n2` 1.91 %, 2.52 %; `berti06_l2_m1_n0` 2.03 %, 3.65 %;
  `berti06_l2_m0_n0` 1.04 %, 2.63 %; `berti06_l3_m3_n0` 1.36 %, 0.42 %; `berti06_l4_m4_n0` 1.83 %, 0.37 %.
  The other rows of the tables are not built.

The calibration sets are the same in the COBOL package: it reads them through the settings calls of the C library (`rm_blackhole_settings_set_named`).

## Excel (Office.js)

The Excel functions use the calibration sets through the settings text (`blackhole:` with a `calibrations` entry), in the same way as the other languages. See `excel/README.md`.

The C# assembly in `csharp/` uses the same calibration sets; a remnant function takes the key of the mode as a text (see `csharp/README.md`).

The Fortran module `ricemath_blackhole` in `fortran/` has the same functions, settings and errors. See `fortran/README.md`.

## Perl

In the Perl package, a function of the set `remnant` takes the key of a calibration set as its first argument,
for example `berti06_l2_m2_n0`. See `perl/README.md`.

## MATLAB and GNU Octave

The functions of `ricemath.blackhole` that use a calibration set take it through the settings of the call (`opts.settings`); see `matlab/README.md`.

## Excel

In the Excel add-in `excel-xll/` a calibration set is chosen with the key in `settings` (YAML text), or with the argument `mode_key` where the function has one. See `excel-xll/README.md`.

## Java form

In Java, a function that takes a mode of a calibration set has the key of the set as its first argument (a `String`, for example `berti06_l2_m2_n0`).

## Ada form

In Ada, a function that takes a mode of a calibration set has the key of the set as its first argument (a `String`, for example `berti06_l2_m2_n0`).

## Go

In the Go package, `QnmFrequencyHz` and `QnmQualityFactor` take the key of a calibration set as their first argument, as in the other languages. See `go/README.md`.
