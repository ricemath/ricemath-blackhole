package blackhole

import "math"

// The functions of the orbit module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go.

var epsilon = math.Nextafter(1, 2) - 1

func eccentricityRange(e float64) error { return eccentricityOK(e) }

func inclinationOK(i float64) error {
	return check(finiteNumber(i) && i >= 0 && i <= math.Pi, "inclination_rad")
}

func angleOK(v float64, argument string) error { return check(finiteNumber(v), argument) }

func kQ(e, ea float64) float64 {
	s := math.Sin(ea / 2)
	return (1 - e) + 2*e*s*s
}

// xMinusSin gives x - sin(x) without cancellation for small x.
func xMinusSin(x float64) float64 {
	if math.Abs(x) >= 1 {
		return x - math.Sin(x)
	}
	x2 := x * x
	term := x * x2 / 6
	sum := float64(0)
	for k := 1; k <= 14; k++ {
		sum += term
		kk := float64(2 * k)
		term *= -x2 / ((kk + 2) * (kk + 3))
	}
	return sum
}

func keplerLhs(e, ea float64) float64 { return (1-e)*ea + e*xMinusSin(ea) }

// newton solves the Kepler equation on [0, pi] with a bracket, so that it always converges.
func newton(x, e float64) (float64, error) {
	lo, hi := x, math.Min(x+e, math.Pi)
	ea := hi
	for i := 0; i < 100; i++ {
		g := keplerLhs(e, ea) - x
		if g > 0 {
			hi = ea
		} else if g < 0 {
			lo = ea
		} else {
			return ea, nil
		}
		if math.Abs(g) <= 8*epsilon*x {
			return ea, nil
		}
		next := ea - g/kQ(e, ea)
		if !(next > lo && next < hi) {
			next = (lo + hi) / 2
		}
		if math.Abs(next-ea) <= epsilon*math.Abs(next) {
			return next, nil
		}
		if mid := (lo + hi) / 2; mid <= lo || mid >= hi {
			return next, nil
		}
		ea = next
	}
	return 0, newError(KindNotFinite, "eccentric_anomaly_rad", "no solution", 0)
}

func solveKepler(m, e float64) (float64, error) {
	if err := angleOK(m, "mean_anomaly_rad"); err != nil {
		return 0, err
	}
	if err := eccentricityRange(e); err != nil {
		return 0, err
	}
	twoPi := 2 * math.Pi
	n := math.Round(m / twoPi)
	r := m - n*twoPi
	neg, x := false, r
	if r < 0 {
		neg, x = true, -r
	}
	var sol float64
	switch {
	case x == 0:
	case x >= math.Pi:
		sol = math.Pi
	default:
		var err error
		if sol, err = newton(x, e); err != nil {
			return 0, err
		}
	}
	if neg {
		sol = -sol
	}
	return sol + n*twoPi, nil
}

func trueAnomalyParts(e, ea float64) (f, dEa, dE float64) {
	s := math.Sqrt((1 - e) * (1 + e))
	b := e / (1 + s)
	se, ce := math.Sin(ea), math.Cos(ea)
	f = ea + 2*math.Atan(b*se/(1-b*ce))
	q := kQ(e, ea)
	return f, s / q, se / (q * s)
}

func evalOrbitalPeriodYr(s *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "mass_msun"); err != nil {
		return eval{}, err
	}
	if err := positive(x[1], "semi_major_axis_au"); err != nil {
		return eval{}, err
	}
	gms, au, yr := s.konst("solar_mass_parameter"), s.konst("astronomical_unit"), s.konst("julian_year")
	am := x[1] * au.Value
	value := 2 * math.Pi * math.Sqrt(am*am*am/(gms.Value*x[0])) / yr.Value
	half := ratio(1, 2)
	return eval{value, []float64{-half * value / x[0], 3 * half * value / x[1]},
		svar(value, term{-half, gms}, term{3 * half, au}, term{-1, yr}),
		[]limit{{"mass_msun", 0, posInf()}, {"semi_major_axis_au", 0, posInf()}}, nil}, nil
}

func evalEccentricAnomalyRad(_ *Settings, x []float64) (eval, error) {
	ea, err := solveKepler(x[0], x[1])
	if err != nil {
		return eval{}, err
	}
	q := kQ(x[1], ea)
	return eval{ea, []float64{1 / q, math.Sin(ea) / q}, 0,
		[]limit{{"mean_anomaly_rad", math.Inf(-1), posInf()}, {"eccentricity", 0, 1}}, nil}, nil
}

func evalTrueAnomalyRad(_ *Settings, x []float64) (eval, error) {
	if err := angleOK(x[0], "eccentric_anomaly_rad"); err != nil {
		return eval{}, err
	}
	if err := eccentricityRange(x[1]); err != nil {
		return eval{}, err
	}
	f, dEa, dE := trueAnomalyParts(x[1], x[0])
	if !finiteNumber(f) {
		return eval{}, newError(KindNotFinite, "result", "the result is not finite", 0)
	}
	return eval{f, []float64{dEa, dE}, 0,
		[]limit{{"eccentric_anomaly_rad", math.Inf(-1), posInf()}, {"eccentricity", 0, 1}}, nil}, nil
}

