# Methods of the module `accretion`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## eddington_luminosity_erg_s

What it calculates: The Eddington luminosity of a mass.
Equation: L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s (the unit factor is ERG_PER_W).
Steps in the code: Checks that the mass is above 0; reads the setting electron_mean_molecular_weight (mu_e) and the constants; multiplies and divides; converts W to erg/s; checks that the result is finite.
Range and errors: mass_msun above 0; mu_e in its setting range. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations: (1) a source of luminosity L at distance r gives the flux L / (4 pi r^2), so the radiation force on a free electron is F_rad = sigma_T L / (4 pi r^2 c); (2) the electrons are bound to the protons, so the gravity on the matter that goes with one electron is F_g = G M mu_e m_p / r^2 (mu_e m_p is the mass for each electron). Setting F_rad = F_g, the factor 1 / r^2 cancels and L_Edd = 4 pi G M mu_e m_p c / sigma_T. The spec names a review for this form; that review was not read, so it is not used as a reference here.

## eddington_accretion_rate_msun_yr

What it calculates: The Eddington accretion rate in solar masses for each Julian year.
Equation: Mdot = L_Edd / (eta c^2), with eta the setting eddington_rate_efficiency.
Steps in the code: Computes the Eddington luminosity (as above), divides by eta c^2 and converts kg/s to solar masses for each Julian year.
Range and errors: mass_msun above 0; eta in its setting range. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: a flow of mass Mdot that turns the fraction eta of its rest energy into radiation gives L = eta Mdot c^2. Solving for Mdot at L = L_Edd gives the formula. The value of eta is a setting; the review of Yuan and Narayan names an efficiency of 0.1 in this role but it was not read, so it is a see-also reference only.

## thin_disc_flux

What it calculates: The flux that one face of a steady Newtonian thin disc with no torque at its inner edge radiates.
Equation: F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2 in metres.
Steps in the code: Checks the five arguments; converts the radii to metres; evaluates the formula; the result is 0 at r = r_in.
Range and errors: mass above 0, rate 0 or larger, inner radius 1 or larger, radius at least the inner radius. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations: a steady disc in Kepler rotation W = sqrt(G M/R^3), with the accretion rate Mdot constant in R. Angular momentum conservation gives Mdot R^2 W - G_visc = constant, where G_visc is the viscous torque. There is no torque at the inner edge R_in, so G_visc = Mdot (R^2 W - R_in^2 W_in) = Mdot sqrt(G M) (sqrt(R) - sqrt(R_in)). The viscous heating of a ring of width dR is G_visc |dW/dR| dR with |dW/dR| = (3/2) W/R = (3/2) sqrt(G M) R^(-5/2). Hence the heat is (3/2) Mdot G M R^(-5/2) (sqrt(R) - sqrt(R_in)) dR = (3/2) Mdot G M R^(-2) (1 - sqrt(R_in/R)) dR. The ring has two faces, each of area 2 pi R dR, so the flux of one face is F = (3/2) Mdot G M R^(-2) (1 - sqrt(R_in/R)) / (2 * 2 pi R) = 3 G M Mdot/(8 pi R^3) (1 - sqrt(R_in/R)), the form of the code with R = r G M/c^2 in metres and Mdot converted from solar masses for each year. At R = R_in the flux is 0. The test thin_disc_flux_has_the_derived_form in tests/citation_values.rs checks the radial shape, the linearity in Mdot and the zero at R_in.

## thin_disc_temperature

What it calculates: The effective temperature of the thin disc.
Equation: T = (F / sigma_SB)^(1/4), F from thin_disc_flux.
Steps in the code: Computes the flux, divides by the Stefan-Boltzmann constant of the settings, takes the fourth root.
Range and errors: As thin_disc_flux. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: the flux F of thin_disc_flux, derived in this register from the angular momentum balance of a steady Kepler disc. A black body face radiates sigma_SB T^4, and the disc is in local thermal balance with no other source, so sigma_SB T^4 = F and T = (F/sigma_SB)^(1/4). The code divides by the setting stefan_boltzmann and takes the fourth root with libm. The test thin_disc_flux_has_the_derived_form in tests/citation_values.rs checks that T^4 follows the flux shape.

## disc_viscous_time_yr

What it calculates: The viscous time of a disc in Julian years.
Equation: t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3), R = r G M / c^2.
Steps in the code: Checks the four arguments; computes R and Omega; evaluates 1 / (alpha (H/R)^2 Omega); converts seconds to Julian years.
Range and errors: mass and radius above 0; alpha and aspect ratio above 0 and at most 1. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations (the alpha prescription and the Kepler disc): nu = alpha c_s H; the vertical balance gives H = c_s / Omega, so c_s = H Omega; Omega^2 = G M / R^3. Then nu = alpha c_s H = alpha H^2 Omega, and t = R^2 / nu = R^2 / (alpha H^2 Omega) = 1 / (alpha (H/R)^2 Omega).

## toomre_q_gas

What it calculates: The Toomre parameter of a gas disc.
Equation: Q = c_s kappa / (pi G Sigma); c_s in m/s, kappa in rad/s, Sigma in kg/m^2.
Steps in the code: Checks that the three arguments are above 0; evaluates the quotient with G from the settings.
Range and errors: each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: This is the definition of Q used here. Q = 1 is the limit of stability for ring-shaped disturbances; that statement is not used by the code.

