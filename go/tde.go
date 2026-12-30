package blackhole

import "math"

// The functions of the tde module: evaluation with the exact gradient. The forms of each function
// are in forms_gen.go. Each result is a product of powers of the inputs and of the settings; the
// variance from the settings follows the powers (pw).

const (
	fEta = iota
	fK
	fW
	fX
	fMu
	fQ
	fGms
	fRsun
	fYr
	fC
	fMp
	fSigT
	fG
	numFactors
)

func tdeSetting(s *Settings, i int) Measured {
	switch i {
	case fEta:
		return s.setting("tidal_radius_structure_factor")
	case fK:
		return s.setting("debris_energy_spread_factor")
	case fW:
		return s.setting("bound_debris_fraction")
	case fX:
		return s.setting("hills_critical_radius_rg")
	case fMu:
		return s.setting("electron_mean_molecular_weight")
	case fQ:
		return s.setting("eddington_rate_efficiency")
	case fGms:
		return s.konst("solar_mass_parameter")
	case fRsun:
		return s.konst("solar_radius")
	case fYr:
		return s.konst("julian_year")
	case fC:
		return s.konst("speed_of_light")
	case fMp:
		return s.konst("proton_mass")
	case fSigT:
		return s.konst("thomson_cross_section")
	}
	return s.konst("gravitational_constant")
}

// pw holds the powers of the three star inputs and of the settings.
type pw struct {
	a [3]float64
	f [numFactors]float64
}

type fp struct {
	i int
	p float64
}

func newPw(a [3]float64, terms ...fp) pw {
	r := pw{a: a}
	for _, t := range terms {
		r.f[t.i] = t.p
	}
	return r
}

func (r pw) mul(o pw, p float64) pw {
	for i := range r.a {
		r.a[i] += p * o.a[i]
	}
	for i := range r.f {
		r.f[i] += p * o.f[i]
	}
	return r
}

func pwTidal() pw {
	return newPw([3]float64{ratio(1, 3), -ratio(1, 3), 1}, fp{fEta, ratio(2, 3)}, fp{fRsun, 1})
}

func pwSpread() pw {
	return newPw([3]float64{ratio(1, 3), ratio(2, 3), -1}, fp{fK, 1}, fp{fEta, -ratio(4, 3)}, fp{fGms, 1}, fp{fRsun, -1})
}

func pwTfb() pw {
	return newPw([3]float64{ratio(1, 2), -1, ratio(3, 2)}, fp{fGms, -ratio(1, 2)}, fp{fK, -ratio(3, 2)}, fp{fEta, 2}, fp{fRsun, ratio(3, 2)}, fp{fYr, -1})
}

func pwPeak() pw {
	return newPw([3]float64{-ratio(1, 2), 2, -ratio(3, 2)}, fp{fW, 1}, fp{fGms, ratio(1, 2)}, fp{fK, ratio(3, 2)}, fp{fEta, -2}, fp{fRsun, -ratio(3, 2)}, fp{fYr, 1})
}

func pwRatio() pw {
	r := pwPeak()
	r.a[0]--
	for _, t := range []fp{{fQ, 1}, {fSigT, 1}, {fC, 1}, {fMp, -1}, {fMu, -1}, {fG, -1}, {fYr, -1}} {
		r.f[t.i] += t.p
	}
	return r
}

// fin builds the eval of a power law: ex are the exponents of the inputs xs and dn is the
// derivative of the log of the result by the decay index.
func fin(s *Settings, value float64, xs, ex []float64, p pw, dn float64, limits []limit) eval {
	grad := make([]float64, len(xs))
	for i := range xs {
		grad[i] = value * ex[i] / xs[i]
	}
	sum := float64(0)
	for i := 0; i < numFactors; i++ {
		m := tdeSetting(s, i)
		t := p.f[i] * m.SD / m.Value
		sum += t * t
	}
	t := dn * s.setting("fallback_decay_index").SD
	sum += t * t
	return eval{value, grad, value * value * sum, limits, nil}
}

func tdeFactor(s *Settings, key string, ok func(float64) bool) (float64, error) {
	v := s.setting(key).Value
	return v, check(finiteNumber(v) && ok(v), key)
}

