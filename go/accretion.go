package blackhole

import "math"

// The functions of the accretion module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go.

const (
	ergPerWatt   = 10000000
	seriesTerms  = 12
	seriesBelowN = 1
	seriesBelowD = 100
)

func (s *Settings) konst(name string) Measured { return s.setting("constants." + name) }

func settingMuE(s *Settings) (float64, error) {
	v := s.setting("electron_mean_molecular_weight").Value
	return v, check(finiteNumber(v) && v >= 1 && v <= ratio(5, 2), "electron_mean_molecular_weight")
}

func settingEfficiency(s *Settings) (float64, error) {
	v := s.setting("eddington_rate_efficiency").Value
	return v, unitInterval(v, "eddington_rate_efficiency")
}

func evalEddingtonLuminosityErgS(s *Settings, x []float64) (eval, error) {
	m := x[0]
	if err := positive(m, "mass_msun"); err != nil {
		return eval{}, err
	}
	muE, err := settingMuE(s)
	if err != nil {
		return eval{}, err
	}
	gm, mp, c, sigma := s.konst("solar_mass_parameter"), s.konst("proton_mass"), s.konst("speed_of_light"), s.konst("thomson_cross_section")
	v := 4 * math.Pi * gm.Value * m * mp.Value * c.Value * muE / sigma.Value * ergPerWatt
	return eval{v, []float64{v / m}, svar(v, term{1, gm}, term{1, mp}, term{1, c}, term{-1, sigma},
			term{1, s.setting("electron_mean_molecular_weight")}), []limit{{"mass_msun", 0, posInf()}}, nil},
		nil
}

func evalEddingtonAccretionRateMsunYr(s *Settings, x []float64) (eval, error) {
	m := x[0]
	if err := positive(m, "mass_msun"); err != nil {
		return eval{}, err
	}
	muE, err := settingMuE(s)
	if err != nil {
		return eval{}, err
	}
	eta, err := settingEfficiency(s)
	if err != nil {
		return eval{}, err
	}
	g, gm, mp, c := s.konst("gravitational_constant"), s.konst("solar_mass_parameter"), s.konst("proton_mass"), s.konst("speed_of_light")
	sigma, yr := s.konst("thomson_cross_section"), s.konst("julian_year")
	watt := 4 * math.Pi * gm.Value * m * mp.Value * c.Value * muE / sigma.Value
	v := watt / (eta * c.Value * c.Value) * yr.Value / s.solarMass().Value
	return eval{v, []float64{v / m}, svar(v, term{1, g}, term{1, mp}, term{-1, c}, term{-1, sigma}, term{1, yr},
			term{1, s.setting("electron_mean_molecular_weight")}, term{-1, s.setting("eddington_rate_efficiency")}), []limit{{"mass_msun", 0, posInf()}}, nil},

		nil
}

// thinDisc gives the flux of the steady thin disc and its four partial derivatives.
func thinDisc(s *Settings, x []float64) (flux float64, grad []float64, err error) {
	m, mdot, r, rin := x[0], x[1], x[2], x[3]
	if err = positive(m, "mass_msun"); err != nil {
		return
	}
	if err = notNegative(mdot, "accretion_rate_msun_yr"); err != nil {
		return
	}
	if err = check(finiteNumber(rin) && rin >= 1, "inner_radius_rg"); err != nil {
		return
	}
	if err = check(finiteNumber(r) && r >= rin, "radius_rg"); err != nil {
		return
	}
	gm, c := s.konst("solar_mass_parameter").Value*m, s.konst("speed_of_light").Value
	radius := r * gm / (c * c)
	perRate := 3 * gm * (s.solarMass().Value / s.konst("julian_year").Value) / (8 * math.Pi * radius * radius * radius)
	base := perRate * mdot
	sq := math.Sqrt(rin / r)
	oneMinus := (r - rin) / (r * (1 + sq))
	flux = base * oneMinus
	grad = []float64{-2 * flux / m, perRate * oneMinus, base * (ratio(7, 2)*sq - 3) / r, -base / (2 * sq * r)}
	return
}

