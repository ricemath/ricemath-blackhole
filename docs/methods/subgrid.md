# Methods of the module `subgrid`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u` or `_propagate` give the same value as the plain function and have no section of their own. Register: `docs/bibliography/functions.toml`.

## capped_bondi_rate_msun_yr

What it calculates: The accretion rate with an Eddington cap.
Equation: Mdot = min(alpha Mdot_BHL, Mdot_Edd); alpha the boost factor; both rates in solar masses for each year.
Steps in the code: Checks boost above 0; evaluates the Bondi-Hoyle-Lyttleton rate times boost and the Eddington rate; returns the smaller. The _u and _propagate forms use the seam rule.
Range and errors: Each argument above 0 except relative_speed (0 or larger). Errors: OutOfRange; NotFinite.
Source or derivation: booth2009, Eq. (1), p. 4, and Eq. (5) with the sentence before it, p. 6 of the arXiv PDF: Mdot = alpha 4 pi G^2 M^2 rho/(c_s^2 + v^2)^(3/2), and the rate is limited to the Eddington rate Mdot_Edd = 4 pi G M m_p/(e_r sigma_T c). The test capped_rate_is_boost_times_bhl_or_eddington in tests/citation_values.rs checks both branches.

## rotation_limited_accretion_factor

What it calculates: The factor of the viscosity limit on a Bondi rate.
Equation: f = min(1, (c_s / V_phi)^3 / C_visc).
Steps in the code: Checks the three arguments above 0; evaluates r^3 / C with r = c_s / V_phi; returns the smaller of that and 1.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: schaye2015, Section 4.6.2, Eq. (9), p. 15 of the arXiv PDF: Mdot = Mdot_Bondi min(C_visc^-1 (c_s/V_phi)^3, 1). The test rotation_factor_matches_eq_9 in tests/citation_values.rs checks both branches.

## density_boost_factor

What it calculates: The boost factor of the accretion rate from the hydrogen density.
Equation: alpha = 1 for n <= n*; alpha = (n / n*)^slope for n > n*; n in hydrogen atoms for each cm^3.
Steps in the code: Checks n above 0 and the set (n* above 0, slope 0 or larger); gives max-form value through the seam rule (the value is continuous at n*, the derivative is not).
Range and errors: n above 0. Errors: OutOfRange (also for the set); NotFinite.
Source or derivation: Form and defaults (n* = 0.1 cm^-3, slope 2) of records bs09_boost and dubois12_boost. The default set is a choice of the library.

## thermal_feedback_power_erg_s

What it calculates: The thermal feedback power in erg/s.
Equation: P = eps_f eps_r Mdot c^2; Mdot in kg/s (solar masses for each year times GM_sun / G / year); 1 W = 1e7 erg/s.
Steps in the code: Checks Mdot 0 or larger and the set; multiplies the two efficiencies by c^2 and the unit factor; gives an exact gradient.
Range and errors: Mdot 0 or larger. Errors: OutOfRange (also for the set); NotFinite.
Source or derivation: Form of records bs09_feedback (Eq. 6) and sdh05_feedback (Eq. 34).

## black_hole_growth_rate_msun_yr

What it calculates: The growth rate of the hole in solar masses for each year.
Equation: dM/dt = (1 - eps_r) Mdot.
Steps in the code: Checks Mdot 0 or larger and the set; multiplies Mdot by 1 - eps_r.
Range and errors: Mdot 0 or larger. Errors: OutOfRange (also for the set); NotFinite.
Source or derivation: Growth rule of record bs09_accretion.
