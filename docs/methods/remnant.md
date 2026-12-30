# Methods of the module `remnant`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## final_spin_aligned

What it calculates: The final spin of an aligned-spin merger.
Equation: a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2).
Steps in the code: Checks the range; reads the coefficients of the setting remnant_spin; evaluates the polynomial with a forward-mode derivative; cuts the length at 1 keeping the sign.
Range and errors: 0 < q <= 1, each parallel spin from -1 to 1. Errors: OutOfRange; NotFinite. The paper gives a residual of at most 0.0085.
Source or derivation: Eqs. 1-3 of the paper are the form and the coefficients.

## final_spin

What it calculates: The final spin of a merger with tilted spins.
Equation: length of the vector chit + nu l L, chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector.
Steps in the code: Checks the range; builds the vectors from the tilts and the angle delta_phi; applies the coefficients of the setting remnant_spin; takes the length and cuts it at 1.
Range and errors: 0 < q <= 1, spins from 0 to 1, tilts from 0 to pi. Errors: OutOfRange; NotFinite.
Source or derivation: The vector form is Eqs. 42-43 of Gerosa and Kesden; the coefficients come from the aligned-spin fit.

## final_mass_fraction

What it calculates: The final mass divided by the total mass at infinite separation.
Equation: M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1).
Steps in the code: Checks the range; finds the ISCO radius by Newton steps for |at| below 1/2 (closed form otherwise) and E_ISCO from it; reads p0 and p1 of the setting radiated_energy; evaluates.
Range and errors: 0 < q <= 1, parallel spins from -1 to 1. Errors: OutOfRange; NotFinite.
Source or derivation: Eqs. 13 and 18 of the paper; E_ISCO is the Kerr ISCO energy derived from its definition.

## recoil_speed_km_s

What it calculates: The recoil speed of the remnant in km/s.
Equation: v = sqrt(vm^2 + 2 vm vs cos(zeta) + vs^2 + vp^2).
Steps in the code: Builds the mass asymmetry, in-plane spin and parallel terms from the tilts; applies the coefficients of the setting recoil; combines the terms.
Range and errors: 0 < q <= 1, spins from 0 to 1, tilts from 0 to pi. Errors: OutOfRange; NotFinite.
Source or derivation: Eqs. 44-47 of the paper.

## qnm_frequency_hz

What it calculates: The frequency of a quasinormal mode of the remnant.
Equation: f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3.
Steps in the code: Checks the range; reads the three coefficients of the mode; evaluates F and the conversion.
Range and errors: mass above 0, 0 <= j < 1. Errors: OutOfRange; NotFinite. A spin above 0.99 warns in the uncertain forms.
Source or derivation: The fit form is Eq. E1; the coefficients are in Tables VIII to X.

## qnm_quality_factor

What it calculates: The quality factor of a quasinormal mode.
Equation: Q = q1 + q2 (1 - j)^q3.
Steps in the code: Checks the range; reads the three coefficients of the mode; evaluates.
Range and errors: 0 <= j < 1. Errors: OutOfRange; NotFinite.
Source or derivation: The fit form is Eq. E2; the coefficients are in Tables VIII to X.
