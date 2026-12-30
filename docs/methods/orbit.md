# Methods of the module `orbit`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## orbital_period_yr

What it calculates: The period of a Kepler orbit in Julian years.
Equation: P = 2 pi sqrt(a^3 / (G M)).
Steps in the code: Checks that mass and a are above 0; evaluates the formula; converts seconds to Julian years.
Range and errors: both arguments above 0. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations (Newtonian two-body orbit): the area law dA/dt = h / 2 with h constant, so the period is P = 2 pi a b / h with b = a sqrt(1 - e^2); the conic orbit r = (h^2 / G M) / (1 + e cos f) with semi-latus rectum a (1 - e^2) = h^2 / (G M). Then h = sqrt(G M a (1 - e^2)) and P = 2 pi a^2 sqrt(1 - e^2) / sqrt(G M a (1 - e^2)) = 2 pi sqrt(a^3 / (G M)).

## eccentric_anomaly_rad

What it calculates: The eccentric anomaly E of Kepler's equation.
Equation: E - e sin E = m.
Steps in the code: Removes the nearest multiple of 2 pi from m and solves for |m| in 0 to pi with Newton steps inside the bracket m to min(m + e, pi) (the midpoint when a step leaves it); puts the sign and the multiple back. The left side is (1 - e) E + e (E - sin E) with a series for small E. Stops when |E - e sin E - m| <= 8 eps m, when the step is at most eps E, or when the bracket holds no further f64; 100 steps at most.
Range and errors: m finite, 0 <= e < 1. Errors: OutOfRange; NotFinite if 100 steps do not converge.
Source or derivation: Kepler's equation is the definition of E for the mean anomaly m; the function solves it numerically. The section above states the algorithm; no source for the algorithm is claimed.

## true_anomaly_rad

What it calculates: The true anomaly f from the eccentric anomaly.
Equation: f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)).
Steps in the code: Checks e; computes b; evaluates the arc tangent form, so that f is in the same turn as E.
Range and errors: E finite, 0 <= e < 1. Errors: OutOfRange.
Source or derivation: stairs2003, Eq. (6), p. 11 of the arXiv PDF: tan(f/2) = sqrt((1 + e)/(1 - e)) tan(E/2). The form of the code has no jump at E = pi: with b = e/(1 + sqrt(1 - e^2)) one has sqrt((1 + e)/(1 - e)) = (1 + b)/(1 - b), and the subtraction rule of the tangent gives tan((f - E)/2) = b sin E/(1 - b cos E), so f = E + 2 atan(b sin E/(1 - b cos E)), in the same turn as E. The test orbit_forms_match_the_printed_equations in tests/citation_values.rs compares tan(f/2) with the printed form.

## sky_offset_north_arcsec

What it calculates: The north offset of a star from the black hole on the sky.
Equation: north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f.
Steps in the code: Solves Kepler's equation, gets f and r, forms u = w + f, then the rotation; multiplies r / a by semi_major_axis_arcsec.
Range and errors: a above 0, 0 <= e < 1, i from 0 to pi. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations: the orbit in its plane is r (cos f, sin f), r = a (1 - e^2)/(1 + e cos f) = a (1 - e cos E). The position in the plane with the angle u = w + f from the line of nodes is r (cos u, sin u, 0). Turn by the inclination i about the line of nodes (x axis): (r cos u, r sin u cos i, r sin u sin i). Turn by the node angle N about the line of sight: north = cos N x - sin N y and east = sin N x + cos N y, with x = r cos u and y = r sin u cos i. Hence north = r (cos N cos u - sin N sin u cos i), and the third component is the line of sight z = r sin u sin i. The code takes f from E with true_anomaly_rad. The test orbit_sky_offsets_have_the_derived_norm in tests/citation_values.rs checks north^2 + east^2 + z^2 = r^2.

## sky_offset_east_arcsec

What it calculates: The east offset of a star from the black hole on the sky.
Equation: east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f.
Steps in the code: As sky_offset_north_arcsec with the east rotation row.
Range and errors: As sky_offset_north_arcsec. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. As sky_offset_north_arcsec: east = sin N x + cos N y with x = r cos u, y = r sin u cos i, thus east = r (sin N cos u + cos N sin u cos i), u = w + f. The test orbit_sky_offsets_have_the_derived_norm in tests/citation_values.rs checks it with the north offset and z.

## radial_velocity_km_s