## bondi_radius

What it calculates: The Bondi radius.
Equation: R_B = k G M / c_s^2, k the setting bondi_radius_factor.
Steps in the code: Checks mass and sound speed; evaluates the formula with the setting factor.
Range and errors: both arguments above 0. Errors: OutOfRange; NotFinite.
Source or derivation: edgar2004, Eq. (30), p. 9 of the arXiv PDF: r_B = 2 G M/c_s^2. The code has the factor k as the setting bondi_radius_factor (default 1, range 1 to 2; the value 2 gives the printed form). The test bondi_radius_and_bhl_scale_as_printed in tests/citation_values.rs checks the scaling.

## bondi_eigenvalue

What it calculates: The eigenvalue lambda of the steady spherical Bondi inflow.
Equation: ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1.
Steps in the code: Checks 1 <= gamma <= 5/3; at 5/3 returns 1/4; for d below SERIES_BELOW sums a power series in x = 3 d / 2 (SERIES_TERMS terms) for the logarithm; else evaluates the closed form with log1p.
Range and errors: adiabatic_index from 1 to 5/3. Errors: OutOfRange.
Source or derivation: Derivation. Starting equations: a steady spherical flow from gas at rest at infinity with density rho0 and sound speed c0: Mdot = 4 pi r^2 rho v; Bernoulli v^2/2 + (c^2 - c0^2)/(g - 1) - G M/r = 0, with c^2 = c0^2 (rho/rho0)^(g - 1) and g = adiabatic_index. The regular solution goes through the sonic point, where v^2 = c^2 = c_s^2 = G M/(2 r_s) (the critical point of the equation for dv/dr). Bernoulli there, with G M/r_s = 2 c_s^2: c_s^2/2 + (c_s^2 - c0^2)/(g - 1) - 2 c_s^2 = 0, so c_s^2 (1 - 3 (g - 1)/2) = c0^2 and c_s^2 = 2 c0^2/(5 - 3 g). Then r_s = G M/(2 c_s^2) and rho_s = rho0 (c_s/c0)^(2/(g - 1)), so Mdot = 4 pi r_s^2 rho_s c_s = pi (G M)^2 rho0 c_s^-3 (c_s/c0)^(2/(g - 1)) = (pi (G M)^2 rho0/c0^3) k^((5 - 3 g)/(g - 1)) with k = c_s/c0 = sqrt(2/(5 - 3 g)). This is Mdot = 4 pi lambda (G M)^2 rho0/c0^3 with lambda = (1/4)(2/(5 - 3 g))^((5 - 3 g)/(2 (g - 1))). With d = g - 1 we have 5 - 3 g = 2 (1 - 3 d/2), so ln lambda = -2 ln 2 - (2 - 3 d) ln(1 - 3 d/2)/(2 d), the form of the code. Limits: at g = 5/3 (d = 2/3) the exponent is 0 and lambda = 1/4; for g -> 1 the term (2 - 3 d) ln(1 - 3 d/2)/(2 d) goes to -3/2, so lambda = exp(3/2)/4. The code uses a power series in x = 3 d/2 for small d, against loss of digits. The test bondi_eigenvalue_matches_the_derived_form in tests/citation_values.rs checks both limits and three inner values from the product form.

## bondi_accretion_rate_msun_yr

What it calculates: The Bondi accretion rate in solar masses for each Julian year.
Equation: Mdot = 4 pi lambda (G M)^2 rho / c_s^3.
Steps in the code: Checks the four arguments; gets lambda from bondi_eigenvalue; evaluates the formula; converts to solar masses for each Julian year.
Range and errors: mass, density and sound speed above 0; index from 1 to 5/3. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: Mdot = 4 pi lambda (G M)^2 rho0/c0^3, derived in bondi_eigenvalue with rho0 = density and c0 = sound_speed of the gas far away. The code evaluates this with G M from the setting solar_mass_parameter times mass_msun, then converts kg/s to solar masses for each Julian year. The test bondi_eigenvalue_matches_the_derived_form in tests/citation_values.rs checks that the rate is lambda times the Bondi-Hoyle form with k = 4 at v = 0.

## bondi_hoyle_lyttleton_rate_msun_yr

What it calculates: The Bondi-Hoyle-Lyttleton interpolation rate.
Equation: Mdot = k pi (G M)^2 rho / (c_s^2 + v^2)^(3/2), k the setting bondi_hoyle_factor.
Steps in the code: Checks the four arguments; evaluates the formula with the setting factor; converts to solar masses for each Julian year.
Range and errors: mass, density and sound speed above 0; relative speed 0 or larger. Errors: OutOfRange; NotFinite.
Source or derivation: edgar2004, Eq. (31), p. 9 of the arXiv PDF: Mdot = 2 pi G^2 M^2 rho/(c_s^2 + v^2)^(3/2). The code factor k is the setting bondi_hoyle_factor (default 4; k = 2 is the form of Eq. (31)); Eq. (1) of booth2009 has 4 pi in the same formula. The test bondi_radius_and_bhl_scale_as_printed in tests/citation_values.rs checks the dependence on speed and mass.
