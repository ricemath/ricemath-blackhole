# Methods of the module `kerr`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## gravitational_radius

What it calculates: The length G M / c^2 of a mass.
Equation: r_g = G M / c^2, with M = mass_msun and G M = constants.solar_mass_parameter times mass_msun (units: m^3 s^-2), c in m/s; r_g in metres.
Steps in the code: Checks that the mass is finite and above 0; multiplies the mass by the setting solar_mass_parameter, divides by c squared; checks that the result is finite.
Range and errors: mass_msun above 0. Errors: OutOfRange for mass_msun; NotFinite for an overflow.
Source or derivation: This is the definition of the gravitational radius; no source is needed.

## horizon_radius_rg

What it calculates: The outer horizon of a Kerr black hole in units of G M / c^2.
Equation: r_+ = 1 + sqrt(1 - a^2) = 1 + sqrt((1 - a)(1 + a)); a is the spin, dimensionless.
Steps in the code: Checks that the spin is finite and from -1 to 1; returns 1 plus the square root of the product (1 - a)(1 + a) (the product form keeps the digits near |a| = 1).
Range and errors: spin from -1 to 1. Errors: OutOfRange for spin.
Source or derivation: Derivation. Starting equation: the horizon of the Kerr metric in Boyer-Lindquist coordinates is the largest root of Delta(r) = r^2 - 2 r + a^2 = 0 in units of G M / c^2 (Delta = r^2 - 2 G M r / c^2 + a^2 G^2 M^2 / c^4 in SI form; the metric coefficient g_rr = rho^2 / Delta is singular there). The quadratic formula gives r = 1 +- sqrt(1 - a^2). The larger root is the outer horizon. The sign of the spin does not enter.

## isco_radius_rg

What it calculates: The innermost stable circular orbit of the equatorial Kerr geodesics in units of G M / c^2.
Equation: r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)), Z1 = 1 + (1 - a^2)^(1/3) ((1 + a)^(1/3) + (1 - a)^(1/3)), Z2 = sqrt(3 a^2 + Z1^2), s = +1 for a >= 0 and -1 for a < 0.
Steps in the code: Checks the spin; evaluates Z1, Z2 and r with libm cube and square roots (the product (1 - a)(1 + a) is used inside the cube root); for |a| <= 99/100 applies one Newton step on F(r) = r^2 - 6 r + 8 a sqrt(r) - 3 a^2 to restore the digits that 3 - Z1 loses near spin 0.
Range and errors: spin from -1 to 1. Errors: OutOfRange for spin. The result is 6 at spin 0, 1 at spin 1 and 9 at spin -1.
Source or derivation: abramowicz2013, Eq. (32) and the line after Eq. (34), p. 16 of the arXiv PDF: r_ms = r_G (3 + Z2 - sqrt((3 - Z1)(3 + Z1 + 2 Z2))) with the Z1 and Z2 of the equation above. The page prints the prograde sign; the sign + of the root is the retrograde orbit (a -> -a in 1 - 6/r + 8 a r^(-3/2) - 3 a^2/r^2 = 0, see radial_epicyclic_frequency_hz). The test isco_matches_the_printed_closed_form in tests/citation_values.rs compares both signs.

## photon_orbit_radius_rg

What it calculates: The radius of the circular photon orbit in units of G M / c^2.
Equation: r = 2 (1 + cos((2/3) arccos(-a))), a is the spin.
Steps in the code: Checks the spin; evaluates the arc cosine and the cosine with libm; result 3 at spin 0, 1 at spin 1, 4 at spin -1.
Range and errors: spin from -1 to 1. Errors: OutOfRange for spin.
Source or derivation: The page of abramowicz2013 (Eq. (30), p. 16 of the arXiv PDF) prints r_ph = 2 r_G (1 + cos((2/3) arccos(a))), which has the opposite sign of a: with arccos(a) the value at a = 1 is 4, but the prograde photon orbit at a = 1 is 1; the code has arccos(-a). Proof of the code form: a circular photon orbit is the zero of r^(3/2) - 3 r^(1/2) + 2 a (the root in the energy of a circular orbit, see orbit_specific_energy). With y = sqrt(r) = 2 cos t this is 8 cos^3 t - 6 cos t = 2 cos 3t = -2 a, so t = arccos(-a)/3 and r = 4 cos^2 t = 2 (1 + cos((2/3) arccos(-a))). Values: 3 at a = 0, 1 at a = 1, 4 at a = -1. The test photon_orbit_is_zero_of_the_circular_photon_condition in tests/citation_values.rs checks the zero of the condition.

