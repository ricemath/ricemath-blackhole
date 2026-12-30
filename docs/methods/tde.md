# Methods of the module `tde`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u` or `_propagate` give the same value as the plain function and have no section of their own. Register: `docs/bibliography/functions.toml`.

## tidal_radius

What it calculates: The tidal radius in metres.
Equation: r_t = R (eta^2 M / m)^(1/3); M, m in solar masses, R in solar radii; result in m.
Steps in the code: Checks the three arguments above 0; reads eta from the setting; evaluates the cube root and multiplies by R in metres.
Range and errors: Each argument above 0. Errors: OutOfRange (also for a setting); NotFinite. An estimate of order unity.
Source or derivation: stone2016, Eq. (7), p. 3 of the arXiv PDF: r_t = R (M/m)^(1/3); a star is disrupted when its pericentre is less than r_t. The code has the structure factor eta of the settings: r_t = R (eta^2 M/m)^(1/3), which is the printed form for eta = 1 (the default). The test tde_forms_match_the_printed_equations in tests/citation_values.rs compares the value with the printed form.

## tidal_radius_rg

What it calculates: The tidal radius in units of the gravitational radius.
Equation: r_t / r_g = r_t c^2 / (G M), r_t of tidal_radius.
Steps in the code: Gets r_t from the tidal radius; multiplies by c^2 and divides by GM_sun m.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation: the gravitational radius is r_g = G M / c^2 (the definition of the unit). The ratio r_t / r_g is r_t c^2 / (G M). With G M = solar_mass_parameter times the mass in solar masses, this is the expression of the code. The value of r_t is that of tidal_radius.

## penetration_factor

What it calculates: The penetration factor beta = r_t / r_p.
Equation: beta = r_t / r_p; r_p in metres.
Steps in the code: Checks the star arguments and r_p above 0; divides r_t by r_p.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: stone2016, Eq. (7) and the text after it, p. 3 of the arXiv PDF: the factor beta = r_t/r_p is the definition with the tidal radius of that equation (r_p is the pericentre). Other papers use r_p / r_t for the same symbol. The test tde_forms_match_the_printed_equations in tests/citation_values.rs checks beta = r_t / r_p.

## hills_mass_msun

What it calculates: The black hole mass at which r_t equals x G M / c^2.
Equation: G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m); x the setting hills_critical_radius_rg.
Steps in the code: Checks the two arguments above 0; evaluates the formula from the settings; divides by GM_sun.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite. A Newtonian estimate with no spin.
Source or derivation: stone2016, Section 2.2, text before footnote 2, p. 3 of the arXiv PDF: M_H^(2/3) = R c^2 / (2 G m^(1/3)). It is r_t = 2 G M / c^2 solved for M. With x = 2 and eta = 1 (the defaults) the code is the same: from R (eta^2 M/m)^(1/3) = x G M / c^2 follows (G M)^2 = eta^2 (R c^2/x)^3 / (G m), so G M_H = eta (R c^2/x)^(3/2) / sqrt(G m). The test tde_forms_match_the_printed_equations in tests/citation_values.rs checks that r_t(M_H) = 2 G M_H / c^2.

## debris_energy_spread

What it calculates: The specific energy spread of the debris in J/kg.
Equation: d_eps = k G M R / r_t^2.
Steps in the code: Checks the star arguments; evaluates k GM_sun M R_sun R / r_t^2 with r_t of tidal_radius.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite. It does not depend on beta.
Source or derivation: stone2016, Eq. (22), p. 6 of the arXiv PDF: the energy spread is G M R / r_t^2, the first order of the potential over one stellar radius at r_t. The factor k of the code is the setting debris_energy_spread_factor; k = 1 gives the printed form. The code uses the r_t of tidal_radius, with its eta. The test tde_forms_match_the_printed_equations in tests/citation_values.rs compares the value with G M R / r_t^2.

## fallback_time_yr

What it calculates: The Kepler period of the most bound debris in years.
Equation: t_fb = 2 pi G M / (2 d_eps)^(3/2); d_eps of debris_energy_spread.
Steps in the code: Gets d_eps; evaluates 2 pi GM_sun M / (2 d_eps)^(3/2); divides by the Julian year in seconds.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite. No meaning when the star is swallowed whole.
Source or derivation: Derivation: the most bound debris has specific orbital energy -d_eps. For a Kepler orbit the energy is -G M / (2 a), so a = G M / (2 d_eps). The period is 2 pi sqrt(a^3 / (G M)). Here a^3 / (G M) = (G M)^3 / ((2 d_eps)^3 G M) = (G M)^2 / (2 d_eps)^3, so the period is 2 pi G M / (2 d_eps)^(3/2). The input d_eps is the value of debris_energy_spread.