func discLimits(rin float64) []limit {
	return []limit{{"mass_msun", 0, posInf()}, {"accretion_rate_msun_yr", 0, posInf()},
		{"radius_rg", rin, posInf()}, {"inner_radius_rg", 1, posInf()}}
}

func evalThinDiscFlux(s *Settings, x []float64) (eval, error) {
	flux, grad, err := thinDisc(s, x)
	if err != nil {
		return eval{}, err
	}
	return eval{flux, grad, svar(flux, term{-1, s.konst("solar_mass_parameter")}, term{6, s.konst("speed_of_light")},
			term{-1, s.konst("gravitational_constant")}, term{-1, s.konst("julian_year")}), discLimits(x[3]), nil},
		nil
}

func evalThinDiscTemperature(s *Settings, x []float64) (eval, error) {
	flux, fg, err := thinDisc(s, x)
	if err != nil {
		return eval{}, err
	}
	sb := s.konst("stefan_boltzmann_constant")
	t := math.Sqrt(math.Sqrt(flux / sb.Value))
	grad := make([]float64, 4)
	if flux > 0 {
		for i := range grad {
			grad[i] = t / (4 * flux) * fg[i]
		}
	} else {
		if x[1] == 0 {
			grad[1] = posInf()
		}
		if x[2] == x[3] {
			grad[2], grad[3] = posInf(), math.Inf(-1)
		}
	}
	return eval{t, grad, svar(t, term{-ratio(1, 4), s.konst("solar_mass_parameter")}, term{ratio(3, 2), s.konst("speed_of_light")},
			term{-ratio(1, 4), s.konst("gravitational_constant")}, term{-ratio(1, 4), s.konst("julian_year")}, term{-ratio(1, 4), sb}), discLimits(x[3]), nil},

		nil
}

func evalDiscViscousTimeYr(s *Settings, x []float64) (eval, error) {
	m, r, alpha, h := x[0], x[1], x[2], x[3]
	for _, c := range []error{positive(m, "mass_msun"), positive(r, "radius_rg"),
		unitInterval(alpha, "viscosity_alpha"), unitInterval(h, "aspect_ratio")} {
		if c != nil {
			return eval{}, c
		}
	}
	gm, c, yr := s.konst("solar_mass_parameter"), s.konst("speed_of_light"), s.konst("julian_year")
	t := r * math.Sqrt(r) * gm.Value * m / (alpha * h * h * c.Value * c.Value * c.Value) / yr.Value
	return eval{t, []float64{t / m, ratio(3, 2) * t / r, -t / alpha, -2 * t / h}, svar(t, term{1, gm}, term{-3, c}, term{-1, yr}), []limit{{"mass_msun", 0, posInf()}, {"radius_rg", 0, posInf()}, {"viscosity_alpha", 0, 1}, {"aspect_ratio", 0, 1}}, nil},

		nil
}

func evalToomreQGas(s *Settings, x []float64) (eval, error) {
	for i, name := range []string{"sound_speed", "epicyclic_frequency", "surface_density"} {
		if err := positive(x[i], name); err != nil {
			return eval{}, err
		}
	}
	g := s.konst("gravitational_constant")
	q := x[0] * x[1] / (math.Pi * g.Value * x[2])
	return eval{q, []float64{q / x[0], q / x[1], -q / x[2]}, svar(q, term{-1, g}), []limit{{"sound_speed", 0, posInf()}, {"epicyclic_frequency", 0, posInf()}, {"surface_density", 0, posInf()}}, nil},
		nil
}

func evalBondiRadius(s *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "mass_msun"); err != nil {
		return eval{}, err
	}
	if err := positive(x[1], "sound_speed"); err != nil {
		return eval{}, err
	}
	factor := s.setting("bondi_radius_factor")
	if err := check(finiteNumber(factor.Value) && factor.Value >= 1 && factor.Value <= 2, "bondi_radius_factor"); err != nil {
		return eval{}, err
	}
	gm := s.konst("solar_mass_parameter")
	v := factor.Value * gm.Value * x[0] / (x[1] * x[1])
	return eval{v, []float64{v / x[0], -2 * v / x[1]}, svar(v, term{1, gm}, term{1, factor}), []limit{{"mass_msun", 0, posInf()}, {"sound_speed", 0, posInf()}}, nil},
		nil
}

