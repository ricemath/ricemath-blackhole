package blackhole

import "math"

// The functions of the binary module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go.

func eccentricityOK(e float64) error {
	return check(finiteNumber(e) && e >= 0 && e < 1, "eccentricity")
}

func evalChirpMassMsun(_ *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "mass1_msun"); err != nil {
		return eval{}, err
	}
	if err := positive(x[1], "mass2_msun"); err != nil {
		return eval{}, err
	}
	m1, m2 := x[0], x[1]
	big := m1 + m2
	three, one := ratio(3, 5), ratio(1, 5)
	v := math.Pow(m1*m2, three) / math.Pow(big, one)
	d := func(m float64) float64 { return v * (three/m - one/big) }
	return eval{v, []float64{d(m1), d(m2)}, 0, []limit{{"mass1_msun", 0, posInf()}, {"mass2_msun", 0, posInf()}}, nil}, nil
}

func evalEccentricityEnhancement(_ *Settings, x []float64) (eval, error) {
	e := x[0]
	if err := eccentricityOK(e); err != nil {
		return eval{}, err
	}
	e2 := e * e
	g := 1 - e2
	num := 1 + ratio(73, 24)*e2 + ratio(37, 96)*e2*e2
	dnum := ratio(73, 12)*e + ratio(37, 24)*e2*e
	den := math.Pow(g, ratio(7, 2))
	v := num / den
	return eval{v, []float64{dnum/den + 7*e*v/g}, 0, []limit{{"eccentricity", 0, 1}}, nil}, nil
}

func evalMergerTimeYr(s *Settings, x []float64) (eval, error) {
	m1, m2, a, e := x[0], x[1], x[2], x[3]
	for _, c := range []error{positive(m1, "mass1_msun"), positive(m2, "mass2_msun"),
		positive(a, "semi_major_axis_pc"), eccentricityOK(e)} {
		if c != nil {
			return eval{}, c
		}
	}
	type pair struct{ coefficient, exponent Measured }
	var terms []pair
	for _, n := range []string{"1", "2", "3"} {
		p := pair{s.setting("eccentric_merger_time.coefficient_" + n), s.setting("eccentric_merger_time.exponent_" + n)}
		if !(finiteNumber(p.coefficient.Value) && p.coefficient.Value >= 0 && finiteNumber(p.exponent.Value) && p.exponent.Value > 0) {
			return eval{}, outOfRange("eccentric_merger_time")
		}
		terms = append(terms, p)
	}
	gms, c, pc, yr := s.konst("solar_mass_parameter"), s.konst("speed_of_light"), s.konst("parsec"), s.konst("julian_year")
	big := m1 + m2
	am := a * pc.Value
	c2, a2 := c.Value*c.Value, am*am
	tc := ratio(5, 256) * (c2 * c2 * c.Value) * (a2 * a2) / (gms.Value * gms.Value * gms.Value * m1 * m2 * big) / yr.Value
	g := 1 - e*e
	g72 := math.Pow(g, ratio(7, 2))
	f, df, setVar := float64(1), float64(0), float64(0)
	if e > 0 {
		lne := math.Log(e)
		for _, p := range terms {
			en := math.Pow(e, p.exponent.Value)
			f += p.coefficient.Value * en
			df += p.coefficient.Value * p.exponent.Value * en / e
			dc := tc * en * g72 * p.coefficient.SD
			dn := tc * p.coefficient.Value * en * lne * g72 * p.exponent.SD
			setVar += dc*dc + dn*dn
		}
	}
	v := tc * f * g72
	grad := []float64{-v * (1/m1 + 1/big), -v * (1/m2 + 1/big), 4 * v / a, v * (df/f - 7*e/g)}
	e0 := eval{v, grad, svar(v, term{-3, gms}, term{5, c}, term{4, pc}, term{-1, yr}) + setVar,
		[]limit{{"mass1_msun", 0, posInf()}, {"mass2_msun", 0, posInf()}, {"semi_major_axis_pc", 0, posInf()}, {"eccentricity", 0, 1}}, nil}
	// An eccentricity outside the range where the calibration set was fitted gives the warning.
	if e > s.setting("eccentric_merger_time.valid_max.eccentricity").Value || e < s.setting("eccentric_merger_time.valid_min.eccentricity").Value {
		e0.warn = &Warning{Kind: "outside_calibration", Input: "eccentricity"}
	}
	return e0, nil
}

func evalStellarHardeningTimeYr(s *Settings, x []float64) (eval, error) {
	a, rho, sigma, h := x[0], x[1], x[2], x[3]
	for _, c := range []error{positive(a, "semi_major_axis_pc"), positive(rho, "stellar_density_msun_pc3"),
		positive(sigma, "velocity_dispersion_km_s"), positive(h, "hardening_rate")} {
		if c != nil {
			return eval{}, c
		}
	}
	gms, pc, yr := s.konst("solar_mass_parameter"), s.konst("parsec"), s.konst("julian_year")
	v := sigma * 1000 * pc.Value * pc.Value / (gms.Value * rho * h * a) / yr.Value
	return eval{v, []float64{-v / a, -v / rho, v / sigma, -v / h}, svar(v, term{-1, gms}, term{2, pc}, term{-1, yr}), []limit{{"semi_major_axis_pc", 0, posInf()}, {"stellar_density_msun_pc3", 0, posInf()},
			{"velocity_dispersion_km_s", 0, posInf()}, {"hardening_rate", 0, posInf()}}, nil},

		nil
}
