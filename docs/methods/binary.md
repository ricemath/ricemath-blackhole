# Methods of the module `binary`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## chirp_mass_msun

What it calculates: The chirp mass of a binary.
Equation: Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5).
Steps in the code: Checks that both masses are above 0; evaluates the powers with libm.
Range and errors: each mass above 0. Errors: OutOfRange; NotFinite.
Source or derivation: This is the definition of the chirp mass.

## eccentricity_enhancement

What it calculates: The factor F(e) of the energy loss of an eccentric orbit.
Equation: F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2).
Steps in the code: Checks 0 <= e < 1; evaluates the polynomial and the power.
Range and errors: 0 <= e < 1. Errors: OutOfRange; NotFinite.
Source or derivation: enoki2007, Eq. (2.3), p. 3 of the arXiv PDF: F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). The code has the same form with the fractions as exact ratios. The test eccentricity_enhancement_matches_the_printed_form in tests/citation_values.rs compares the value at e = 1/2.

## merger_time_yr

What it calculates: The time until the semi-major axis is 0, for an eccentric orbit.
Equation: T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2); T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M).
Steps in the code: Checks the arguments; computes T_c; at e = 0 returns T_c; else evaluates the fit terms of the setting eccentric_merger_time and the factor; checks that the result is finite.
Range and errors: masses and a above 0, 0 <= e < 1. Errors: OutOfRange (also for a setting); NotFinite. The fit error of the default set is below 3 % for e up to 0.99999; the uncertain forms warn above that.
Source or derivation: The fit terms are those of the published fit. T_c comes from the quadrupole formula: the power (32/5) G^4 m1^2 m2^2 M / (c^5 a^5) taken from the orbit energy -G m1 m2 / (2 a).

## stellar_hardening_time_yr

What it calculates: The hardening time of a binary that loses energy to stars.
Equation: t = a / |da/dt| = sigma / (G rho H a); H is defined by d(1/a)/dt = G rho H / sigma.
Steps in the code: Checks the five arguments; evaluates the quotient; converts units (parsec, solar masses per cubic parsec, km/s) to years.
Range and errors: each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: d(1/a)/dt = G rho H / sigma (the definition of the dimensionless rate H). Since d(1/a)/dt = -(1/a^2) da/dt, |da/dt| = a^2 G rho H / sigma. Then t = a / |da/dt| = sigma / (G rho H a).
