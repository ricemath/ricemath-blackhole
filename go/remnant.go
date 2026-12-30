package blackhole

import "math"

// The functions of the remnant module: evaluation with the exact gradient (forward mode
// differentiation with the dual type). The forms of each function are in forms_gen.go.
// The seam rule of spec/uncertainty.md section 3 and the quasinormal mode functions are not
// ported (see go/README.md).

// dual is a value with its partial derivatives.
type dual struct {
	v float64
	d []float64
}

func dk(n int, v float64) dual { return dual{v, make([]float64, n)} }

func dseed(n int, v float64, i int) dual {
	r := dk(n, v)
	r.d[i] = 1
	return r
}

func (a dual) k(v float64) dual { return dk(len(a.d), v) }

func (a dual) chain(v, dv float64) dual {
	d := append([]float64(nil), a.d...)
	for i := range d {
		if d[i] != 0 {
			d[i] *= dv
		}
	}
	return dual{v, d}
}

func (a dual) sin() dual { return a.chain(math.Sin(a.v), math.Cos(a.v)) }
func (a dual) cos() dual { return a.chain(math.Cos(a.v), -math.Sin(a.v)) }

func (a dual) add(b dual) dual {
	d := make([]float64, len(a.d))
	for i := range d {
		d[i] = a.d[i] + b.d[i]
	}
	return dual{a.v + b.v, d}
}

func (a dual) sub(b dual) dual {
	d := make([]float64, len(a.d))
	for i := range d {
		d[i] = a.d[i] - b.d[i]
	}
	return dual{a.v - b.v, d}
}

func (a dual) mul(b dual) dual {
	d := make([]float64, len(a.d))
	for i := range d {
		t := float64(0)
		if a.d[i] != 0 {
			t += b.v * a.d[i]
		}
		if b.d[i] != 0 {
			t += a.v * b.d[i]
		}
		d[i] = t
	}
	return dual{a.v * b.v, d}
}

func (a dual) div(b dual) dual {
	d := make([]float64, len(a.d))
	for i := range d {
		t := float64(0)
		if a.d[i] != 0 {
			t += a.d[i] / b.v
		}
		if b.d[i] != 0 {
			t -= a.v * b.d[i] / (b.v * b.v)
		}
		d[i] = t
	}
	return dual{a.v / b.v, d}
}

func (a dual) neg() dual            { return a.k(0).sub(a) }
func (a dual) plus(c float64) dual  { return a.add(a.k(c)) }
func (a dual) times(c float64) dual { return a.mul(a.k(c)) }
func (a dual) over(c float64) dual  { return a.div(a.k(c)) }
func oneMinus(a dual) dual          { return a.neg().plus(1) }
func dnorm(parts ...dual) dual {
	s := float64(0)
	for _, p := range parts {
		s += p.v * p.v
	}
	v := math.Sqrt(s)
	d := make([]float64, len(parts[0].d))
	for i := range d {
		if v == 0 {
			for _, p := range parts {
				if p.d[i] != 0 {
					d[i] = posInf()
				}
			}
			continue
		}
		t := float64(0)
		for _, p := range parts {
			if p.d[i] != 0 {
				t += p.v * p.d[i]
			}
		}
		d[i] = t / v
	}
	return dual{v, d}
}

// coefficientVar is the variance from the standard deviations of the coefficients that start at
// the derivative index first; it is NaN when a needed derivative is not finite.
func coefficientVar(r dual, first int, sds []float64) float64 {
	v := float64(0)
	for k, sd := range sds {
		if sd > 0 {
			g := r.d[first+k]
			if !finiteNumber(g) {
				return math.NaN()
			}
			v += g * g * sd * sd
		}
	}
	return v
}

// coeffs reads the settings with the given keys as seeded duals (derivative index first + k).
func coeffs(s *Settings, n, first int, keys ...string) ([]dual, []float64, error) {
	out := make([]dual, len(keys))
	sds := make([]float64, len(keys))
	for k, key := range keys {
		m := s.setting(key)
		if !finiteNumber(m.Value) {
			return nil, nil, outOfRange(key[:dotIndex(key)])
		}
		out[k], sds[k] = dseed(n, m.Value, first+k), m.SD
	}
	return out, sds, nil
}

func dotIndex(key string) int {
	for i := 0; i < len(key); i++ {
		if key[i] == '.' {
			return i
		}
	}
	return len(key)
}

func massRatioOK(q float64) error { return check(finiteNumber(q) && q > 0 && q <= 1, "mass_ratio") }

func within(v, lo, hi float64, argument string) error {
	return check(finiteNumber(v) && v >= lo && v <= hi, argument)
}

func firstError(errs ...error) error {
	for _, e := range errs {
		if e != nil {
			return e
		}
	}
	return nil
}

func iscoSpinOfRadius(r float64) float64 { return math.Sqrt(r) / 3 * (4 - math.Sqrt(3*r-2)) }