type position struct {
	value float64
	grad  []float64
}

// orbitPosition gives the north, east and line of sight positions and their gradients over
// (a, e, i, node, w, ea).
func orbitPosition(a, e, i, node, w, ea float64) [3]position {
	q := kQ(e, ea)
	r := a * q
	f, dfDea, dfDe := trueAnomalyParts(e, ea)
	u := w + f
	su, cu := math.Sin(u), math.Cos(u)
	sn, cn := math.Sin(node), math.Cos(node)
	si, ci := math.Sin(i), math.Cos(i)
	north := cn*cu - sn*su*ci
	east := sn*cu + cn*su*ci
	z := si * su
	drA, drE, drEa := q, -a*math.Cos(ea), a*e*math.Sin(ea)
	make := func(x, du, di, dnode float64) position {
		return position{r * x, []float64{drA * x, drE*x + r*du*dfDe, r * di, r * dnode, r * du, drEa*x + r*du*dfDea}}
	}
	return [3]position{
		make(north, -cn*su-sn*cu*ci, sn*su*si, -east),
		make(east, -sn*su+cn*cu*ci, -cn*su*si, north),
		make(z, si*cu, ci*su, 0),
	}
}

func skyLimits() []limit {
	return []limit{{"semi_major_axis_arcsec", 0, posInf()}, {"eccentricity", 0, 1}, {"inclination_rad", 0, math.Pi},
		{"node_rad", math.Inf(-1), posInf()}, {"pericentre_rad", math.Inf(-1), posInf()}, {"eccentric_anomaly_rad", math.Inf(-1), posInf()}}
}

func checkSky(x []float64) error {
	for _, c := range []error{positive(x[0], "semi_major_axis_arcsec"), eccentricityRange(x[1]), inclinationOK(x[2]),
		angleOK(x[3], "node_rad"), angleOK(x[4], "pericentre_rad"), angleOK(x[5], "eccentric_anomaly_rad")} {
		if c != nil {
			return c
		}
	}
	return nil
}

func evalSkyOffsetNorthArcsec(_ *Settings, x []float64) (eval, error) {
	if err := checkSky(x); err != nil {
		return eval{}, err
	}
	p := orbitPosition(x[0], x[1], x[2], x[3], x[4], x[5])[0]
	return eval{p.value, p.grad, 0, skyLimits(), nil}, nil
}

func evalSkyOffsetEastArcsec(_ *Settings, x []float64) (eval, error) {
	if err := checkSky(x); err != nil {
		return eval{}, err
	}
	p := orbitPosition(x[0], x[1], x[2], x[3], x[4], x[5])[1]
	return eval{p.value, p.grad, 0, skyLimits(), nil}, nil
}

func evalRadialVelocityKmS(s *Settings, x []float64) (eval, error) {
	for _, c := range []error{positive(x[0], "mass_msun"), positive(x[1], "semi_major_axis_au"), eccentricityRange(x[2]),
		inclinationOK(x[3]), angleOK(x[4], "pericentre_rad"), angleOK(x[5], "eccentric_anomaly_rad")} {
		if c != nil {
			return eval{}, c
		}
	}
	m, a, e, i, w, ea := x[0], x[1], x[2], x[3], x[4], x[5]
	gms, au := s.konst("solar_mass_parameter"), s.konst("astronomical_unit")
	g := (1 - e) * (1 + e)
	scale := math.Sqrt(gms.Value*m/(a*au.Value*g)) / metresPerKm
	f, dfDea, dfDe := trueAnomalyParts(e, ea)
	u := w + f
	si, ci := math.Sin(i), math.Cos(i)
	qq := math.Cos(u) + e*math.Cos(w)
	value := si * scale * qq
	half := ratio(1, 2)
	grad := []float64{half * value / m, -half * value / a,
		value*e/g + si*scale*(-math.Sin(u)*dfDe+math.Cos(w)),
		ci * scale * qq,
		si * scale * (-math.Sin(u) - e*math.Sin(w)),
		-si * scale * math.Sin(u) * dfDea}
	return eval{value, grad, svar(value, term{half, gms}, term{-half, au}),
		[]limit{{"mass_msun", 0, posInf()}, {"semi_major_axis_au", 0, posInf()}, {"eccentricity", 0, 1},
			{"inclination_rad", 0, math.Pi}, {"pericentre_rad", math.Inf(-1), posInf()}, {"eccentric_anomaly_rad", math.Inf(-1), posInf()}}, nil}, nil
}

