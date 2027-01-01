package blackhole

import (
	"fmt"
	"math"
)

// Warning names an input whose value plus or minus 2 standard deviations leaves its range.
type Warning struct {
	Kind  string // "near_limit"
	Input string
}

// String gives "near_limit: input".
func (w Warning) String() string { return w.Kind + ": " + w.Input }

// Uncertain is a result with its standard deviation and an optional warning (nil for none).
type Uncertain struct {
	Value, StdDev float64
	Warning       *Warning
}

// String gives "value +/- std_dev", with the warning after it when there is one.
func (u Uncertain) String() string {
	text := fmt.Sprintf("%v +/- %v", u.Value, u.StdDev)
	if u.Warning != nil {
		text += " (warning: " + u.Warning.String() + ")"
	}
	return text
}

// Propagated is the result of a Propagate form: the result and the partial derivative for each input.
type Propagated struct {
	Output   Uncertain
	Gradient []float64
}

// limit is the name and the range of one input.
type limit struct {
	name   string
	lo, hi float64
}

// eval is the value, the exact gradient, the variance from the settings and the limits of the inputs.
type eval struct {
	value  float64
	grad   []float64
	svar   float64
	limits []limit
	warn   *Warning // a warning of the function itself (outside_calibration); it replaces near_limit
}

// term is one power of a setting in the variance rule: the result goes as value^power.
type term struct {
	power float64
	m     Measured
}

func ratio(a, b int) float64 { return float64(a) / float64(b) }

func posInf() float64 { return math.Inf(1) }

func finiteNumber(v float64) bool { return !math.IsNaN(v) && !math.IsInf(v, 0) }

func outOfRange(argument string) error {
	return newError(KindOutOfRange, argument, "outside its range", 0)
}

// check gives an out of range error for the argument when the condition is false.
func check(ok bool, argument string) error {
	if ok {
		return nil
	}
	return outOfRange(argument)
}

func positive(v float64, argument string) error { return check(finiteNumber(v) && v > 0, argument) }

func notNegative(v float64, argument string) error {
	return check(finiteNumber(v) && v >= 0, argument)
}

func unitInterval(v float64, argument string) error {
	return check(finiteNumber(v) && v > 0 && v <= 1, argument)
}

// svar is the variance of a result from the standard deviations of settings (spec/uncertainty.md section 3).
func svar(value float64, terms ...term) float64 {
	sum := float64(0)
	for _, t := range terms {
		a := t.power * t.m.SD / t.m.Value
		sum += a * a
	}
	return value * value * sum
}

// setting reads a setting by its key; the keys used in this package come from spec/settings.tsv.
func (s *Settings) setting(key string) Measured {
	m, _ := s.Get(key)
	return m
}

// solarMass is GM/G with its standard deviation.
func (s *Settings) solarMass() Measured {
	gm, g := s.setting("constants.solar_mass_parameter"), s.setting("constants.gravitational_constant")
	value := gm.Value / g.Value
	a, b := gm.SD/g.Value, value*g.SD/g.Value
	return Measured{value, math.Sqrt(a*a + b*b)}
}

// checkCorrelation refuses a matrix that is not symmetric, has a diagonal other than 1 or is not
// positive semidefinite. The tolerances are for rounding only.
func checkCorrelation(r [][]float64, n int) error {
	tight, loose, pivot := ratio(1, 1000000000000), ratio(1, 1000000000), ratio(1, 1000000000000)
	bad := func(reason string) error {
		return newError(KindBadCorrelation, "correlation", "matrix "+reason, 0)
	}
	if len(r) != n {
		return bad("has the wrong size")
	}
	for i := range r {
		if len(r[i]) != n {
			return bad("has the wrong size")
		}
	}
	for i := 0; i < n; i++ {
		if !(math.Abs(r[i][i]-1) <= tight) {
			return bad("has a diagonal other than 1")
		}
		for j := 0; j < i; j++ {
			if !(math.Abs(r[i][j]-r[j][i]) <= tight) {
				return bad("is not symmetric")
			}
		}
	}
	l := make([][]float64, n)
	for i := range l {
		l[i] = make([]float64, n)
	}
	for j := 0; j < n; j++ {
		d := r[j][j]
		for k := 0; k < j; k++ {
			d -= l[j][k] * l[j][k]
		}
		if math.IsNaN(d) || d < -loose {
			return bad("is not positive semidefinite")
		}
		if d > pivot {
			l[j][j] = math.Sqrt(d)
		}
		for i := j + 1; i < n; i++ {
			s := r[i][j]
			for k := 0; k < j; k++ {
				s -= l[i][k] * l[j][k]
			}
			if d > pivot {
				l[i][j] = s / l[j][j]
			} else if math.Abs(s) > loose {
				return bad("is not positive semidefinite")
			}
		}
	}
	return nil
}