## orbit_specific_energy

What it calculates: The energy of a circular equatorial timelike orbit for each unit of rest-mass energy.
Equation: E = (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2 a)), r in G M / c^2.
Steps in the code: Checks spin and radius (the radius must be above the photon orbit); evaluates the closed form.
Range and errors: spin from -1 to 1; radius above the photon orbit. A value above 1 is an unbound orbit and is not an error. Errors: OutOfRange for spin or radius_rg.
Source or derivation: Derivation. Starting equations: the Kerr metric in the equatorial plane in units G = M = c = 1 has g_tt = -(1 - 2/r), g_tphi = -2 a/r, g_phiphi = r^2 + a^2 + 2 a^2/r. The radial geodesic equation for a circular orbit with angular velocity W = dphi/dt is d(g_tt)/dr + 2 W d(g_tphi)/dr + W^2 d(g_phiphi)/dr = 0. With d(g_tt)/dr = -2/r^2, d(g_tphi)/dr = 2 a/r^2 and d(g_phiphi)/dr = 2 r - 2 a^2/r^2, multiplying by r^2/2 gives (r^3 - a^2) W^2 + 2 a W - 1 = 0. The prograde root is W = 1/(r^(3/2) + a): with r^3 - a^2 = (r^(3/2) - a)(r^(3/2) + a) the left side is (r^(3/2) - a)/(r^(3/2) + a) + 2 a/(r^(3/2) + a) - 1 = 0. The normalisation g(u, u) = -1 with u = u^t (1, 0, 0, W) gives (u^t)^-2 = -(g_tt + 2 g_tphi W + g_phiphi W^2). Multiply this by (r^(3/2) + a)^2 and expand: r^3 - 3 r^2 + 2 a r^(3/2) = r^(3/2) (r^(3/2) - 3 r^(1/2) + 2 a), so u^t = (r^(3/2) + a)/(r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2 a)). The conserved energy is E = -u_t = -(g_tt + g_tphi W) u^t. Here -(g_tt + g_tphi W) = ((1 - 2/r)(r^(3/2) + a) + 2 a/r)/(r^(3/2) + a) = (r^(3/2) - 2 r^(1/2) + a)/(r^(3/2) + a). Multiplied by u^t this gives E = (r^(3/2) - 2 r^(1/2) + a)/(r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2 a)), the code form. The root is real only above the photon orbit, where r^(3/2) - 3 r^(1/2) + 2 a = 0 (see photon_orbit_radius_rg); this is the range check of the code. The test energy_is_stationary_at_the_isco in tests/citation_values.rs uses the form for the next function.

## isco_efficiency

What it calculates: The radiative efficiency 1 - E of a thin disc that ends at the innermost stable orbit.
Equation: eta = 1 - E_isco with E_isco = sqrt(1 - 2/(3 r_isco)); r_isco from isco_radius_rg.
Steps in the code: Computes r from isco_radius_rg, then q = 2/(3 r) and eta = q / (1 + sqrt(1 - q)), which is 1 - sqrt(1 - q) without loss of digits.
Range and errors: spin from -1 to 1. Errors: OutOfRange for spin. Photons that the hole captures are not included.
Source or derivation: Derivation. Starting equations: E(r) of orbit_specific_energy, and the condition of the last stable circular orbit, dE/dr = 0, which is r^2 - 6 r + 8 a sqrt(r) - 3 a^2 = 0 (the same zero as the radial epicyclic factor 1 - 6/r + 8 a r^(-3/2) - 3 a^2/r^2 of radial_epicyclic_frequency_hz). With s = sqrt(r) the condition is the quadratic 3 a^2 - 8 s a - s^4 + 6 s^2 = 0 in a. Its roots are a = s (4 +- sqrt(3 s^2 - 2))/3, and the root with the minus sign is the one that has a = 1 at r = 1 and a = 0 at r = 6: a = (sqrt(r)/3)(4 - sqrt(3 r - 2)). Substituting this a in E and simplifying gives E^2 = 1 - 2/(3 r) at the ISCO. The efficiency of a thin disc that ends at the ISCO is the binding energy that leaves the disc: eta = 1 - E_isco = 1 - sqrt(1 - 2/(3 r_isco)). The code writes q = 2/(3 r) and eta = q/(1 + sqrt(1 - q)), the same number, because (1 - sqrt(1 - q))(1 + sqrt(1 - q)) = q; this form does not lose digits at small q. The test energy_is_stationary_at_the_isco in tests/citation_values.rs checks dE/dr = 0 by central differences, E^2 = 1 - 2/(3 r) and the efficiency for four spins.

