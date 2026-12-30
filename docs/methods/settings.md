# Methods of the module `settings`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u` or `_propagate` give the same value as the plain function and have no section of their own. Register: `docs/bibliography/functions.toml`.

## Constants::by_key

What it calculates: The named set of constants of a key.
Equation: (no equation)
Steps in the code: Compares the key with the key of the one set (`codata2022_iau2015`) and returns a copy of it; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## Constants::solar_mass

What it calculates: The solar mass in kilograms from the two constants of the set.
Equation: M_sun = GM_sun / G; sd = sqrt((sd_GM / G)^2 + (M_sun sd_G / G)^2). GM_sun: m^3/s^2, G: m^3/(kg s^2), result: kg.
Steps in the code: Divides `solar_mass_parameter` by `gravitational_constant`; adds the two independent parts of the standard deviation in quadrature (first order).
Range and errors: No argument; no error.
Source or derivation: The definition GM_sun = G M_sun gives the value; the first-order sum for independent inputs gives the standard deviation.

## DensityBoost::by_key

What it calculates: The named calibration set of the density boost of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `bs09_boost`, `dubois12_boost` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## ThermalFeedback::by_key

What it calculates: The named calibration set of the thermal feedback of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `bs09_feedback`, `sdh05_feedback` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## EccentricMergerTime::by_key

What it calculates: The named calibration set of the eccentric merger time of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `mandel21_merger_time_fit` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## RemnantSpin::by_key

What it calculates: The named calibration set of the remnant spin of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `barausse09_spin_aligned` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## RadiatedEnergy::by_key

What it calculates: The named calibration set of the radiated energy of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `bmr12_radiated_energy_equal_mass` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## Recoil::by_key

What it calculates: The named calibration set of the recoil of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `gerosa_kesden16_kick` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## QuasinormalMode::by_key

What it calculates: The named quasinormal mode of a key.
Equation: (no equation)
Steps in the code: Matches the key against the keys `berti06_l2_m2_n0`, `berti06_l2_m2_n1`, `berti06_l2_m2_n2`, `berti06_l2_m1_n0`, `berti06_l2_m0_n0`, `berti06_l3_m3_n0`, `berti06_l4_m4_n0` and returns a copy of the constant set; else None.
Range and errors: Errors: none; None for an unknown key.
Source or derivation: The behaviour of the code; no source applies.

## Settings::info

What it calculates: The table that describes each setting.
Equation: (no equation)
Steps in the code: Returns a reference to the static table INFO, in the order of `spec/settings.tsv`.
Range and errors: No error.
Source or derivation: The behaviour of the code; no source applies.

## Settings::get

What it calculates: The value or standard deviation of one setting by key.
Equation: (no equation)
Steps in the code: Resolves the key to a slot; for a key with `_sd` returns the standard deviation as an exact number; a set field gives None.
Range and errors: None for an unknown key or a set field.
Source or derivation: The behaviour of the code; no source applies.

## Settings::set

What it calculates: Sets the value and standard deviation of one setting by key.
Equation: (no equation)
Steps in the code: Resolves the key; for a value checks the range and the standard deviation of the slot and stores the pair; for a key with `_sd` stores only the standard deviation.
Range and errors: Errors: ConfigError UnknownKey, OutOfRange, NegativeStdDev (line 0). The setting does not change on error.
Source or derivation: The behaviour of the code; no source applies.

## Settings::set_fraction

What it calculates: Sets a setting to the exact fraction num/den.
Equation: value = num / den, standard deviation 0.
Steps in the code: Gets the value from `exact::fraction`; calls `Settings::set` with an exact number.
Range and errors: Errors: BadNumber when the fraction is refused; else as Settings::set.
Source or derivation: The behaviour of the code; no source applies.

## Settings::set_named

What it calculates: Selects a named calibration set for a set field.
Equation: (no equation)
Steps in the code: Resolves the key to a set slot and calls its select function with the set key.
Range and errors: Errors: UnknownKey (not a set field), UnknownSet (not a set of that field).
Source or derivation: The behaviour of the code; no source applies.

## Settings::validate

What it calculates: Checks every setting.
Equation: (no equation)
Steps in the code: For each slot: the value must pass the range function of the slot, and the standard deviation must be finite and 0 or larger.
Range and errors: Errors: OutOfRange, NegativeStdDev (line 0).
Source or derivation: The behaviour of the code; no source applies.

## named_set_value

What it calculates: One coefficient of a named set of any kind.
Equation: (no equation)
Steps in the code: Copies the default settings; puts the named set in its field (the first by_key that knows the key); reads the coefficient by key under that field.
Range and errors: None for an unknown set key or coefficient.
Source or derivation: The behaviour of the code; no source applies.