// combine joins the value, the exact gradient, the standard deviations, the correlation and the variance of
// the settings. A gradient that is not finite is an error (Unavailable) when its input has a standard
// deviation above 0; for an exact input its entry is 0.
func combine(e eval, values, stdDevs []float64, correlation [][]float64) (Propagated, error) {
	n := len(values)
	if len(stdDevs) != n {
		return Propagated{}, newError(KindBadArgument, "std_devs", "needs one standard deviation for each value", 0)
	}
	for i, sd := range stdDevs {
		if !(finiteNumber(sd) && sd >= 0) {
			return Propagated{}, newError(KindBadStdDev, e.limits[i].name, "std_dev is negative, infinite or NaN", 0)
		}
	}
	if correlation != nil {
		if err := checkCorrelation(correlation, n); err != nil {
			return Propagated{}, err
		}
	}
	g := append([]float64(nil), e.grad...)
	for i := range g {
		if !finiteNumber(g[i]) {
			if stdDevs[i] > 0 {
				return Propagated{}, newError(KindUnavailable, e.limits[i].name, "no finite derivative", 0)
			}
			g[i] = 0
		}
	}
	variance := e.svar
	for i := 0; i < n; i++ {
		for j := 0; j < n; j++ {
			r := float64(0)
			switch {
			case correlation != nil:
				r = correlation[i][j]
			case i == j:
				r = 1
			}
			if stdDevs[i] != 0 && stdDevs[j] != 0 && r != 0 {
				variance += g[i] * g[j] * stdDevs[i] * stdDevs[j] * r
			}
		}
	}
	stdDev := float64(0)
	if finiteNumber(variance) {
		stdDev = math.Sqrt(math.Max(variance, 0))
	} else {
		scale := float64(0)
		unrepresentable := false
		for i := 0; i < n; i++ {
			contribution := g[i] * stdDevs[i]
			if finiteNumber(contribution) {
				scale = math.Max(scale, math.Abs(contribution))
			} else {
				unrepresentable = true
			}
		}
		if unrepresentable || !finiteNumber(scale) || scale == 0 {
			return Propagated{}, newError(KindUnavailable, "uncertainty", "uncertainty overflow", 0)
		}
		scaledVariance := e.svar / scale / scale
		for i := 0; i < n; i++ {
			for j := 0; j < n; j++ {
				r := float64(0)
				switch {
				case correlation != nil:
					r = correlation[i][j]
				case i == j:
					r = 1
				}
				if stdDevs[i] != 0 && stdDevs[j] != 0 && r != 0 {
					scaledVariance += (g[i] * stdDevs[i] / scale) * (g[j] * stdDevs[j] / scale) * r
				}
			}
		}
		if !finiteNumber(scaledVariance) {
			return Propagated{}, newError(KindUnavailable, "uncertainty", "uncertainty overflow", 0)
		}
		stdDev = scale * math.Sqrt(math.Max(scaledVariance, 0))
		if !finiteNumber(stdDev) {
			return Propagated{}, newError(KindUnavailable, "uncertainty", "uncertainty overflow", 0)
		}
	}
	out := Uncertain{Value: e.value, StdDev: stdDev}
	for i, lim := range e.limits {
		if values[i]-2*stdDevs[i] < lim.lo || values[i]+2*stdDevs[i] > lim.hi {
			out.Warning = &Warning{Kind: "near_limit", Input: lim.name}
			break
		}
	}
	if e.warn != nil {
		out.Warning = e.warn
	}
	return Propagated{Output: out, Gradient: g}, nil
}

// evalFunc is the evaluation of one function: value, gradient, settings variance and limits.
type evalFunc func(s *Settings, x []float64) (eval, error)

// finiteResult gives the NotFinite error when the result is not finite.
func finiteResult(v float64) error {
	if finiteNumber(v) {
		return nil
	}
	return newError(KindNotFinite, "result", "the result is not finite", 0)
}

// callPlain is the plain form: the value of the evaluation.
func callPlain(f evalFunc, s *Settings, x ...float64) (float64, error) {
	e, err := f(s, x)
	if err != nil {
		return 0, err
	}
	return e.value, finiteResult(e.value)
}

// callPropagate is the propagate form.
func callPropagate(f evalFunc, s *Settings, values, stdDevs []float64, correlation [][]float64) (Propagated, error) {
	e, err := f(s, values)
	if err != nil {
		return Propagated{}, err
	}
	if err := finiteResult(e.value); err != nil {
		return Propagated{}, err
	}
	return combine(e, values, stdDevs, correlation)
}

// callU is the _u form: one Measured for each input.
func callU(f evalFunc, s *Settings, in ...Measured) (Uncertain, error) {
	values, sds := make([]float64, len(in)), make([]float64, len(in))
	for i, m := range in {
		values[i], sds[i] = m.Value, m.SD
	}
	p, err := callPropagate(f, s, values, sds, nil)
	return p.Output, err
}

// settingsOf is the settings of an optional argument: none or nil gives the default settings.
func settingsOf(opt []*Settings) *Settings {
	var given *Settings
	if len(opt) > 0 {
		given = opt[0]
	}
	s := Resolve(given)
	return &s
}

// FormInfo describes one function of the library for tests and tools: the module, the name in the
// header, the names of the inputs and whether the function takes settings.
type FormInfo struct {
	Module, Name string
	Args         []string
	Settings     bool
	eval         evalFunc
}

// Forms lists the functions of the modules that this package has.
func Forms() []FormInfo { return append([]FormInfo(nil), forms...) }

// Propagate calls the Propagate form of the function with the settings (nil for the defaults).
func (f FormInfo) Propagate(values, stdDevs []float64, correlation [][]float64, s *Settings) (Propagated, error) {
	if err := needLen(len(f.Args), values, stdDevs); err != nil {
		return Propagated{}, err
	}
	return callPropagate(f.eval, settingsOf([]*Settings{s}), values, stdDevs, correlation)
}

// Plain calls the plain form of the function.
func (f FormInfo) Plain(s *Settings, x ...float64) (float64, error) {
	if err := needLen(len(f.Args), x, make([]float64, len(f.Args))); err != nil {
		return 0, err
	}
	return callPlain(f.eval, settingsOf([]*Settings{s}), x...)
}

// needLen gives a BadArgument error when a slice of the call has not the length of the inputs.
func needLen(n int, values, stdDevs []float64) error {
	if len(values) != n {
		return newError(KindBadArgument, "values", fmt.Sprintf("needs %d values", n), 0)
	}
	if len(stdDevs) != n {
		return newError(KindBadArgument, "std_devs", fmt.Sprintf("needs %d standard deviations", n), 0)
	}
	return nil
}
