package blackhole

import "math"

// The functions of the gw module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go.

const megaparsec = 1000000

func evalGwFrequencyHz(s *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "orbital_period_yr"); err != nil {
		return eval{}, err
	}
	if err := notNegative(x[1], "redshift"); err != nil {
		return eval{}, err
	}
	yr := s.konst("julian_year")
	v := 2 / (x[0] * yr.Value * (1 + x[1]))
	return eval{v, []float64{-v / x[0], -v / (1 + x[1])}, svar(v, term{-1, yr}), []limit{{"orbital_period_yr", 0, posInf()}, {"redshift", 0, posInf()}}, nil},
		nil
}

func evalStrainAmplitudeFaceOn(s *Settings, x []float64) (eval, error) {
	for i, name := range []string{"chirp_mass_msun", "gw_frequency_hz", "distance_mpc"} {
		if err := positive(x[i], name); err != nil {
			return eval{}, err
		}
	}
	gms, c, pc := s.konst("solar_mass_parameter"), s.konst("speed_of_light"), s.konst("parsec")
	five, two := ratio(5, 3), ratio(2, 3)
	gm := math.Pow(gms.Value*x[0], five)
	pf := math.Pow(math.Pi*x[1], two)
	c2 := c.Value * c.Value
	v := 4 * gm * pf / (c2 * c2 * x[2] * megaparsec * pc.Value)
	return eval{v, []float64{v * five / x[0], v * two / x[1], -v / x[2]}, svar(v, term{five, gms}, term{-4, c}, term{-1, pc}), []limit{{"chirp_mass_msun", 0, posInf()}, {"gw_frequency_hz", 0, posInf()}, {"distance_mpc", 0, posInf()}}, nil},

		nil
}

func evalBackgroundCharacteristicStrain(_ *Settings, x []float64) (eval, error) {
	for i, name := range []string{"frequency_hz", "amplitude", "reference_frequency_hz"} {
		if err := positive(x[i], name); err != nil {
			return eval{}, err
		}
	}
	if err := check(finiteNumber(x[3]), "spectral_exponent"); err != nil {
		return eval{}, err
	}
	q := x[0] / x[2]
	v := x[1] * math.Pow(q, x[3])
	return eval{v, []float64{x[3] * v / x[0], v / x[1], -x[3] * v / x[2], v * math.Log(q)}, 0, []limit{{"frequency_hz", 0, posInf()}, {"amplitude", 0, posInf()}, {"reference_frequency_hz", 0, posInf()},
			{"spectral_exponent", math.Inf(-1), posInf()}}, nil},

		nil
}

func evalHellingsDowns(_ *Settings, x []float64) (eval, error) {
	t := x[0]
	if err := check(finiteNumber(t) && t >= 0 && t <= math.Pi, "separation_rad"); err != nil {
		return eval{}, err
	}
	sh := math.Sin(t / 2)
	xx := sh * sh
	v, grad := ratio(1, 2), float64(0)
	if xx != 0 {
		lnx := math.Log(xx)
		v = ratio(1, 2) - xx/4 + ratio(3, 2)*xx*lnx
		if xx != 1 {
			grad = (-ratio(1, 4) + ratio(3, 2)*(lnx+1)) * (sh * math.Cos(t/2))
		}
	}
	return eval{v, []float64{grad}, 0, []limit{{"separation_rad", 0, math.Pi}}, nil}, nil
}