What it calculates: The line of sight velocity of a star on a Kepler orbit.
Equation: v = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))).
Steps in the code: Solves Kepler's equation, gets f, evaluates the formula; converts m/s to km/s.
Range and errors: see the module documentation. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equations: the orbit in its plane is r (cos f, sin f) with r = a (1 - e^2)/(1 + e cos f). The turns by the argument w, the inclination i about the line of nodes and the node angle N give the line of sight z = r sin u sin i, u = w + f (see sky_offset_north_arcsec). The time derivative is dz/dt = sin i (r' sin u + r u' cos u) with u' = df/dt. Kepler's second law gives r^2 df/dt = sqrt(G M a (1 - e^2)) = h. From r = p/(1 + e cos f), p = a (1 - e^2), follows dr/dt = r^2 e sin f (df/dt)/p = e h sin f / p. Thus dz/dt = (sin i h / p) (e sin f sin u + (p/r) cos u) = (sin i h/p) (e sin f sin u + (1 + e cos f) cos u). With u = w + f: e sin f sin(w + f) + e cos f cos(w + f) = e cos w and cos(w + f) remains, so dz/dt = (sin i h / p) (cos(w + f) + e cos w). Here h/p = sqrt(G M/(a (1 - e^2))), thus v = K (cos(w + f) + e cos w), K = sin i sqrt(G M/(a (1 - e^2))), which the code divides by 1000 for km/s. The test orbit_velocity_is_the_time_derivative_of_the_line_of_sight in tests/citation_values.rs checks v by central differences of the Roemer position.

## schwarzschild_precession_rad

What it calculates: The advance of the pericentre in one orbit.
Equation: d = 6 pi G M / (c^2 a (1 - e^2)).
Steps in the code: Checks the arguments; evaluates the formula.
Range and errors: mass and a above 0, 0 <= e < 1. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: the orbit in the Schwarzschild metric with u = 1/r obeys u'' + u = G M/h^2 + 3 G M u^2/c^2 (the prime is the derivative with respect to the angle phi, h the specific angular momentum). The Newtonian orbit is u0 = (G M/h^2)(1 + e cos p). Put u0 in the small term: 3 G M u0^2/c^2 = 3 (G M)^3 (1 + 2 e cos p + e^2 cos^2 p)/(c^2 h^4). Only the term 6 (G M)^3 e cos p/(c^2 h^4) is resonant with the left side (the frequency 1); the other terms give bounded corrections. The equation u'' + u = A cos p has the solution (A/2) p sin p, so the secular part is u1 = 3 (G M)^3 e p sin p/(c^2 h^4) = (G M e/h^2) (3 (G M)^2/(c^2 h^2)) p sin p. Then u = (G M/h^2) (1 + e cos(p (1 - d')) ) with d' = 3 (G M)^2/(c^2 h^2) to the first order, because cos(p - d' p) = cos p + d' p sin p. The pericentre returns after the angle p = 2 pi/(1 - d'), so it advances by 2 pi d' = 6 pi (G M)^2/(c^2 h^2) in one turn. With h^2 = G M a (1 - e^2) this is 6 pi G M/(c^2 a (1 - e^2)), the form of the code. The test orbit_redshift_and_precession_have_the_derived_form in tests/citation_values.rs compares the value with 6 pi (G M)^2/(c^2 h^2).

## relativistic_redshift

What it calculates: The gravitational redshift plus the transverse Doppler term.
Equation: z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2 a)), with v^2 = G M (2/r - 1/a).
Steps in the code: Solves for r from E, evaluates the sum.
Range and errors: mass and a above 0, 0 <= e < 1. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Redshift to the order 1/c^2 is the sum of the gravitational term G M/(r c^2) (the potential at the radius r of the star) and the transverse Doppler term v^2/(2 c^2). The vis-viva equation of the Kepler orbit gives v^2 = G M (2/r - 1/a). Thus z = G M/(r c^2) + G M (2/r - 1/a)/(2 c^2) = (G M/c^2) (1/r + 1/r - 1/(2 a)) = (G M/c^2) (2/r - 1/(2 a)). The code writes r = a q with q = 1 - e cos E, so z = k (2/q - 1/2) with k = G M/(c^2 a). The test orbit_redshift_and_precession_have_the_derived_form in tests/citation_values.rs compares with the two terms.

## roemer_delay_s

What it calculates: The light travel time z / c from the position along the line of sight.
Equation: delay = z / c at the time of emission.
Steps in the code: Solves Kepler's equation, forms the position along the line of sight, divides by c.
Range and errors: see the module documentation. Errors: OutOfRange; NotFinite.
Source or derivation: stairs2003, Eq. (8), p. 11 of the arXiv PDF, with the two relativistic deformations set to 0: x sin w (cos E - e) + x sqrt(1 - e^2) cos w sin E, x = a sin i / c. The code has the same sign (positive line of sight z = r sin(w + f) sin i is a delay), and the form follows from r sin(w + f) = a ((cos E - e) sin w + sqrt(1 - e^2) sin E cos w). The test orbit_forms_match_the_printed_equations in tests/citation_values.rs compares the value.

## shapiro_delay_s

What it calculates: The extra light travel time in the field of the black hole, first order.
Equation: delay = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)).
Steps in the code: Evaluates the argument of the logarithm; when it is 0 or less the result is NotFinite.
Range and errors: see the module documentation. Errors: OutOfRange; NotFinite.
Source or derivation: stairs2003, Eq. (10), p. 11 of the arXiv PDF: -2 r ln(1 - e cos E - s (sin w (cos E - e) + sqrt(1 - e^2) cos w sin E)), r = G M / c^3 (range), s = sin i (shape in general relativity). The code has the same form with r = G M / c^3 and s = sin i. The test orbit_forms_match_the_printed_equations in tests/citation_values.rs compares the value.