## orbital_frequency_hz

What it calculates: The orbital frequency of a circular equatorial orbit for a distant observer.
Equation: f = c^3 / (2 pi G M) / (r^(3/2) + a), r in G M / c^2, f in hertz.
Steps in the code: Checks mass, spin and radius; evaluates the closed form with the setting constants (the `_with` form).
Range and errors: mass above 0, spin from -1 to 1, radius above the photon orbit. Errors: OutOfRange for mass_msun, spin or radius_rg.
Source or derivation: abramowicz2013, Eq. (36), p. 16 of the arXiv PDF: Omega_K^2 = G M/(r^(3/2) + a M^(1/2))^2, which in units of M is Omega = 1/(x^(3/2) + a) with x = r/M; the frequency is c^3/(2 pi G M) times it. The test kerr_frequencies_match_the_printed_forms in tests/citation_values.rs checks the radial shape and the 1/M scaling.

## radial_epicyclic_frequency_hz

What it calculates: The radial epicyclic frequency of perturbed circular equatorial orbits.
Equation: f_r = f_orb sqrt(1 - 6/r + 8 a r^(-3/2) - 3 a^2/r^2).
Steps in the code: Computes the orbital frequency, then the factor under the root; a small negative rounding error at the ISCO is set to 0.
Range and errors: radius at or above the ISCO. Errors: OutOfRange for mass_msun, spin or radius_rg.
Source or derivation: abramowicz2013, Eq. (39), p. 16 of the arXiv PDF: (w_r)^2 = Omega_K^2 (1 - 6/x + 8 a x^(-3/2) - 3 a^2/x^2). The test kerr_frequencies_match_the_printed_forms in tests/citation_values.rs checks the ratio to the orbital frequency.

## vertical_epicyclic_frequency_hz

What it calculates: The vertical epicyclic frequency of perturbed circular equatorial orbits.
Equation: f_theta = f_orb sqrt(1 - 4 a r^(-3/2) + 3 a^2/r^2).
Steps in the code: Computes the orbital frequency, then the factor under the root.
Range and errors: radius above the photon orbit. Errors: OutOfRange for mass_msun, spin or radius_rg.
Source or derivation: abramowicz2013, Eq. (40), p. 16 of the arXiv PDF: (w_theta)^2 = Omega_K^2 (1 - 4 a x^(-3/2) + 3 a^2/x^2). The test kerr_frequencies_match_the_printed_forms in tests/citation_values.rs checks the ratio to the orbital frequency.

## spin_from_isco_efficiency

What it calculates: The spin that has a given ISCO efficiency, in closed form.
Equation: r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3) (4 - sqrt(3 r - 2)).
Steps in the code: Checks the efficiency range; computes r, then a; keeps a from -1 to 1 at the two ends.
Range and errors: efficiency from 1 - sqrt(25/27) (spin -1) to 1 - sqrt(1/3) (spin 1). Errors: OutOfRange for efficiency.
Source or derivation: Derivation. Starting equations: eta = 1 - sqrt(1 - 2/(3 r)) from isco_efficiency, and a = (sqrt(r)/3)(4 - sqrt(3 r - 2)) at the ISCO. Inverse of the first: (1 - eta)^2 = 1 - 2/(3 r), so 2/(3 r) = 1 - (1 - eta)^2 = eta (2 - eta) and r = 2/(3 eta (2 - eta)). Put this r in the second equation to get a. The map from a to eta is monotonic on -1 to 1 (eta rises with the spin), so the inverse is single valued; the two ends are eta = 1 - sqrt(25/27) at a = -1 (r = 9) and eta = 1 - sqrt(1/3) at a = 1 (r = 1). The code keeps 3 r - 2 at 0 or above, and a from -1 to 1, against rounding at the ends. The test spin_from_efficiency_round_trip in tests/citation_values.rs does the round trip for five spins.