func iscoSpinSlope(r float64) float64 {
	s := math.Sqrt(3*r - 2)
	return ((4-s)/(2*math.Sqrt(r)) - 3*math.Sqrt(r)/(2*s)) / 3
}

func iscoRadiusOf(a float64) float64 {
	if math.Abs(a) < ratio(1, 2) {
		r := float64(6)
		for i := 0; i < 60; i++ {
			step := (iscoSpinOfRadius(r) - a) / iscoSpinSlope(r)
			r -= step
			if math.Abs(step) <= 4*epsilon*math.Abs(r) {
				break
			}
		}
		return r
	}
	z1 := 1 + math.Cbrt(1-a*a)*(math.Cbrt(1+a)+math.Cbrt(1-a))
	z2 := math.Sqrt(3*a*a + z1*z1)
	sign := float64(1)
	if a < 0 {
		sign = -1
	}
	return 3 + z2 - sign*math.Sqrt((3-z1)*(3+z1+2*z2))
}

func iscoEnergyDual(a dual) dual {
	r := iscoRadiusOf(a.v)
	e := math.Sqrt(1 - 2/(3*r))
	return a.chain(e, 1/(3*r*r*e)/iscoSpinSlope(r))
}

func spinVectors(s1, s2, t1, t2, dphi dual) (c1, c2 [3]dual) {
	c1 = [3]dual{s1.mul(t1.sin()), s1.k(0), s1.mul(t1.cos())}
	c2 = [3]dual{s2.mul(t2.sin()).mul(dphi.cos()), s2.mul(t2.sin()).mul(dphi.sin()), s2.mul(t2.cos())}
	return c1, c2
}

func spinKeys() []string {
	return []string{"remnant_spin.s4", "remnant_spin.s5", "remnant_spin.t0", "remnant_spin.t2", "remnant_spin.t3"}
}

func spinLimits6() []limit {
	return []limit{{"mass_ratio", 0, 1}, {"spin1", 0, 1}, {"spin2", 0, 1}, {"tilt1_rad", 0, math.Pi}, {"tilt2_rad", 0, math.Pi},
		{"delta_phi_rad", math.Inf(-1), posInf()}}
}

func evalFinalSpinAligned(s *Settings, x []float64) (eval, error) {
	if err := firstError(massRatioOK(x[0]), within(x[1], -1, 1, "spin1_parallel"), within(x[2], -1, 1, "spin2_parallel")); err != nil {
		return eval{}, err
	}
	const n = 8
	cf, sds, err := coeffs(s, n, 3, spinKeys()...)
	if err != nil {
		return eval{}, err
	}
	q, a1, a2 := dseed(n, x[0], 0), dseed(n, x[1], 1), dseed(n, x[2], 2)
	s4, s5, t0, t2, t3 := cf[0], cf[1], cf[2], cf[3], cf[4]
	q2 := q.mul(q)
	at := a1.add(q2.mul(a2)).div(q2.plus(1))
	nu := q.div(q.plus(1).mul(q.plus(1)))
	raw := at.add(at.mul(nu).mul(s4.mul(at).add(s5.mul(nu)).add(t0))).
		add(nu.mul(q.k(2 * math.Sqrt(3)).add(t2.mul(nu)).add(t3.mul(nu).mul(nu))))
	limits := []limit{{"mass_ratio", 0, 1}, {"spin1_parallel", -1, 1}, {"spin2_parallel", -1, 1}}
	if math.Abs(raw.v) > 1 {
		sign := float64(1)
		if raw.v < 0 {
			sign = -1
		}
		return eval{sign, make([]float64, 3), 0, limits, nil}, nil
	}
	return eval{raw.v, raw.d[:3], coefficientVar(raw, 3, sds), limits, nil}, nil
}

func evalFinalSpin(s *Settings, x []float64) (eval, error) {
	if err := firstError(massRatioOK(x[0]), within(x[1], 0, 1, "spin1"), within(x[2], 0, 1, "spin2"),
		within(x[3], 0, math.Pi, "tilt1_rad"), within(x[4], 0, math.Pi, "tilt2_rad"), check(finiteNumber(x[5]), "delta_phi_rad")); err != nil {
		return eval{}, err
	}
	const n = 11
	cf, sds, err := coeffs(s, n, 6, spinKeys()...)
	if err != nil {
		return eval{}, err
	}
	q := dseed(n, x[0], 0)
	c1, c2 := spinVectors(dseed(n, x[1], 1), dseed(n, x[2], 2), dseed(n, x[3], 3), dseed(n, x[4], 4), dseed(n, x[5], 5))
	s4, s5, t0, t2, t3 := cf[0], cf[1], cf[2], cf[3], cf[4]
	opq := q.plus(1)
	opq2 := opq.mul(opq)
	q2 := q.mul(q)
	var chit [3]dual
	for i := range chit {
		chit[i] = c1[i].add(q2.mul(c2[i])).div(opq2)
	}
	nu := q.div(opq2)
	chit2 := chit[0].mul(chit[0]).add(chit[1].mul(chit[1])).add(chit[2].mul(chit[2]))
	w := q2.plus(1)
	l := q.k(2 * math.Sqrt(3)).add(t2.mul(nu)).add(t3.mul(nu).mul(nu)).
		add(s4.mul(opq2.mul(opq2)).div(w.mul(w)).mul(chit2)).
		add(s5.mul(nu).add(t0).plus(2).mul(opq2).div(w).mul(chit[2]))
	raw := dnorm(chit[0], chit[1], chit[2].add(nu.mul(l)))
	if raw.v > 1 {
		return eval{1, make([]float64, 6), 0, spinLimits6(), nil}, nil
	}
	return eval{raw.v, raw.d[:6], coefficientVar(raw, 6, sds), spinLimits6(), nil}, nil
}