func evalSchwarzschildPrecessionRad(s *Settings, x []float64) (eval, error) {
	for _, c := range []error{positive(x[0], "mass_msun"), positive(x[1], "semi_major_axis_au"), eccentricityRange(x[2])} {
		if c != nil {
			return eval{}, c
		}
	}
	gms, au, c := s.konst("solar_mass_parameter"), s.konst("astronomical_unit"), s.konst("speed_of_light")
	g := (1 - x[2]) * (1 + x[2])
	value := 6 * math.Pi * gms.Value * x[0] / (c.Value * c.Value * au.Value * x[1] * g)
	return eval{value, []float64{value / x[0], -value / x[1], 2 * x[2] * value / g},
		svar(value, term{1, gms}, term{-2, c}, term{-1, au}),
		[]limit{{"mass_msun", 0, posInf()}, {"semi_major_axis_au", 0, posInf()}, {"eccentricity", 0, 1}}, nil}, nil
}

func evalRelativisticRedshift(s *Settings, x []float64) (eval, error) {
	for _, c := range []error{positive(x[0], "mass_msun"), positive(x[1], "semi_major_axis_au"), eccentricityRange(x[2]),
		angleOK(x[3], "eccentric_anomaly_rad")} {
		if c != nil {
			return eval{}, c
		}
	}
	m, a, e, ea := x[0], x[1], x[2], x[3]
	gms, au, c := s.konst("solar_mass_parameter"), s.konst("astronomical_unit"), s.konst("speed_of_light")
	q := kQ(e, ea)
	k := gms.Value * m / (c.Value * c.Value * au.Value * a)
	value := k * (2/q - ratio(1, 2))
	return eval{value, []float64{value / m, -value / a, 2 * k * math.Cos(ea) / (q * q), -2 * k * e * math.Sin(ea) / (q * q)},
		svar(value, term{1, gms}, term{-2, c}, term{-1, au}),
		[]limit{{"mass_msun", 0, posInf()}, {"semi_major_axis_au", 0, posInf()}, {"eccentricity", 0, 1},
			{"eccentric_anomaly_rad", math.Inf(-1), posInf()}}, nil}, nil
}

func evalRoemerDelayS(s *Settings, x []float64) (eval, error) {
	for _, c := range []error{positive(x[0], "semi_major_axis_au"), eccentricityRange(x[1]), inclinationOK(x[2]),
		angleOK(x[3], "pericentre_rad"), angleOK(x[4], "eccentric_anomaly_rad")} {
		if c != nil {
			return eval{}, c
		}
	}
	au, c := s.konst("astronomical_unit"), s.konst("speed_of_light")
	p := orbitPosition(x[0], x[1], x[2], 0, x[3], x[4])[2]
	t := au.Value / c.Value
	value := p.value * t
	g := p.grad
	return eval{value, []float64{g[0] * t, g[1] * t, g[2] * t, g[4] * t, g[5] * t}, svar(value, term{1, au}, term{-1, c}),
		[]limit{{"semi_major_axis_au", 0, posInf()}, {"eccentricity", 0, 1}, {"inclination_rad", 0, math.Pi},
			{"pericentre_rad", math.Inf(-1), posInf()}, {"eccentric_anomaly_rad", math.Inf(-1), posInf()}}, nil}, nil
}

func evalShapiroDelayS(s *Settings, x []float64) (eval, error) {
	for _, c := range []error{positive(x[0], "mass_msun"), eccentricityRange(x[1]), inclinationOK(x[2]),
		angleOK(x[3], "pericentre_rad"), angleOK(x[4], "eccentric_anomaly_rad")} {
		if c != nil {
			return eval{}, c
		}
	}
	m, e, i, w, ea := x[0], x[1], x[2], x[3], x[4]
	gms, c := s.konst("solar_mass_parameter"), s.konst("speed_of_light")
	se, ce := math.Sin(ea), math.Cos(ea)
	sw, cw := math.Sin(w), math.Cos(w)
	si, ci := math.Sin(i), math.Cos(i)
	sq := math.Sqrt((1 - e) * (1 + e))
	q := kQ(e, ea)
	t := sq*se*cw + (ce-e)*sw
	arg := q - si*t
	if math.IsNaN(arg) || arg <= 0 {
		return eval{}, newError(KindNotFinite, "result", "the result is not finite", 0)
	}
	kk := 2 * gms.Value * m / (c.Value * c.Value * c.Value)
	value := -kk * math.Log(arg)
	d := []float64{-ce - si*(-e*se*cw/sq-sw), -ci * t, -si * (-sq*se*sw + (ce-e)*cw), e*se - si*(sq*ce*cw-se*sw)}
	f := -kk / arg
	return eval{value, []float64{value / m, f * d[0], f * d[1], f * d[2], f * d[3]}, svar(value, term{1, gms}, term{-3, c}),
		[]limit{{"mass_msun", 0, posInf()}, {"eccentricity", 0, 1}, {"inclination_rad", 0, math.Pi},
			{"pericentre_rad", math.Inf(-1), posInf()}, {"eccentric_anomaly_rad", math.Inf(-1), posInf()}}, nil}, nil
}
