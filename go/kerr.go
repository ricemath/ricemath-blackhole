package blackhole

import "math"

// The functions of the Kerr module: evaluation with the exact gradient. The forms of each function
// (plain, with settings, _u, Propagate) are in forms_kerr_gen.go.

func spinOK(spin float64) error { return check(finiteNumber(spin) && spin >= -1 && spin <= 1, "spin") }

func massOK(m float64) error { return positive(m, "mass_msun") }

func aboveOK(spin, r float64) error {
	if err := spinOK(spin); err != nil {
		return err
	}
	return check(finiteNumber(r) && r > photonRadius(spin), "radius_rg")
}

func photonRadius(a float64) float64 {
	if a == 1 {
		return 1
	}
	return 2 * (1 + math.Cos(ratio(2, 3)*math.Acos(-a)))
}

func photonSlope(a float64) float64 {
	switch a {
	case 1:
		return math.Inf(-1)
	case -1:
		return ratio(-8, 9)
	}
	return -ratio(4, 3) * math.Sin(ratio(2, 3)*math.Acos(-a)) / math.Sqrt((1-a)*(1+a))
}

func iscoRadius(a float64) float64 {
	z1 := 1 + math.Cbrt((1-a)*(1+a))*(math.Cbrt(1+a)+math.Cbrt(1-a))
	z2 := math.Sqrt(3*a*a + z1*z1)
	sign := float64(1)
	if a < 0 {
		sign = -1
	}
	r := 3 + z2 - sign*math.Sqrt((3-z1)*(3+z1+2*z2))
	if math.Abs(a) <= ratio(99, 100) {
		// One Newton step on F = r^2 - 6 r + 8 a sqrt(r) - 3 a^2 restores the digits that 3 - Z1 loses near spin 0.
		x := math.Sqrt(r)
		f := r*r - 6*r + 8*a*x - 3*a*a
		if df := 2*r - 6 + 4*a/x; df != 0 {
			r -= f / df
		}
	}
	return r
}

func iscoSlope(a float64) float64 {
	if a == 1 {
		return math.Inf(-1)
	}
	r := iscoRadius(a)
	x := math.Sqrt(r)
	return -(8*x - 6*a) / (2*r - 6 + 4*a/x)
}

func efficiencyOf(a float64) float64 {
	q := ratio(2, 3) / iscoRadius(a)
	return q / (1 + math.Sqrt(1-q))
}

func orbitalOf(s *Settings, m, a, r float64) float64 {
	c := s.setting("constants.speed_of_light").Value
	gm := s.setting("constants.solar_mass_parameter").Value * m
	return c * c * c / (2 * math.Pi * gm) / (r*math.Sqrt(r) + a)
}

// frequencyTerms is the variance of a result that goes as (G M)^-1 c^3.
func frequencyTerms(s *Settings, v float64) float64 {
	return svar(v, term{-1, s.setting("constants.solar_mass_parameter")}, term{3, s.setting("constants.speed_of_light")})
}

func evalGravitationalRadius(s *Settings, x []float64) (eval, error) {
	if err := massOK(x[0]); err != nil {
		return eval{}, err
	}
	gm, c := s.setting("constants.solar_mass_parameter"), s.setting("constants.speed_of_light")
	v := gm.Value * x[0] / (c.Value * c.Value)
	return eval{v, []float64{v / x[0]}, svar(v, term{1, gm}, term{-2, c}), []limit{{"mass_msun", 0, posInf()}}, nil}, nil
}

func evalHorizonRadiusRg(_ *Settings, x []float64) (eval, error) {
	a := x[0]
	if err := spinOK(a); err != nil {
		return eval{}, err
	}
	d := -a / math.Sqrt((1-a)*(1+a))
	return eval{1 + math.Sqrt((1-a)*(1+a)), []float64{d}, 0, []limit{{"spin", -1, 1}}, nil}, nil
}

func evalIscoRadiusRg(_ *Settings, x []float64) (eval, error) {
	if err := spinOK(x[0]); err != nil {
		return eval{}, err
	}
	return eval{iscoRadius(x[0]), []float64{iscoSlope(x[0])}, 0, []limit{{"spin", -1, 1}}, nil}, nil
}

func evalPhotonOrbitRadiusRg(_ *Settings, x []float64) (eval, error) {
	if err := spinOK(x[0]); err != nil {
		return eval{}, err
	}
	return eval{photonRadius(x[0]), []float64{photonSlope(x[0])}, 0, []limit{{"spin", -1, 1}}, nil}, nil
}

func evalOrbitSpecificEnergy(_ *Settings, x []float64) (eval, error) {
	a, r := x[0], x[1]
	if err := aboveOK(a, r); err != nil {
		return eval{}, err
	}
	sq := math.Sqrt(r)
	n, d := r*sq-2*sq+a, r*sq-3*sq+2*a
	p := r * math.Sqrt(sq) / sq // r^(3/4)
	sd := math.Sqrt(d)
	dn, dd := ratio(3, 2)*sq-1/sq, ratio(3, 2)*sq-ratio(3, 2)/sq
	da := (d - n) / (p * d * sd)
	dr := dn/(p*sd) - ratio(3, 4)*n/(p*r*sd) - ratio(1, 2)*n*dd/(p*d*sd)
	return eval{n / (p * sd), []float64{da, dr}, 0, []limit{{"spin", -1, 1}, {"radius_rg", photonRadius(a), posInf()}}, nil},
		nil
}