// bondiEigen gives the eigenvalue of the Bondi problem and the derivative of its logarithm.
func bondiEigen(gamma float64) (lambda, dln float64, err error) {
	top := ratio(5, 3)
	if err = check(finiteNumber(gamma) && gamma >= 1 && gamma <= top, "adiabatic_index"); err != nil {
		return
	}
	if gamma >= top {
		return ratio(1, 4), math.Inf(-1), nil
	}
	d := gamma - 1
	ln2 := math.Log(2)
	if d < ratio(seriesBelowN, seriesBelowD) {
		x := ratio(3, 2) * d
		sum, ds, p := float64(0), float64(0), float64(1)
		for j := 1; j <= seriesTerms; j++ {
			jf := float64(j)
			ds += p / (jf + 1)
			p *= x
			sum += p / (jf * (jf + 1))
		}
		return math.Exp(ratio(3, 2) - 2*ln2 - ratio(3, 2)*sum), -ratio(9, 4) * ds, nil
	}
	l := math.Log1p(-ratio(3, 2) * d)
	return math.Exp(-2*ln2 - (2-3*d)*l/(2*d)), (3*d + 2*l) / (2 * d * d), nil
}

func evalBondiEigenvalue(_ *Settings, x []float64) (eval, error) {
	lambda, dln, err := bondiEigen(x[0])
	if err != nil {
		return eval{}, err
	}
	grad := lambda * dln
	if x[0] >= ratio(5, 3) {
		grad = math.Inf(-1)
	}
	return eval{lambda, []float64{grad}, 0, []limit{{"adiabatic_index", 1, ratio(5, 3)}}, nil}, nil
}

func evalBondiAccretionRateMsunYr(s *Settings, x []float64) (eval, error) {
	m, rho, cs, gamma := x[0], x[1], x[2], x[3]
	for _, c := range []error{positive(m, "mass_msun"), positive(rho, "density"), positive(cs, "sound_speed")} {
		if c != nil {
			return eval{}, c
		}
	}
	lambda, dln, err := bondiEigen(gamma)
	if err != nil {
		return eval{}, err
	}
	gmS, g, yr := s.konst("solar_mass_parameter"), s.konst("gravitational_constant"), s.konst("julian_year")
	gm := gmS.Value * m
	v := 4 * math.Pi * lambda * gm * gm * rho / (cs * cs * cs) * yr.Value / s.solarMass().Value
	return eval{v, []float64{2 * v / m, v / rho, -3 * v / cs, v * dln}, svar(v, term{1, gmS}, term{1, g}, term{1, yr}), []limit{{"mass_msun", 0, posInf()}, {"density", 0, posInf()}, {"sound_speed", 0, posInf()}, {"adiabatic_index", 1, ratio(5, 3)}}, nil},
		nil
}

func evalBondiHoyleLyttletonRateMsunYr(s *Settings, x []float64) (eval, error) {
	m, rho, cs, u := x[0], x[1], x[2], x[3]
	for _, c := range []error{positive(m, "mass_msun"), positive(rho, "density"), positive(cs, "sound_speed"),
		notNegative(u, "relative_speed")} {
		if c != nil {
			return eval{}, c
		}
	}
	factor := s.setting("bondi_hoyle_factor")
	if err := check(finiteNumber(factor.Value) && factor.Value > 0 && factor.Value <= 4, "bondi_hoyle_factor"); err != nil {
		return eval{}, err
	}
	gmS, g, yr := s.konst("solar_mass_parameter"), s.konst("gravitational_constant"), s.konst("julian_year")
	gm := gmS.Value * m
	w := cs*cs + u*u
	v := factor.Value * math.Pi * gm * gm * rho / (w * math.Sqrt(w)) * yr.Value / s.solarMass().Value
	return eval{v, []float64{2 * v / m, v / rho, -3 * v * cs / w, -3 * v * u / w}, svar(v, term{1, gmS}, term{1, g}, term{1, yr}, term{1, factor}), []limit{{"mass_msun", 0, posInf()}, {"density", 0, posInf()}, {"sound_speed", 0, posInf()}, {"relative_speed", 0, posInf()}}, nil},

		nil
}
