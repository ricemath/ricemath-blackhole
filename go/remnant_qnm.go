package blackhole

import "math"

// The quasinormal mode functions of the remnant module. The mode is a named set of the setting
// quasinormal_mode (for example "berti06_l2_m2_n0"). They take a text argument, so the generator
// of forms_gen.go does not write them.

func spinFinalOK(j float64) error { return check(finiteNumber(j) && j >= 0 && j < 1, "spin_final") }

// modeSettings gives a copy of the settings with the mode set selected.
func modeSettings(s *Settings, key string) (*Settings, error) {
	c := *s
	if err := c.SetNamed("quasinormal_mode", key); err != nil {
		if e, ok := err.(*Error); ok {
			return nil, newError(e.Kind, "mode_key", e.Reason, 0)
		}
		return nil, err
	}
	return &c, nil
}

func modeCoefficients(s *Settings, n, first int, names ...string) ([]dual, []float64, error) {
	keys := make([]string, len(names))
	for i, name := range names {
		keys[i] = "quasinormal_mode." + name
	}
	return coeffs(s, n, first, keys...)
}

func markOutside(s *Settings, j float64, e *eval) {
	if j < s.setting("quasinormal_mode.valid_min.spin_final").Value || j > s.setting("quasinormal_mode.valid_max.spin_final").Value {
		e.warn = &Warning{Kind: "outside_calibration", Input: "spin_final"}
	}
}

func evalQnmFrequencyHz(s *Settings, x []float64) (eval, error) {
	if err := firstError(positive(x[0], "mass_final_msun"), spinFinalOK(x[1])); err != nil {
		return eval{}, err
	}
	const n = 7
	cf, sds, err := modeCoefficients(s, n, 2, "f1", "f2", "f3")
	if err != nil {
		return eval{}, err
	}
	c, gm := s.konst("speed_of_light"), s.konst("solar_mass_parameter")
	m, j := dseed(n, x[0], 0), dseed(n, x[1], 1)
	cd, gd := dseed(n, c.Value, 5), dseed(n, gm.Value, 6)
	big := cf[0].add(cf[1].mul(oneMinus(j).pow(cf[2])))
	value := big.mul(cd).mul(cd).mul(cd).div(gd.mul(m).times(2 * math.Pi))
	v := coefficientVar(value, 2, sds)
	for i, sd := range []float64{c.SD, gm.SD} {
		if sd > 0 {
			v += value.d[5+i] * value.d[5+i] * sd * sd
		}
	}
	e := eval{value.v, value.d[:2], v, []limit{{"mass_final_msun", 0, posInf()}, {"spin_final", 0, 1}}, nil}
	markOutside(s, x[1], &e)
	return e, nil
}

func evalQnmQualityFactor(s *Settings, x []float64) (eval, error) {
	if err := spinFinalOK(x[0]); err != nil {
		return eval{}, err
	}
	const n = 4
	cf, sds, err := modeCoefficients(s, n, 1, "q1", "q2", "q3")
	if err != nil {
		return eval{}, err
	}
	j := dseed(n, x[0], 0)
	value := cf[0].add(cf[1].mul(oneMinus(j).pow(cf[2])))
	e := eval{value.v, value.d[:1], coefficientVar(value, 1, sds), []limit{{"spin_final", 0, 1}}, nil}
	markOutside(s, x[0], &e)
	return e, nil
}

func (a dual) pow(y dual) dual {
	v := math.Pow(a.v, y.v)
	lx := math.Log(a.v)
	d := make([]float64, len(a.d))
	for i := range d {
		t := float64(0)
		if a.d[i] != 0 {
			t += y.v * a.d[i] / a.v
		}
		if y.d[i] != 0 {
			t += lx * y.d[i]
		}
		d[i] = v * t
	}
	return dual{v, d}
}

// withMode gives an evaluation function for the mode key.
func withMode(f evalFunc, key string) evalFunc {
	return func(s *Settings, x []float64) (eval, error) {
		c, err := modeSettings(s, key)
		if err != nil {
			return eval{}, err
		}
		return f(c, x)
	}
}

// QnmFrequencyHz is `remnant::qnm_frequency_hz`: the mode key (for example "berti06_l2_m2_n0"), the final mass
// in solar masses and the final spin, with the optional settings.
func QnmFrequencyHz(modeKey string, massFinalMsun, spinFinal float64, settings ...*Settings) (float64, error) {
	return callPlain(withMode(evalQnmFrequencyHz, modeKey), settingsOf(settings), massFinalMsun, spinFinal)
}

// QnmFrequencyHzU is `remnant::qnm_frequency_hz_u`.
func QnmFrequencyHzU(modeKey string, massFinalMsun, spinFinal Measured, settings ...*Settings) (Uncertain, error) {
	return callU(withMode(evalQnmFrequencyHz, modeKey), settingsOf(settings), massFinalMsun, spinFinal)
}

// QnmFrequencyHzPropagate is `remnant::qnm_frequency_hz_propagate`.
func QnmFrequencyHzPropagate(modeKey string, values, stdDevs []float64, correlation [][]float64, settings ...*Settings) (Propagated, error) {
	if err := needLen(2, values, stdDevs); err != nil {
		return Propagated{}, err
	}
	return callPropagate(withMode(evalQnmFrequencyHz, modeKey), settingsOf(settings), values, stdDevs, correlation)
}

// QnmQualityFactor is `remnant::qnm_quality_factor`: the mode key and the final spin.
func QnmQualityFactor(modeKey string, spinFinal float64, settings ...*Settings) (float64, error) {
	return callPlain(withMode(evalQnmQualityFactor, modeKey), settingsOf(settings), spinFinal)
}

// QnmQualityFactorU is `remnant::qnm_quality_factor_u`.
func QnmQualityFactorU(modeKey string, spinFinal Measured, settings ...*Settings) (Uncertain, error) {
	return callU(withMode(evalQnmQualityFactor, modeKey), settingsOf(settings), spinFinal)
}

// QnmQualityFactorPropagate is `remnant::qnm_quality_factor_propagate`.
func QnmQualityFactorPropagate(modeKey string, values, stdDevs []float64, correlation [][]float64, settings ...*Settings) (Propagated, error) {
	if err := needLen(1, values, stdDevs); err != nil {
		return Propagated{}, err
	}
	return callPropagate(withMode(evalQnmQualityFactor, modeKey), settingsOf(settings), values, stdDevs, correlation)
}
