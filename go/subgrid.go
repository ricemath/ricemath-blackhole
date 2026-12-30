package blackhole

import "math"

// The functions of the subgrid module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go. A function with two branches (a cap or a floor) gives the branch that is
// active; the seam rule of spec/uncertainty.md section 3 is not ported (see go/README.md).

// pick gives the lower (or the higher) of two branches; on a tie it gives the first.
func pick(a, b eval, takeMax bool) eval {
	if takeMax == (a.value >= b.value) || a.value == b.value {
		return a
	}
	return b
}

func evalCappedBondiRateMsunYr(s *Settings, x []float64) (eval, error) {
	boost := x[4]
	if err := positive(boost, "boost_factor"); err != nil {
		return eval{}, err
	}
	h, err := evalBondiHoyleLyttletonRateMsunYr(s, x[:4])
	if err != nil {
		return eval{}, err
	}
	e, err := evalEddingtonAccretionRateMsunYr(s, x[:1])
	if err != nil {
		return eval{}, err
	}
	limits := append(append([]limit{}, h.limits...), limit{"boost_factor", 0, posInf()})
	a := eval{boost * h.value, []float64{boost * h.grad[0], boost * h.grad[1], boost * h.grad[2], boost * h.grad[3], h.value},
		boost * boost * h.svar, limits, nil}
	b := eval{e.value, []float64{e.grad[0], 0, 0, 0, 0}, e.svar, limits, nil}
	return finishPick(pick(a, b, false))
}

func finishPick(e eval) (eval, error) {
	if !finiteNumber(e.value) {
		return eval{}, newError(KindNotFinite, "result", "the result is not finite", 0)
	}
	return e, nil
}

func evalRotationLimitedAccretionFactor(_ *Settings, x []float64) (eval, error) {
	cs, v, c := x[0], x[1], x[2]
	for i, name := range []string{"sound_speed", "rotation_speed", "viscosity_parameter"} {
		if err := positive(x[i], name); err != nil {
			return eval{}, err
		}
	}
	r := cs / v
	value := r * r * r / c
	limits := []limit{{"sound_speed", 0, posInf()}, {"rotation_speed", 0, posInf()}, {"viscosity_parameter", 0, posInf()}}
	a := eval{value, []float64{3 * value / cs, -3 * value / v, -value / c}, 0, limits, nil}
	b := eval{1, []float64{0, 0, 0}, 0, limits, nil}
	return finishPick(pick(a, b, false))
}

func evalDensityBoostFactor(s *Settings, x []float64) (eval, error) {
	n := x[0]
	if err := positive(n, "hydrogen_density_cm3"); err != nil {
		return eval{}, err
	}
	ns, p := s.setting("density_boost.threshold_density_cm3"), s.setting("density_boost.slope")
	if !(finiteNumber(ns.Value) && ns.Value > 0 && finiteNumber(p.Value) && p.Value >= 0) {
		return eval{}, outOfRange("density_boost")
	}
	r := n / ns.Value
	value := math.Pow(r, p.Value)
	dn, dp := -p.Value*value/ns.Value, value*math.Log(r)
	limits := []limit{{"hydrogen_density_cm3", 0, posInf()}}
	a := eval{value, []float64{p.Value * value / n}, dn*dn*ns.SD*ns.SD + dp*dp*p.SD*p.SD, limits, nil}
	b := eval{1, []float64{0}, 0, limits, nil}
	return finishPick(pick(a, b, true))
}

func feedbackEfficiencies(s *Settings) (er, ef Measured, err error) {
	er, ef = s.setting("thermal_feedback.radiative_efficiency"), s.setting("thermal_feedback.coupling_efficiency")
	ok := finiteNumber(er.Value) && er.Value > 0 && er.Value < 1 && finiteNumber(ef.Value) && ef.Value > 0 && ef.Value <= 1
	return er, ef, check(ok, "thermal_feedback")
}

func evalThermalFeedbackPowerErgS(s *Settings, x []float64) (eval, error) {
	mdot := x[0]
	if err := notNegative(mdot, "accretion_rate_msun_yr"); err != nil {
		return eval{}, err
	}
	er, ef, err := feedbackEfficiencies(s)
	if err != nil {
		return eval{}, err
	}
	c, gms, g, yr := s.konst("speed_of_light"), s.konst("solar_mass_parameter"), s.konst("gravitational_constant"), s.konst("julian_year")
	unit := gms.Value / g.Value / yr.Value
	slope := ef.Value * er.Value * c.Value * c.Value * unit * ergPerWatt
	value := slope * mdot
	return eval{value, []float64{slope}, svar(value, term{1, ef}, term{1, er}, term{2, c}, term{1, gms}, term{-1, g}, term{-1, yr}),
		[]limit{{"accretion_rate_msun_yr", 0, posInf()}}, nil}, nil
}

func evalBlackHoleGrowthRateMsunYr(s *Settings, x []float64) (eval, error) {
	mdot := x[0]
	if err := notNegative(mdot, "accretion_rate_msun_yr"); err != nil {
		return eval{}, err
	}
	er, _, err := feedbackEfficiencies(s)
	if err != nil {
		return eval{}, err
	}
	sd := mdot * er.SD
	return eval{(1 - er.Value) * mdot, []float64{1 - er.Value}, sd * sd, []limit{{"accretion_rate_msun_yr", 0, posInf()}}, nil}, nil
}