func etaOf(s *Settings) (float64, error) {
	return tdeFactor(s, "tidal_radius_structure_factor", func(v float64) bool { return v > 0 })
}

func xOf(s *Settings) (float64, error) {
	return tdeFactor(s, "hills_critical_radius_rg", func(v float64) bool { return v >= 1 && v <= 6 })
}

func kOf(s *Settings) (float64, error) {
	return tdeFactor(s, "debris_energy_spread_factor", func(v float64) bool { return v > 0 })
}

func wOf(s *Settings) (float64, error) {
	return tdeFactor(s, "bound_debris_fraction", func(v float64) bool { return v > 0 && v <= 1 })
}

func nOf(s *Settings) (float64, error) {
	return tdeFactor(s, "fallback_decay_index", func(v float64) bool { return v > 1 })
}

func qOf(s *Settings) (float64, error) {
	return tdeFactor(s, "eddington_rate_efficiency", func(v float64) bool { return v > 0 && v <= 1 })
}

func star(m, sm, sr float64) error {
	for _, c := range []error{positive(m, "mass_msun"), positive(sm, "star_mass_msun"), positive(sr, "star_radius_rsun")} {
		if c != nil {
			return c
		}
	}
	return nil
}

func lim3() []limit {
	return []limit{{"mass_msun", 0, posInf()}, {"star_mass_msun", 0, posInf()}, {"star_radius_rsun", 0, posInf()}}
}

func tidal(s *Settings, m, sm, sr float64) (float64, error) {
	eta, err := etaOf(s)
	if err != nil {
		return 0, err
	}
	return sr * s.konst("solar_radius").Value * math.Cbrt(eta*eta*m/sm), nil
}

func spread(s *Settings, m, sm, sr float64) (float64, error) {
	k, err := kOf(s)
	if err != nil {
		return 0, err
	}
	rt, err := tidal(s, m, sm, sr)
	if err != nil {
		return 0, err
	}
	return k * s.konst("solar_mass_parameter").Value * m * sr * s.konst("solar_radius").Value / (rt * rt), nil
}

func tfb(s *Settings, m, sm, sr float64) (float64, error) {
	d, err := spread(s, m, sm, sr)
	if err != nil {
		return 0, err
	}
	d2 := 2 * d
	return 2 * math.Pi * s.konst("solar_mass_parameter").Value * m / (d2 * math.Sqrt(d2)) / s.konst("julian_year").Value, nil
}

func peak(s *Settings, m, sm, sr float64) (float64, error) {
	n, err := nOf(s)
	if err != nil {
		return 0, err
	}
	w, err := wOf(s)
	if err != nil {
		return 0, err
	}
	t, err := tfb(s, m, sm, sr)
	if err != nil {
		return 0, err
	}
	return (n - 1) * w * sm / t, nil
}

func eddRatio(s *Settings, m, sm, sr float64) (float64, error) {
	mu, err := settingMuE(s)
	if err != nil {
		return 0, err
	}
	q, err := qOf(s)
	if err != nil {
		return 0, err
	}
	p, err := peak(s, m, sm, sr)
	if err != nil {
		return 0, err
	}
	c := s.konst("speed_of_light").Value
	lEdd := 4 * math.Pi * s.konst("solar_mass_parameter").Value * m * s.konst("proton_mass").Value * c * mu / s.konst("thomson_cross_section").Value
	kgS := lEdd / (q * c * c)
	return p / (kgS * s.konst("julian_year").Value / s.solarMass().Value), nil
}