## peak_fallback_rate_msun_yr

What it calculates: The peak fallback rate in solar masses for each year.
Equation: P = (n - 1) w m / t_fb; n the decay index, w the bound fraction.
Steps in the code: Reads n and w from the settings; divides (n - 1) w m by t_fb in years.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite. No meaning when the star is swallowed whole.
Source or derivation: Derivation: let the rate fall as P (t / t_fb)^(-n) for t from t_fb. The integral from t_fb to infinity is P t_fb / (n - 1) for n above 1. Setting it equal to the bound mass w m gives P = (n - 1) w m / t_fb. For n = 5/3 and w = 1/2 this is m / (3 t_fb).

## fallback_rate_msun_yr

What it calculates: The fallback rate at a time from the disruption.
Equation: Mdot = P (t / t_fb)^(-n) for t >= t_fb, else 0.
Steps in the code: Gets the peak and t_fb; evaluates the power law; before t_fb it returns 0 with a zero gradient. The _u and _propagate forms treat t = t_fb as a seam.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: lodato2009, abstract and introduction, p. 1 of the arXiv PDF: the law t^(-5/3) holds at late times only. Derivation. Starting equations: the bound debris with specific energy -E returns after the Kepler period t = 2 pi G M / (2 E)^(3/2) (see fallback_time_yr). Solving for E gives E = (1/2) (2 pi G M / t)^(2/3), so E is proportional to t^(-2/3) and |dE/dt| = (1/3) (2 pi G M)^(2/3) t^(-5/3), proportional to t^(-5/3). With a constant dm/dE (the mass of the debris for each energy) the rate is Mdot = (dm/dE) |dE/dt|, thus proportional to t^(-5/3): Mdot = P (t / t_fb)^(-5/3) for t >= t_fb. The mass that returns after t_fb is the integral of Mdot, P t_fb (3/2) (the integral of (t/t_fb)^(-5/3) from t_fb to infinity is (3/2) t_fb); this equals the bound mass w m with w = 1/2, so P = m/(3 t_fb) = (n - 1) w m / t_fb for n = 5/3. For another exponent n > 1 the integral is t_fb/(n - 1), so P = (n - 1) w m / t_fb; this is peak_fallback_rate_msun_yr, and with w = 1/2 it is (n - 1) m / (2 t_fb). The code multiplies P by (t/t_fb)^(-n), and gives 0 before t_fb because no debris has returned. The test tde_fallback_rate_has_the_derived_form in tests/citation_values.rs checks the energy law by central differences, the peak m/(3 t_fb) and the ratio at 2 t_fb.

## peak_fallback_eddington_ratio

What it calculates: The peak fallback rate divided by the Eddington accretion rate.
Equation: R = P / (L_Edd / (q c^2)); L_Edd = 4 pi G M m_p c mu_e / sigma_T.
Steps in the code: Computes P, L_Edd from the constants and mu_e, the rate L_Edd / (q c^2) in kg/s, converts to solar masses for each year and divides.
Range and errors: Each argument above 0. Errors: OutOfRange; NotFinite. No meaning when the star is swallowed whole.
Source or derivation: Derivation: the Eddington luminosity is the luminosity at which the radiation force sigma_T L / (4 pi r^2 c) on the electrons equals the gravity G M m_p mu_e / r^2 on the matching mass; solving for L gives L_Edd = 4 pi G M m_p c mu_e / sigma_T. The accretion rate is L_Edd / (q c^2), with q the setting eddington_rate_efficiency. The ratio is P divided by this rate.

## super_eddington_end_time_yr

What it calculates: The time from the disruption at which the fallback rate falls to the Eddington accretion rate, in years.
Equation: t_E = t_fb R^(1/n); R of peak_fallback_eddington_ratio; n the decay index.
Steps in the code: Gets R; returns OutOfRange when R is below 1 (the peak is never above the Eddington rate); evaluates t_fb times R^(1/n).
Range and errors: Each argument above 0. Errors: OutOfRange (also when R < 1, named mass_msun); NotFinite. No meaning when the star is swallowed whole.
Source or derivation: Derivation: for t from t_fb the rate is P (t / t_fb)^(-n). It equals the Eddington rate Mdot_E when (t / t_fb)^n = P / Mdot_E = R, so t = t_fb R^(1/n). R is the value of peak_fallback_eddington_ratio.