func evalIscoEfficiency(_ *Settings, x []float64) (eval, error) {
	a := x[0]
	if err := spinOK(a); err != nil {
		return eval{}, err
	}
	d := math.Inf(1)
	if a != 1 {
		r := iscoRadius(a)
		q := ratio(2, 3) / r
		d = (ratio(1, 2) / math.Sqrt(1-q)) * (-q / r) * iscoSlope(a)
	}
	return eval{efficiencyOf(a), []float64{d}, 0, []limit{{"spin", -1, 1}}, nil}, nil
}

func evalOrbitalFrequencyHz(s *Settings, x []float64) (eval, error) {
	m, a, r := x[0], x[1], x[2]
	if err := massOK(m); err != nil {
		return eval{}, err
	}
	if err := aboveOK(a, r); err != nil {
		return eval{}, err
	}
	g := orbitalOf(s, m, a, r)
	den := r*math.Sqrt(r) + a
	return eval{g, []float64{-g / m, -g / den, -g * ratio(3, 2) * math.Sqrt(r) / den}, frequencyTerms(s, g), []limit{{"mass_msun", 0, posInf()}, {"spin", -1, 1}, {"radius_rg", photonRadius(a), posInf()}}, nil},
		nil
}

// epicyclic is the common part of the two epicyclic frequencies: q is the squared ratio to the orbital
// frequency, dqa and dqr its derivatives, lo the lower limit of the radius.
func epicyclic(s *Settings, x []float64, q, dqa, dqr, lo float64) eval {
	m, a, r := x[0], x[1], x[2]
	g := orbitalOf(s, m, a, r)
	lim := []limit{{"mass_msun", 0, posInf()}, {"spin", -1, 1}, {"radius_rg", lo, posInf()}}
	if q <= 0 {
		return eval{0, []float64{0, posInf(), posInf()}, frequencyTerms(s, 0), lim, nil}
	}
	v := g * math.Sqrt(q)
	den := r*math.Sqrt(r) + a
	sq := math.Sqrt(q)
	return eval{v, []float64{-v / m, -g/den*sq + g*dqa/(2*sq), -g*ratio(3, 2)*math.Sqrt(r)/den*sq + g*dqr/(2*sq)}, frequencyTerms(s, v), lim, nil}

}

func evalRadialEpicyclicFrequencyHz(s *Settings, x []float64) (eval, error) {
	m, a, r := x[0], x[1], x[2]
	if err := massOK(m); err != nil {
		return eval{}, err
	}
	if err := spinOK(a); err != nil {
		return eval{}, err
	}
	isco := iscoRadius(a)
	if err := check(finiteNumber(r) && r >= isco, "radius_rg"); err != nil {
		return eval{}, err
	}
	q := 1 - 6/r + 8*a/(r*math.Sqrt(r)) - 3*a*a/(r*r)
	if r == isco {
		q = 0
	}
	dqa := 8/(r*math.Sqrt(r)) - 6*a/(r*r)
	dqr := 6/(r*r) - 12*a/(r*r*math.Sqrt(r)) + 6*a*a/(r*r*r)
	return epicyclic(s, x, q, dqa, dqr, isco), nil
}

func evalVerticalEpicyclicFrequencyHz(s *Settings, x []float64) (eval, error) {
	m, a, r := x[0], x[1], x[2]
	if err := massOK(m); err != nil {
		return eval{}, err
	}
	if err := aboveOK(a, r); err != nil {
		return eval{}, err
	}
	q := 1 - 4*a/(r*math.Sqrt(r)) + 3*a*a/(r*r)
	dqa := -4/(r*math.Sqrt(r)) + 6*a/(r*r)
	dqr := 6*a/(r*r*math.Sqrt(r)) - 6*a*a/(r*r*r)
	return epicyclic(s, x, math.Max(q, 0), dqa, dqr, photonRadius(a)), nil
}

func evalSpinFromIscoEfficiency(_ *Settings, x []float64) (eval, error) {
	eta := x[0]
	eps := math.Nextafter(1, 2) - 1
	lo := 1 - math.Sqrt(ratio(25, 27)) - 8*eps
	hi := 1 - math.Sqrt(ratio(1, 3)) + 8*eps
	if err := check(finiteNumber(eta) && eta >= lo && eta <= hi, "efficiency"); err != nil {
		return eval{}, err
	}
	r := 2 / (3 * eta * (2 - eta))
	s := math.Sqrt(math.Max(3*r-2, 0))
	v := math.Max(-1, math.Min(1, math.Sqrt(r)*(4-s)/3))
	dr := -r * 2 * (1 - eta) / (eta * (2 - eta))
	d := ((4-s)/(6*math.Sqrt(r)) - math.Sqrt(r)/(2*s)) * dr
	return eval{v, []float64{d}, 0, []limit{{"efficiency", lo, hi}}, nil}, nil
}
