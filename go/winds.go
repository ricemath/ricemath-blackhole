package blackhole

import "math"

// The functions of the winds module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go.

const metresPerKm = 1000

func settingEta(s *Settings) (float64, error) {
	v := s.setting("radiative_efficiency").Value
	return v, check(finiteNumber(v) && v > 0 && v < 1, "radiative_efficiency")
}

func evalMomentumDrivenCriticalMassMsun(s *Settings, x []float64) (eval, error) {
	sig, f := x[0], x[1]
	if err := positive(sig, "velocity_dispersion_km_s"); err != nil {
		return eval{}, err
	}
	if err := check(finiteNumber(f) && f > 0 && f <= 1, "gas_fraction"); err != nil {
		return eval{}, err
	}
	mu, err := settingMuE(s)
	if err != nil {
		return eval{}, err
	}
	sigmaT, mp, g, gms := s.konst("thomson_cross_section"), s.konst("proton_mass"), s.konst("gravitational_constant"), s.konst("solar_mass_parameter")
	v := sig * metresPerKm
	kappa := sigmaT.Value / (mp.Value * mu)
	v2 := v * v
	value := f * kappa * v2 * v2 / (math.Pi * g.Value * gms.Value)
	return eval{value, []float64{4 * value / sig, value / f},
		svar(value, term{1, sigmaT}, term{-1, mp}, term{-1, s.setting("electron_mean_molecular_weight")}, term{-1, g}, term{-1, gms}),
		[]limit{{"velocity_dispersion_km_s", 0, posInf()}, {"gas_fraction", 0, 1}}, nil}, nil
}

func evalEnergyDrivenShellSpeedKmS(s *Settings, x []float64) (eval, error) {
	sig, l, q := x[0], x[1], x[2]
	for i, name := range []string{"velocity_dispersion_km_s", "eddington_ratio", "gas_fraction_ratio"} {
		if err := positive(x[i], name); err != nil {
			return eval{}, err
		}
	}
	eta, err := settingEta(s)
	if err != nil {
		return eval{}, err
	}
	cm := s.konst("speed_of_light")
	c := cm.Value / metresPerKm
	value := math.Cbrt(2 * eta * l * q * sig * sig * c / 3)
	third := ratio(1, 3)
	return eval{value, []float64{2 * value / (3 * sig), value / (3 * l), value / (3 * q)},
		svar(value, term{third, s.setting("radiative_efficiency")}, term{third, cm}),
		[]limit{{"velocity_dispersion_km_s", 0, posInf()}, {"eddington_ratio", 0, posInf()}, {"gas_fraction_ratio", 0, posInf()}}, nil}, nil
}

func evalEnergyDrivenOutflowSpeedKmS(s *Settings, x []float64) (eval, error) {
	gamma := x[3]
	if err := check(finiteNumber(gamma) && gamma >= 1 && gamma <= ratio(5, 3), "adiabatic_index"); err != nil {
		return eval{}, err
	}
	e, err := evalEnergyDrivenShellSpeedKmS(s, x[:3])
	if err != nil {
		return eval{}, err
	}
	h := (gamma + 1) / 2
	return eval{e.value * h, []float64{e.grad[0] * h, e.grad[1] * h, e.grad[2] * h, e.value / 2}, e.svar * h * h,
		append(append([]limit{}, e.limits...), limit{"adiabatic_index", 1, ratio(5, 3)}), nil}, nil
}