func evalFinalMassFraction(s *Settings, x []float64) (eval, error) {
	if err := firstError(massRatioOK(x[0]), within(x[1], -1, 1, "spin1_parallel"), within(x[2], -1, 1, "spin2_parallel")); err != nil {
		return eval{}, err
	}
	const n = 5
	cf, sds, err := coeffs(s, n, 3, "radiated_energy.p0", "radiated_energy.p1")
	if err != nil {
		return eval{}, err
	}
	q, a1, a2 := dseed(n, x[0], 0), dseed(n, x[1], 1), dseed(n, x[2], 2)
	p0, p1 := cf[0], cf[1]
	opq := q.plus(1)
	opq2 := opq.mul(opq)
	at := a1.add(q.mul(q).mul(a2)).div(opq2)
	nu := q.div(opq2)
	e := iscoEnergyDual(at)
	inner := p0.times(4).add(p1.mul(at).mul(at.plus(1)).times(16)).add(e).plus(-1)
	erad := nu.mul(oneMinus(e)).add(nu.mul(nu).times(4).mul(inner))
	value := oneMinus(erad)
	return eval{value.v, value.d[:3], coefficientVar(value, 3, sds),
		[]limit{{"mass_ratio", 0, 1}, {"spin1_parallel", -1, 1}, {"spin2_parallel", -1, 1}}, nil}, nil
}

func evalRecoilSpeedKmS(s *Settings, x []float64) (eval, error) {
	if err := firstError(massRatioOK(x[0]), within(x[1], 0, 1, "spin1"), within(x[2], 0, 1, "spin2"),
		within(x[3], 0, math.Pi, "tilt1_rad"), within(x[4], 0, math.Pi, "tilt2_rad"),
		check(finiteNumber(x[5]), "delta_phi_rad"), check(finiteNumber(x[6]), "phase_rad")); err != nil {
		return eval{}, err
	}
	const n = 17
	cf, sds, err := coeffs(s, n, 7, "recoil.a_km_s", "recoil.b", "recoil.h_km_s", "recoil.v11_km_s", "recoil.va_km_s",
		"recoil.vb_km_s", "recoil.vc_km_s", "recoil.c2_km_s", "recoil.c3_km_s", "recoil.zeta_deg")
	if err != nil {
		return eval{}, err
	}
	q := dseed(n, x[0], 0)
	phase := dseed(n, x[6], 6)
	c1, c2 := spinVectors(dseed(n, x[1], 1), dseed(n, x[2], 2), dseed(n, x[3], 3), dseed(n, x[4], 4), dseed(n, x[5], 5))
	a, b, h, v11, va, vb, vc, cc2, cc3, zeta := cf[0], cf[1], cf[2], cf[3], cf[4], cf[5], cf[6], cf[7], cf[8], cf[9]
	opq := q.plus(1)
	opq2 := opq.mul(opq)
	q2 := q.mul(q)
	nu := q.div(opq2)
	var chit, delta [3]dual
	for i := range chit {
		chit[i] = c1[i].add(q2.mul(c2[i])).div(opq2)
		delta[i] = c1[i].sub(q.mul(c2[i])).div(opq)
	}
	xp, dpar := chit[2], delta[2]
	dperp := dnorm(delta[0], delta[1])
	cperp := dnorm(chit[0], chit[1])
	nu2 := nu.mul(nu)
	vm := a.mul(nu2).mul(oneMinus(q).div(opq)).mul(b.mul(nu).plus(1))
	vperp := h.mul(nu2).mul(dpar)
	poly := v11.add(va.mul(xp).times(2)).add(vb.mul(xp).mul(xp).times(4)).add(vc.mul(xp).mul(xp).mul(xp).times(8))
	vpar := nu2.times(16).mul(dperp.mul(poly).add(cperp.mul(dpar).times(2).mul(cc2.add(cc3.mul(xp).times(2))))).mul(phase.cos())
	zr := zeta.times(math.Pi).over(180)
	speed := dnorm(vm.add(vperp.mul(zr.cos())), vperp.mul(zr.sin()), vpar)
	return eval{speed.v, speed.d[:7], coefficientVar(speed, 7, sds), append(spinLimits6(), limit{"phase_rad", math.Inf(-1), posInf()}), nil}, nil
}
