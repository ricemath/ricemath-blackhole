<!-- user-page -->
# ricemath-blackhole for COBOL

**Languages:** [Rust](https://github.com/ricemath/ricemath-blackhole/blob/main/README.md) | [Go](https://github.com/ricemath/ricemath-blackhole/blob/main/go/README.md) | [Python](https://github.com/ricemath/ricemath-blackhole/blob/main/python/README.md) | [JavaScript and TypeScript](https://github.com/ricemath/ricemath-blackhole/blob/main/wasm/js/README.md) | [C](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/c-api.md) | [R](https://github.com/ricemath/ricemath-blackhole/blob/main/r/README.md) | [Perl](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/perl.md) | [Java](https://github.com/ricemath/ricemath-blackhole/blob/main/java/README.md) | [Ada](https://github.com/ricemath/ricemath-blackhole/blob/main/ada/README.md) | [Kotlin](https://github.com/ricemath/ricemath-blackhole/blob/main/kotlin/README.md) | [Fortran](https://github.com/ricemath/ricemath-blackhole/blob/main/fortran/README.md) | [COBOL](https://github.com/ricemath/ricemath-blackhole/blob/main/cobol/README.md) | [MATLAB and Octave](https://github.com/ricemath/ricemath-blackhole/blob/main/matlab/README.md) | [C# and .NET](https://github.com/ricemath/ricemath-blackhole/blob/main/csharp/README.md) | [Excel](https://github.com/ricemath/ricemath-blackhole/blob/main/docs/excel.md) | [PHP](https://github.com/ricemath/ricemath-blackhole/blob/main/php/README.md) | [Swift](https://github.com/ricemath/ricemath-blackhole/blob/main/swift/README.md) | [Visual Basic](https://github.com/ricemath/ricemath-blackhole/blob/main/vb/README.md)

Formulas of black hole astrophysics for COBOL programs: Kerr orbits, accretion, winds, sub-grid models, tidal
disruption, binaries, gravitational waves, remnants and orbits. Each constant of a paper is a setting that you
can change. Each function can also give a result with an uncertainty. A COBOL call gives the same bits as the
Rust call, because the program calls the C library of ricemath-blackhole.

## Install

You need GnuCOBOL 3 (`cobc`), a C compiler and Rust. Work in the source folder of the library.

1. Build the C library: `cargo build --release -p ricemath-blackhole-capi`.
2. Compile the C parts: `cc -c -o rmbshim.o cobol/generated/rmbshim.c` and `cc -c -o rmbenv.o cobol/src/rmbenv.c`.
3. Compile your program with the dispatcher, the settings reader and the static library:

```sh
cobc -x -free -fstatic-call -Wall -I cobol/copy -o myprog myprog.cob cobol/generated/RMBDISP.cob \
    cobol/src/RMBENV.cob cobol/src/RMBNUM.cob rmbshim.o rmbenv.o \
    target/release/libricemath_blackhole_capi.a -ldl -lpthread -lm
```

## Use

A program can call each C function directly: `CALL "rm_blackhole_kerr_isco_radius_rg" USING BY VALUE spin
BY REFERENCE result detail RETURNING status`. A number that is passed by value is a `COMP-2` item. The easier way is
the program `RMBDISP`. Copy `RMBCALL`, set the name of the function, the form and the inputs, and call it.

| Form | Number | Call of the C library |
|---|---|---|
| plain | 1 | `rm_blackhole_<name>` |
| with settings | 2 | `rm_blackhole_<name>_with` |
| uncertain | 3 | `rm_blackhole_<name>_u` (through a small C shim, because COBOL cannot pass a struct by value) |
| propagate | 4 | `rm_blackhole_<name>_propagate` |

The inputs are `RMB-X(1)` to `RMB-X(8)` and the standard deviations are `RMB-SD(1)` to `RMB-SD(8)`. A function with a
mode key (the quasinormal functions) also takes `RMB-MODE-KEY` and `RMB-MODE-LEN`. The result of form 1 and 2 is
`RMB-OUT-VALUE`. The result of form 3 and 4 is `RMB-U-VALUE`, `RMB-U-STD-DEV` and the warning.

Example (`cobol/examples/EXAMPLE.cob`):

```cobol
    CALL "rm_blackhole_settings_default" USING BY REFERENCE RMB-SETTINGS BY REFERENCE RMB-DETAIL
        RETURNING RMB-STATUS
    MOVE "kerr_isco_radius_rg" TO RMB-FN-NAME
    MOVE 0.5 TO RMB-X(1)
    MOVE 0.01 TO RMB-SD(1)
    MOVE 1 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    MOVE RMB-OUT-VALUE TO WS-SHOW
    DISPLAY "isco radius (rg): " WS-SHOW " status " RMB-STATUS
```

The full program also shows the form 3 and an error. Its output is:

<!-- example-output -->
```text
isco radius (rg):  4.233002 status +0000000000
std dev:  0.039147
status +0000000010 argument spin
```

## Errors

A call gives a status as its result. The status 0 is success. A status of 10 or more is the error kind, for example
`RM-BLACKHOLE-ERROR-OUT-OF-RANGE` (10) and `RM-BLACKHOLE-ERROR-NOT-FINITE` (11); the copybook `RMBCONST` has all the
names. The group `RMB-DETAIL` gives the name of the wrong argument (`RMB-D-ARG-PTR` and `RMB-D-ARG-LEN`) and the reason.
The program does not stop. A name that `RMBDISP` does not know gives the status 1001, and a form that the function
does not have gives 1000.

## Uncertainty

Give the standard deviation of each input in `RMB-SD` and use the form 3. The result has the value, the standard
deviation and a warning kind (`RM-BLACKHOLE-WARNING-NEAR-LIMIT` or `RM-BLACKHOLE-WARNING-OUTSIDE-CALIBRATION`, with the
name of the input). A standard deviation that is negative, infinite or not a number is an error
(`RM-BLACKHOLE-UNCERTAIN-BAD-STD-DEV`). Form 4 also takes a correlation matrix in `RMB-CORR` (row by row,
`RMB-CORR-GIVEN` = 1); with `RMB-CORR-GIVEN` = 0 the inputs are independent. A matrix that is not valid is the error
`RM-BLACKHOLE-UNCERTAIN-BAD-CORRELATION`. The gradient is in `RMB-GRAD`. The rules are in `spec/uncertainty.md`.

## Settings

A function that uses a constant of a paper has the form 2 with a settings block. `RMB-SETTINGS` holds the block
(the C library gives its size with `rm_blackhole_settings_size`; the copybook keeps 4096 bytes).

- Defaults: `CALL "rm_blackhole_settings_default"`.
- Set one value: `rm_blackhole_settings_set`, `rm_blackhole_settings_set_fraction`, `rm_blackhole_settings_set_named`.
- Read one value: `rm_blackhole_settings_get`.
- From a file: read the text of the YAML file in your program and call `rm_blackhole_settings_apply_yaml`.
- From the variables: `CALL "RMBENV" USING RMB-SETTINGS applied status` applies each `RICEMATH_BLACKHOLE_*` variable.
- Write as YAML: `rm_blackhole_settings_yaml` (the size that is needed is given if the buffer is too small).
- Describe: `rm_blackhole_settings_info_count` and `rm_blackhole_settings_info` (key, unit, citation, text).
- Check: `rm_blackhole_settings_validate` and `rm_blackhole_settings_fingerprint`.
- Apply the text of a variable list: `rm_blackhole_settings_apply_env_text` and `rm_blackhole_settings_apply_env_var`.

The C library parses all text. The keys are in `docs/pages/settings.md`.
`RMBNUM` reads a number from text into a `COMP-2` item.

## Functions

Each name is the module and the function. All inputs are `COMP-2` items. An input with no unit in its name is in SI units
or has no dimension.

<!-- functions:start -->
### Module `kerr`

- `kerr_gravitational_radius` (mass_msun): `G M / c^2` in metres. Range: mass above 0. Units: mass in solar masses; result in metres. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `kerr_horizon_radius_rg` (spin): `1 + sqrt((1 - a)(1 + a))`. Range: spin -1 to 1. Units: spin has no unit; result in G M / c^2. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `kerr_isco_radius_rg` (spin): innermost stable circular orbit. Range: spin -1 to 1. Units: spin has no unit; result in G M / c^2. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `kerr_photon_orbit_radius_rg` (spin): circular photon orbit. Range: spin -1 to 1. Units: spin has no unit; result in G M / c^2. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `kerr_orbit_specific_energy` (spin, radius_rg): energy per unit of rest-mass energy (above 1 is unbound). Range: radius above the photon orbit. Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `kerr_isco_efficiency` (spin): radiative efficiency of a thin disc to the ISCO; photons that the hole captures are not included. Range: spin -1 to 1. Units: spin has no unit; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `kerr_orbital_frequency_hz` (mass_msun, spin, radius_rg): frequency for a distant observer, in hertz. Range: radius above the photon orbit. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `kerr_radial_epicyclic_frequency_hz` (mass_msun, spin, radius_rg): radial epicyclic frequency; 0 at the ISCO. Range: radius at or above the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `kerr_vertical_epicyclic_frequency_hz` (mass_msun, spin, radius_rg): vertical epicyclic frequency. Range: radius above the photon orbit. Units: mass in solar masses; radius in G M / c^2; result in hertz. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `kerr_spin_from_isco_efficiency` (efficiency): inverse of `isco_efficiency`, closed form. Range: `1 - sqrt(25/27)` to `1 - sqrt(1/3)`. Units: efficiency has no unit; result is the spin. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.

### Module `accretion`

- `accretion_eddington_luminosity_erg_s` (mass_msun): `4 pi G M m_p c mu_e / sigma_T` in erg/s. Range: mass above 0. Units: mass in solar masses; result in erg/s. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_eddington_accretion_rate_msun_yr` (mass_msun): Eddington luminosity over `eddington_rate_efficiency c^2`. Range: mass above 0. Units: mass in solar masses; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_thin_disc_flux` (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg): energy flux of one face of a steady Newtonian thin disc, W/m^2; 0 at the inner radius; no relativistic correction. Range: rate 0 or more, inner radius 1 or more, radius at least the inner radius. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_thin_disc_temperature` (mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg): effective temperature in K, no colour correction; derivative not finite at the inner radius and at a rate of 0. Range: as the flux. Units: as thin_disc_flux; result in K. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_disc_viscous_time_yr` (mass_msun, radius_rg, viscosity_alpha, aspect_ratio): `1 / (alpha (H/R)^2 Omega)` in years; aspect ratio 1 is the thermal time; both 1 is the dynamical time. Range: alpha and aspect ratio above 0, at most 1. Units: mass in solar masses; radius in G M / c^2; result in Julian years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_toomre_q_gas` (sound_speed, epicyclic_frequency, surface_density): `c_s kappa / (pi G Sigma)`; 1 is the limit for ring-shaped disturbances. Range: each above 0. Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_bondi_radius` (mass_msun, sound_speed): `bondi_radius_factor G M / c_s^2` in metres; uses the sound speed that the caller gives. Range: both above 0. Units: mass in solar masses; sound speed in m/s; result in metres. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_bondi_eigenvalue` (adiabatic_index): factor lambda of the largest steady spherical inflow. Range: 1 to 5/3. Units: no unit. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `accretion_bondi_accretion_rate_msun_yr` (mass_msun, density, sound_speed, adiabatic_index): `4 pi lambda (G M)^2 rho / c_s^3`, values far from the hole. Range: as above. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `accretion_bondi_hoyle_lyttleton_rate_msun_yr` (mass_msun, density, sound_speed, relative_speed): `bondi_hoyle_factor pi (G M)^2 rho / (c_s^2 + v^2)^(3/2)`; an interpolation with no eigenvalue. Range: speed 0 or more. Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Module `winds`

- `winds_momentum_driven_critical_mass_msun` (velocity_dispersion_km_s, gas_fraction):. Range: see the page of the function. Units: sigma in km/s; result in solar masses. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `winds_energy_driven_shell_speed_km_s` (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio):. Range: see the page of the function. Units: sigma in km/s; result in km/s. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `winds_energy_driven_outflow_speed_km_s` (velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index):. Range: see the page of the function. Units: sigma in km/s; result in km/s. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Module `subgrid`

- `subgrid_capped_bondi_rate_msun_yr` (mass_msun, density, sound_speed, relative_speed, boost_factor):. Range: see the page of the function. Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `subgrid_rotation_limited_accretion_factor` (sound_speed, rotation_speed, viscosity_parameter):. Range: see the page of the function. Units: speeds in one unit; no unit for the result. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `subgrid_density_boost_factor` (hydrogen_density_cm3):. Range: see the page of the function. Units: n in hydrogen atoms for each cm^3; no unit for the result. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `subgrid_thermal_feedback_power_erg_s` (accretion_rate_msun_yr):. Range: see the page of the function. Units: Mdot in solar masses for each year; result in erg/s. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `subgrid_black_hole_growth_rate_msun_yr` (accretion_rate_msun_yr):. Range: see the page of the function. Units: solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Module `tde`

- `tde_tidal_radius` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: masses in solar masses, radius in solar radii; result in metres. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_tidal_radius_rg` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_penetration_factor` (mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius):. Range: see the page of the function. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_hills_mass_msun` (star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: star mass in solar masses, radius in solar radii; result in solar masses. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_debris_energy_spread` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result in J/kg. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_fallback_time_yr` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result in Julian years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_peak_fallback_rate_msun_yr` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_fallback_rate_msun_yr` (time_yr, mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_peak_fallback_eddington_ratio` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `tde_super_eddington_end_time_yr` (mass_msun, star_mass_msun, star_radius_rsun):. Range: see the page of the function. Units: as tidal_radius; result in years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Module `binary`

- `binary_chirp_mass_msun` (mass1_msun, mass2_msun):. Range: see the page of the function. Units: masses and result in solar masses. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `binary_eccentricity_enhancement` (eccentricity):. Range: see the page of the function. Units: no unit. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `binary_merger_time_yr` (mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity):. Range: see the page of the function. Units: masses in solar masses, a in parsec; result in years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `binary_stellar_hardening_time_yr` (semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate):. Range: see the page of the function. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Module `gw`

- `gw_gw_frequency_hz` (orbital_period_yr, redshift):. Range: see the page of the function. Units: period in years (frame of the source), result in hertz. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `gw_strain_amplitude_face_on` (chirp_mass_msun, gw_frequency_hz, distance_mpc):. Range: see the page of the function. Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `gw_background_characteristic_strain` (frequency_hz, amplitude, reference_frequency_hz, spectral_exponent):. Range: see the page of the function. Units: frequencies in hertz; amplitude and result have no unit. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `gw_hellings_downs` (separation_rad):. Range: see the page of the function. Units: angle in radians; result has no unit. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.

### Module `remnant`

- `remnant_final_spin_aligned` (mass_ratio, spin1_parallel, spin2_parallel):. Range: see the page of the function. Units: dimensionless; negative is opposite to L. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `remnant_final_spin` (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad):. Range: see the page of the function. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `remnant_final_mass_fraction` (mass_ratio, spin1_parallel, spin2_parallel):. Range: see the page of the function. Units: dimensionless. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `remnant_recoil_speed_km_s` (mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad):. Range: see the page of the function. Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `remnant_qnm_frequency_hz` (mode_key, mass_final_msun, spin_final):. Range: see the page of the function. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `remnant_qnm_quality_factor` (mode_key, spin_final):. Range: see the page of the function. Units: dimensionless. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.

### Module `orbit`

- `orbit_orbital_period_yr` (mass_msun, semi_major_axis_au):. Range: see the page of the function. Units: mass in solar masses, a in au; result in Julian years. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `orbit_eccentric_anomaly_rad` (mean_anomaly_rad, eccentricity):. Range: see the page of the function. Units: radians. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `orbit_true_anomaly_rad` (eccentric_anomaly_rad, eccentricity):. Range: see the page of the function. Units: radians. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `orbit_sky_offset_north_arcsec` (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad):. Range: see the page of the function. Units: a and result in arcseconds, angles in radians. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `orbit_sky_offset_east_arcsec` (semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad):. Range: see the page of the function. Units: a and result in arcseconds, angles in radians. Result: a number (an error status when the input is wrong). Forms: plain, u, propagate.
- `orbit_radial_velocity_km_s` (mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad):. Range: see the page of the function. Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `orbit_schwarzschild_precession_rad` (mass_msun, semi_major_axis_au, eccentricity):. Range: see the page of the function. Units: mass in solar masses, a in au; result in radians. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `orbit_relativistic_redshift` (mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad):. Range: see the page of the function. Units: mass in solar masses, a in au; result has no dimension. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `orbit_roemer_delay_s` (semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad):. Range: see the page of the function. Units: a in au, angles in radians; result in seconds. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.
- `orbit_shapiro_delay_s` (mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad):. Range: see the page of the function. Units: mass in solar masses, angles in radians; result in seconds. Result: a number (an error status when the input is wrong). Forms: plain, with, u, propagate.

### Batch calls

- `batch_horizon_radius_rg`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_isco_radius_rg`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_photon_orbit_radius_rg`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_isco_efficiency`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_orbital_frequency_hz`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_gw_frequency_hz`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).
- `batch_strain_amplitude_face_on`: the same formula for up to 16 numbers in one call (form numbers 1 and 2).

<!-- functions:end -->

## Release notes

- 0.1.0 (not released): first version of the COBOL package. It has the 9 modules, the forms with settings,
  the uncertain forms, the settings calls, and the tests.

---
**[justanyone.com](https://justanyone.com)** is the home page of Kevin J. Rice, who makes this library.

Copyright (c) 2026 Kevin J. Rice. Licensed under the [MIT licence](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-MIT) or the [Apache Licence 2.0](https://github.com/ricemath/ricemath-blackhole/blob/main/LICENSE-APACHE), at your option.

<!-- user-page -->

## C number forms

Not available: `rm_blackhole_accretion_eddington_luminosity_erg_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_eddington_luminosity_erg_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_eddington_luminosity_erg_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_eddington_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_flux_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_flux_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_flux_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_temperature_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_temperature_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_thin_disc_temperature_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_disc_viscous_time_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_disc_viscous_time_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_disc_viscous_time_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_toomre_q_gas_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_toomre_q_gas_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_toomre_q_gas_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_radius_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_radius_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_radius_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_eigenvalue_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_eigenvalue_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_eigenvalue_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_accretion_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_chirp_mass_msun_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_chirp_mass_msun_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_chirp_mass_msun_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_eccentricity_enhancement_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_eccentricity_enhancement_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_eccentricity_enhancement_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_merger_time_yr_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_stellar_hardening_time_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_stellar_hardening_time_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_binary_stellar_hardening_time_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_gw_frequency_hz_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_gw_frequency_hz_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_gw_frequency_hz_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_strain_amplitude_face_on_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_strain_amplitude_face_on_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_strain_amplitude_face_on_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_background_characteristic_strain_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_background_characteristic_strain_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_background_characteristic_strain_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_hellings_downs_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_hellings_downs_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_gw_hellings_downs_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_gravitational_radius_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_horizon_radius_rg_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_horizon_radius_rg_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_horizon_radius_rg_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_radius_rg_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_radius_rg_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_radius_rg_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_photon_orbit_radius_rg_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_photon_orbit_radius_rg_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_photon_orbit_radius_rg_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbit_specific_energy_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbit_specific_energy_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbit_specific_energy_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_efficiency_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_efficiency_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_isco_efficiency_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_orbital_frequency_hz_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_radial_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_spin_from_isco_efficiency_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_spin_from_isco_efficiency_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_kerr_spin_from_isco_efficiency_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_orbital_period_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_orbital_period_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_orbital_period_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_eccentric_anomaly_rad_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_eccentric_anomaly_rad_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_eccentric_anomaly_rad_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_true_anomaly_rad_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_true_anomaly_rad_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_true_anomaly_rad_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_north_arcsec_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_north_arcsec_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_north_arcsec_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_east_arcsec_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_east_arcsec_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_sky_offset_east_arcsec_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_radial_velocity_km_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_radial_velocity_km_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_radial_velocity_km_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_schwarzschild_precession_rad_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_schwarzschild_precession_rad_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_schwarzschild_precession_rad_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_relativistic_redshift_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_relativistic_redshift_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_relativistic_redshift_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_roemer_delay_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_roemer_delay_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_roemer_delay_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_shapiro_delay_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_shapiro_delay_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_orbit_shapiro_delay_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_aligned_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_spin_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_final_mass_fraction_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_recoil_speed_km_s_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_frequency_hz_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_quality_factor_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_quality_factor_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_remnant_qnm_quality_factor_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_rotation_limited_accretion_factor_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_rotation_limited_accretion_factor_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_rotation_limited_accretion_factor_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_density_boost_factor_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_thermal_feedback_power_erg_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_thermal_feedback_power_erg_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_thermal_feedback_power_erg_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_rg_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_rg_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_tidal_radius_rg_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_penetration_factor_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_penetration_factor_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_penetration_factor_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_hills_mass_msun_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_hills_mass_msun_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_hills_mass_msun_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_debris_energy_spread_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_debris_energy_spread_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_debris_energy_spread_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_time_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_time_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_time_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_with_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_with_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_fallback_rate_msun_yr_with_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_eddington_ratio_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_eddington_ratio_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_peak_fallback_eddington_ratio_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_super_eddington_end_time_yr_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_super_eddington_end_time_yr_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_tde_super_eddington_end_time_yr_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_momentum_driven_critical_mass_msun_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_momentum_driven_critical_mass_msun_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_momentum_driven_critical_mass_msun_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_shell_speed_km_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_shell_speed_km_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_shell_speed_km_s_i64`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_outflow_speed_km_s_f32`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_outflow_speed_km_s_ratio`: the forms of this language come with its own task
Not available: `rm_blackhole_winds_energy_driven_outflow_speed_km_s_i64`: the forms of this language come with its own task