func evalTidalRadius(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	v, err := tidal(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwTidal()
	return fin(s, v, x, p.a[:], p, 0, lim3()), nil
}

func evalTidalRadiusRg(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	rt, err := tidal(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	cc := s.konst("speed_of_light").Value
	v := rt * cc * cc / (s.konst("solar_mass_parameter").Value * x[0])
	p := pwTidal()
	p.a[0]--
	p.f[fC] += 2
	p.f[fGms]--
	return fin(s, v, x, p.a[:], p, 0, lim3()), nil
}

func evalPenetrationFactor(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	if err := positive(x[3], "pericentre_radius"); err != nil {
		return eval{}, err
	}
	rt, err := tidal(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwTidal()
	return fin(s, rt/x[3], x, []float64{p.a[0], p.a[1], p.a[2], -1}, p, 0,
		append(lim3(), limit{"pericentre_radius", 0, posInf()})), nil
}

func evalHillsMassMsun(s *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "star_mass_msun"); err != nil {
		return eval{}, err
	}
	if err := positive(x[1], "star_radius_rsun"); err != nil {
		return eval{}, err
	}
	eta, err := etaOf(s)
	if err != nil {
		return eval{}, err
	}
	xx, err := xOf(s)
	if err != nil {
		return eval{}, err
	}
	cc, gms := s.konst("speed_of_light").Value, s.konst("solar_mass_parameter").Value
	v := eta * math.Pow(x[1]*s.konst("solar_radius").Value*cc*cc/xx, ratio(3, 2)) / (math.Sqrt(gms*x[0]) * gms)
	p := newPw([3]float64{0, -ratio(1, 2), ratio(3, 2)}, fp{fEta, 1}, fp{fX, -ratio(3, 2)}, fp{fRsun, ratio(3, 2)}, fp{fC, 3}, fp{fGms, -ratio(3, 2)})
	e := fin(s, v, []float64{1, x[0], x[1]}, p.a[:], p, 0, lim3())
	return eval{e.value, e.grad[1:], e.svar, []limit{{"star_mass_msun", 0, posInf()}, {"star_radius_rsun", 0, posInf()}}, nil}, nil
}

func evalDebrisEnergySpread(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	v, err := spread(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwSpread()
	return fin(s, v, x, p.a[:], p, 0, lim3()), nil
}

func evalFallbackTimeYr(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	v, err := tfb(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwTfb()
	return fin(s, v, x, p.a[:], p, 0, lim3()), nil
}

func evalPeakFallbackRateMsunYr(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	v, err := peak(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwPeak()
	return fin(s, v, x, p.a[:], p, 1/(s.setting("fallback_decay_index").Value-1), lim3()), nil
}

func evalFallbackRateMsunYr(s *Settings, x []float64) (eval, error) {
	if err := positive(x[0], "time_yr"); err != nil {
		return eval{}, err
	}
	if err := star(x[1], x[2], x[3]); err != nil {
		return eval{}, err
	}
	n, err := nOf(s)
	if err != nil {
		return eval{}, err
	}
	tf, err := tfb(s, x[1], x[2], x[3])
	if err != nil {
		return eval{}, err
	}
	limits := append([]limit{{"time_yr", tf, posInf()}}, lim3()...)
	pk, err := peak(s, x[1], x[2], x[3])
	if err != nil {
		return eval{}, err
	}
	if x[0] < tf {
		return eval{0, make([]float64, 4), 0, limits, nil}, nil
	}
	v := pk * math.Pow(x[0]/tf, -n)
	p := pwPeak().mul(pwTfb(), n)
	dn := 1/(n-1) - math.Log(x[0]/tf)
	return fin(s, v, x, []float64{-n, p.a[0], p.a[1], p.a[2]}, p, dn, limits), nil
}

func evalPeakFallbackEddingtonRatio(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	v, err := eddRatio(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	p := pwRatio()
	return fin(s, v, x, p.a[:], p, 1/(s.setting("fallback_decay_index").Value-1), lim3()), nil
}

func evalSuperEddingtonEndTimeYr(s *Settings, x []float64) (eval, error) {
	if err := star(x[0], x[1], x[2]); err != nil {
		return eval{}, err
	}
	n, err := nOf(s)
	if err != nil {
		return eval{}, err
	}
	r, err := eddRatio(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	if r < 1 {
		return eval{}, outOfRange("mass_msun")
	}
	t, err := tfb(s, x[0], x[1], x[2])
	if err != nil {
		return eval{}, err
	}
	v := t * math.Pow(r, 1/n)
	p := pwTfb().mul(pwRatio(), 1/n)
	dn := 1/(n*(n-1)) - math.Log(r)/(n*n)
	return fin(s, v, x, p.a[:], p, dn, lim3()), nil
}
