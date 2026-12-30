# Methods of the module `winds`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u` or `_propagate` give the same value as the plain function and have no section of their own. Register: `docs/bibliography/functions.toml`.

## momentum_driven_critical_mass_msun

What it calculates: The critical mass of a momentum-driven shell in solar masses.
Equation: M_sigma = f_g kappa sigma^4 / (pi G^2); kappa = sigma_T / (m_p mu_e); sigma in m/s; result divided by M_sun (G M_sun = solar_mass_parameter).
Steps in the code: Checks sigma above 0 and 0 < gas_fraction <= 1; reads mu_e from the setting (range 1 to 2.5); evaluates the formula with the constants of the set; gives an exact gradient and the variance of the constants.
Range and errors: sigma in km/s above 0; gas fraction above 0 and at most 1. Errors: OutOfRange (also for a setting); NotFinite.
Source or derivation: king2015, Eq. (39), p. 24 of the arXiv PDF: M_sigma = f_g kappa sigma^4/(pi G^2), kappa the electron scattering opacity. The test momentum_driven_mass_scales_as_eq_39 in tests/citation_values.rs checks the sigma^4 and f_g scaling.

## energy_driven_shell_speed_km_s

What it calculates: The speed of an energy-driven shell in km/s.
Equation: v = (2 eta l q sigma^2 c / 3)^(1/3); eta = radiative_efficiency, l the Eddington ratio, q = f_c / f_g; sigma and c in km/s.
Steps in the code: Checks the three arguments above 0; reads eta from the setting (0 < eta < 1); takes the cube root with libm::cbrt; gives an exact gradient.
Range and errors: All arguments above 0. Errors: OutOfRange (also for a setting); NotFinite.
Source or derivation: zubovas2012, Eq. (6), p. 3 of the arXiv PDF: v = (2 eta l f_c sigma^2 c/(3 f_g))^(1/3), with q = f_c/f_g of the code. The test energy_driven_speeds_match_eq_6_and_the_shock_jump in tests/citation_values.rs checks the three scalings.

## energy_driven_outflow_speed_km_s

What it calculates: The speed of the outer shock of an energy-driven outflow in km/s.
Equation: v_out = v_shell (gamma + 1) / 2, v_shell of energy_driven_shell_speed_km_s.
Steps in the code: Checks 1 <= gamma <= 5/3; calls the shell speed; multiplies by midpoint(gamma, 1).
Range and errors: As the shell speed, and adiabatic_index from 1 to 5/3. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. The shell speed v1 of energy_driven_shell_speed_km_s is the speed of the gas just behind the outer shock; the code gives the speed of the shock front into gas at rest. Strong shock, gas at rest, density ratio (g + 1)/(g - 1): in the frame of the shock the gas runs in at the shock speed U and out at U (g - 1)/(g + 1) (mass flux is the same in both). In the rest frame the shocked gas then moves at U - U (g - 1)/(g + 1) = 2 U/(g + 1). This is the shell speed: v_shell = 2 U/(g + 1), so U = v_shell (g + 1)/2, the code form with g = adiabatic_index (4/3 of the shell speed for g = 5/3; 1 for the limit g = 1, where the code gives the factor 1). The test energy_driven_speeds_match_eq_6_and_the_shock_jump in tests/citation_values.rs checks the factor 4/3.
