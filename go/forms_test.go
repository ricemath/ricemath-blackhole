package blackhole

import (
	"errors"
	"math"
	"os"
	"regexp"
	"strconv"
	"strings"
	"testing"

	"ricemath.com/blackhole/internal/fixture"
)

var testModules = []string{"kerr", "accretion", "binary", "gw", "orbit", "remnant", "subgrid", "tde", "winds"}

func modulesPresent() []string {
	var out []string
	for _, m := range testModules {
		if _, err := os.Stat(m + ".go"); err == nil {
			out = append(out, m)
		}
	}
	return out
}

func formByName(name string) (FormInfo, bool) {
	for _, f := range Forms() {
		if f.Name == name {
			return f, true
		}
	}
	return FormInfo{}, false
}

type dataRow struct {
	name  string
	x, d  []float64
	value float64
	line  string
}

// dataRows reads the reference rows of tests/data (the files of the finished languages), in place.
func dataRows(t *testing.T) []dataRow {
	t.Helper()
	var rows []dataRow
	for _, file := range []struct {
		path string
		n    int // the number of input columns; a file with a header line has n 0
	}{
		{"tests/data/kerr.tsv", 0},
		{"tests/data/accretion.tsv", 0},
		{"tests/data/binary.tsv", 4},
		{"tests/data/orbit.tsv", 6},
		{"tests/data/remnant.tsv", 7},
		{"tests/data/tde.tsv", 4},
		{"tests/data/winds.tsv", 5},
	} {
		var cols []string
		n := file.n
		if n > 0 {
			cols = []string{"function"}
			for i := 1; i <= n; i++ {
				cols = append(cols, "in"+strconv.Itoa(i))
			}
			cols = append(cols, "value")
			for i := 1; i <= n; i++ {
				cols = append(cols, "d"+strconv.Itoa(i))
			}
		} else {
			n = 4
		}
		table, err := fixture.Read(file.path, cols...)
		if err != nil {
			t.Fatal(err)
		}
		for _, r := range table.Rows {
			if strings.HasPrefix(r["function"], "check_") || strings.Contains(r["function"], ":") {
				continue
			}
			row := dataRow{name: r["function"]}
			row.value, _ = fixture.Float(r["value"])
			for i := 1; i <= n; i++ {
				if text := r["in"+strconv.Itoa(i)]; text != "" {
					v, err := fixture.Float(text)
					if err != nil {
						t.Fatal(err)
					}
					d, _ := fixture.Float(r["d"+strconv.Itoa(i)])
					row.x, row.d = append(row.x, v), append(row.d, d)
				}
			}
			row.line = file.path + " " + r["function"]
			rows = append(rows, row)
		}
	}
	return rows
}

func near(got, want, rel float64) bool {
	return got == want || math.Abs(got-want) <= rel*math.Abs(want)
}

// The tolerances of the finished languages (tests/kerr.rs, tests/accretion.rs, tests/binary.rs).
func tolerances(name string, x []float64) (value, grad float64) {
	switch name {
	case "isco_radius_rg":
		return 1e-14, 1e-9
	case "radial_epicyclic_frequency_hz":
		if x[1] >= 0.99 {
			return 1e-6, 1e-5
		}
		return 1e-9, 1e-9
	case "orbital_frequency_hz", "vertical_epicyclic_frequency_hz", "horizon_radius_rg", "photon_orbit_radius_rg",
		"isco_efficiency", "orbit_specific_energy", "spin_from_isco_efficiency", "gravitational_radius":
		return 1e-12, 1e-9
	}
	return 1e-11, 1e-8
}

func headerFunctions(t *testing.T) map[string][]string {
	t.Helper()
	root, err := fixture.Root()
	if err != nil {
		t.Fatal(err)
	}
	data, err := os.ReadFile(root + "/capi/include/ricemath_blackhole.h")
	if err != nil {
		t.Fatal(err)
	}
	found := map[string][]string{}
	for _, m := range regexp.MustCompile(`int32_t rm_blackhole_(\w+)\(([^)]*)\);`).FindAllStringSubmatch(string(data), -1) {
		found[m[1]] = strings.Split(m[2], ",")
	}
	return found
}

func TestFormsCoverTheHeader(t *testing.T) {
	decls := headerFunctions(t)
	_, _, page := coverageInputs(t)
	reasons := readmeReasons(page)
	have := map[string]bool{}
	for _, f := range Forms() {
		have[f.Module+"_"+f.Name] = true
		if f.Module == "gw" && f.Name == "gw_frequency_hz" {
			have["gw_gw_frequency_hz"] = true
		}
	}
	for _, module := range modulesPresent() {
		count := 0
		for full := range decls {
			if !strings.HasPrefix(full, module+"_") || strings.HasSuffix(full, "_with") ||
				strings.HasSuffix(full, "_u") || strings.HasSuffix(full, "_propagate") {
				continue
			}
			if reason, omitted := reasons[full]; omitted && !noReason.MatchString(reason) {
				continue // documented C forms need no generated Go wrapper
			}
			count++
			if strings.HasPrefix(full, "remnant_qnm_") {
				continue // the functions with a mode key are in remnant_qnm.go; TestHeaderCoverage and TestQnmReplayAndInvalidInput cover them
			}
			if !have[full] {
				t.Errorf("the header has %s and the Go package has no such form", full)
			}
			// The _u and _propagate forms and the settings follow the header.
			_, withSettings := decls[full+"_with"]
			if _, ok := decls[full+"_u"]; !ok {
				t.Errorf("%s: no _u form in the header", full)
			}
			if f, ok := formByName(strings.TrimPrefix(full, module+"_")); ok && f.Settings != withSettings {
				t.Errorf("%s: settings argument differs from the header", full)
			}
		}
		if count == 0 {
			t.Errorf("no function of the module %s in the header", module)
		}
	}
}

func TestReplayReferenceData(t *testing.T) {
	present := map[string]bool{}
	for _, f := range Forms() {
		present[f.Name] = true
	}
	seen := map[string]bool{}
	for _, row := range dataRows(t) {
		form, ok := formByName(row.name)
		if !ok {
			continue
		}
		seen[row.name] = true
		vtol, gtol := tolerances(row.name, row.x)
		plain, err := form.Plain(nil, row.x...)
		if err != nil {
			t.Fatalf("%s %v: %v", row.line, row.x, err)
		}
		slack := 0.0
		if row.name == "spin_from_isco_efficiency" {
			slack = 1e-15
		}
		if !near(plain, row.value, vtol) && math.Abs(plain-row.value) >= slack {
			t.Errorf("%s %v: value %v, want %v", row.line, row.x, plain, row.value)
		}
		zero := make([]float64, len(row.x))
		prop, err := form.Propagate(row.x, zero, nil, nil)
		if err != nil {
			t.Fatalf("%s %v: propagate: %v", row.line, row.x, err)
		}
		if prop.Output.Value != plain {
			t.Errorf("%s %v: propagate value differs from the plain value", row.line, row.x)
		}
		for i, want := range row.d {
			got := prop.Gradient[i]
			if finiteNumber(want) {
				slack := 1e-13 * math.Abs(plain) / math.Max(math.Abs(row.x[i]), 1)
				tiny := 1e-12 * math.Max(math.Abs(plain), 1e-300)
				if !near(got, want, gtol) && math.Abs(got-want) >= slack && !(math.Abs(got) <= tiny && math.Abs(want) <= tiny) {
					t.Errorf("%s %v: d%d %v, want %v", row.line, row.x, i, got, want)
				}
				continue
			}
			if got != 0 {
				t.Errorf("%s %v: an infinite derivative is reported as 0, got %v", row.line, row.x, got)
			}
			sd := make([]float64, len(row.x))
			sd[i] = 1e-6 * math.Max(math.Abs(row.x[i]), 1e-3)
			if _, err := form.Propagate(row.x, sd, nil, nil); !errors.Is(err, KindUnavailable) {
				t.Errorf("%s %v: d%d must be unavailable, got %v", row.line, row.x, i, err)
			}
		}
	}
	for _, f := range Forms() {
		if !seen[f.Name] {
			t.Errorf("no reference row replayed for %s", f.Name)
		}
	}
}

// baseline gives the first reference input of a function.
func baseline(t *testing.T, name string) []float64 {
	for _, row := range dataRows(t) {
		if row.name == name && row.value != 0 {
			return row.x
		}
	}
	t.Fatalf("no reference row for %s", name)
	return nil
}

func TestInvalidInputGivesErrorWithKindAndArgument(t *testing.T) {
	for _, f := range Forms() {
		base := baseline(t, f.Name)
		for i, arg := range f.Args {
			x := append([]float64(nil), base...)
			x[i] = math.NaN()
			_, err := f.Plain(nil, x...)
			var e *Error
			if !errors.As(err, &e) {
				t.Errorf("%s(%s=NaN): want an *Error, got %v", f.Name, arg, err)
				continue
			}
			if e.Kind != KindOutOfRange || e.Argument != arg {
				t.Errorf("%s(%s=NaN): kind %s argument %q", f.Name, arg, e.Kind, e.Argument)
			}
			if !errors.Is(err, KindOutOfRange) || !errors.Is(err, &Error{Kind: KindOutOfRange, Argument: arg}) {
				t.Errorf("%s(%s=NaN): errors.Is fails for %v", f.Name, arg, err)
			}
			if errors.Is(err, &Error{Kind: KindOutOfRange, Argument: "other"}) || errors.Is(err, KindNotFinite) {
				t.Errorf("%s: errors.Is is too wide", f.Name)
			}
			if kind, ok := KindOf(err); !ok || kind != KindOutOfRange {
				t.Errorf("%s: KindOf", f.Name)
			}
			// The forms _u and Propagate give the same error.
			sd := make([]float64, len(x))
			if _, err := f.Propagate(x, sd, nil, nil); !errors.Is(err, KindOutOfRange) {
				t.Errorf("%s: propagate error %v", f.Name, err)
			}
		}
	}
}

func TestWrongLengthAndBadStdDevAndBadCorrelation(t *testing.T) {
	f, _ := formByName("orbit_specific_energy")
	if _, err := f.Propagate([]float64{1}, []float64{0}, nil, nil); !errors.Is(err, KindBadArgument) {
		t.Errorf("wrong length: %v", err)
	}
	if _, err := f.Propagate([]float64{0.5, 8}, []float64{0, -1}, nil, nil); !errors.Is(err, KindBadStdDev) {
		t.Errorf("negative std dev: %v", err)
	}
	var e *Error
	if _, err := f.Propagate([]float64{0.5, 8}, []float64{0, math.NaN()}, nil, nil); !errors.As(err, &e) || e.Argument != "radius_rg" {
		t.Errorf("NaN std dev: %v", err)
	}
	for name, r := range map[string][][]float64{
		"asymmetric": {{1, 0.5}, {0.2, 1}},
		"diagonal":   {{2, 0}, {0, 1}},
		"not psd":    {{1, 2}, {2, 1}},
		"size":       {{1}},
	} {
		if _, err := f.Propagate([]float64{0.5, 8}, []float64{0.1, 0.1}, r, nil); !errors.Is(err, KindBadCorrelation) {
			t.Errorf("%s: %v", name, err)
		}
	}
}

// Rules of spec/uncertainty.md: variance from the inputs with correlation, and the note (warning).
func TestStandardDeviationCorrelationAndNote(t *testing.T) {
	f, _ := formByName("orbit_specific_energy")
	x := []float64{0.5, 8}
	p, err := f.Propagate(x, []float64{1e-2, 2e-1}, nil, nil)
	if err != nil {
		t.Fatal(err)
	}
	g := p.Gradient
	for _, c := range []float64{-1, -0.5, 0, 0.7, 1} {
		got, err := f.Propagate(x, []float64{1e-2, 2e-1}, [][]float64{{1, c}, {c, 1}}, nil)
		if err != nil {
			t.Fatal(err)
		}
		want := math.Sqrt((g[0]*1e-2)*(g[0]*1e-2) + (g[1]*2e-1)*(g[1]*2e-1) + 2*c*g[0]*g[1]*2e-3)
		if !near(got.Output.StdDev, want, 1e-12) {
			t.Errorf("correlation %v: std dev %v, want %v", c, got.Output.StdDev, want)
		}
	}
	// The value of the _u form has the bits of the plain value; an exact input gives std dev 0.
	u, err := OrbitSpecificEnergyU(Measured{0.5, 1e-2}, Measured{8, 0})
	plain, _ := OrbitSpecificEnergy(0.5, 8)
	if err != nil || u.Value != plain || !near(u.StdDev, math.Abs(g[0])*1e-2, 1e-12) || u.Warning != nil {
		t.Errorf("_u: %+v %v", u, err)
	}
	if u, _ := OrbitSpecificEnergyU(Measured{0.5, 0}, Measured{8, 0}); u.StdDev != 0 {
		t.Errorf("exact inputs: std dev %v", u.StdDev)
	}
	// near_limit: spin 0.99 with std dev 0.01 reaches 1.01.
	h, err := HorizonRadiusRgU(Measured{0.99, 0.01})
	if err != nil || h.Warning == nil || h.Warning.Kind != "near_limit" || h.Warning.Input != "spin" ||
		h.Warning.String() != "near_limit: spin" {
		t.Errorf("warning: %+v %v", h, err)
	}
	// The settings: a standard deviation of G M adds its part to the result (the result goes as G M).
	s0 := BuiltinSettings()
	gm, _ := s0.Get("constants.solar_mass_parameter")
	if err := s0.Set("constants.solar_mass_parameter", Measured{gm.Value, gm.Value * 1e-6}); err != nil {
		t.Fatal(err)
	}
	r1, err := GravitationalRadiusU(Measured{10, 0}, &s0)
	rv, _ := GravitationalRadius(10, &s0)
	if err != nil || !near(r1.StdDev, rv*1e-6, 1e-9) {
		t.Errorf("settings variance: %+v %v", r1, err)
	}
	s := BuiltinSettings()
	for _, key := range []string{"constants.solar_mass_parameter", "constants.speed_of_light"} {
		m, _ := s.Get(key)
		if err := s.Set(key, Measured{m.Value, 0}); err != nil {
			t.Fatal(err)
		}
	}
	r2, _ := GravitationalRadiusU(Measured{10, 1}, &s)
	r, _ := GravitationalRadius(10, &s)
	if !near(r2.StdDev, r/10, 1e-12) || r2.Value != r {
		t.Errorf("exact settings: %+v", r2)
	}
}

// A function that uses a constant of a paper: settings change the result, no settings give the defaults.
func TestSettingsChangeTheResult(t *testing.T) {
	keys := []string{"constants.speed_of_light", "constants.solar_mass_parameter", "constants.julian_year", "constants.parsec",
		"constants.gravitational_constant", "constants.proton_mass", "constants.thomson_cross_section",
		"constants.stefan_boltzmann_constant", "electron_mean_molecular_weight", "bondi_radius_factor", "bondi_hoyle_factor",
		"eddington_rate_efficiency", "eccentric_merger_time.coefficient_1", "radiative_efficiency",
		"density_boost.threshold_density_cm3", "density_boost.slope", "thermal_feedback.radiative_efficiency",
		"thermal_feedback.coupling_efficiency", "tidal_radius_structure_factor", "hills_critical_radius_rg",
		"debris_energy_spread_factor", "bound_debris_fraction", "fallback_decay_index", "constants.solar_radius",
		"constants.astronomical_unit", "remnant_spin.s4", "remnant_spin.s5", "remnant_spin.t0", "remnant_spin.t2",
		"remnant_spin.t3", "radiated_energy.p0", "radiated_energy.p1", "recoil.a_km_s", "recoil.b", "recoil.h_km_s",
		"recoil.v11_km_s", "recoil.va_km_s", "recoil.vb_km_s", "recoil.vc_km_s", "recoil.c2_km_s", "recoil.c3_km_s",
		"recoil.zeta_deg"}
	for _, f := range Forms() {
		x := baseline(t, f.Name)
		def, err := f.Plain(nil, x...)
		if err != nil {
			t.Fatal(err)
		}
		builtin := BuiltinSettings()
		if same, _ := f.Plain(&builtin, x...); same != def {
			t.Errorf("%s: the defaults differ from the built-in settings", f.Name)
		}
		if !f.Settings {
			continue
		}
		changed := false
		for _, key := range keys {
			s := BuiltinSettings()
			m, err := s.Get(key)
			if err != nil {
				t.Fatalf("%s: %v", key, err)
			}
			if err := s.Set(key, Measured{m.Value * 1.01, m.SD}); err != nil {
				continue
			}
			if got, err := f.Plain(&s, x...); err == nil && got != def {
				changed = true
			}
		}
		if !changed {
			t.Errorf("%s: no setting changes the result", f.Name)
		}
	}
}

func TestVarianceOverflowScaledFallback(t *testing.T) {
	limits := []limit{{name: "first", lo: -math.MaxFloat64, hi: math.MaxFloat64}, {name: "second", lo: -math.MaxFloat64, hi: math.MaxFloat64}}
	makeEval := func(gradient []float64) eval {
		return eval{value: 1, grad: gradient, limits: limits}
	}
	first, err := combine(makeEval([]float64{1e200, 1}), []float64{1, 1}, []float64{0, 1}, nil)
	if err != nil || first.Output.StdDev != 1 {
		t.Fatalf("zero deviation: got %v, err %v; want 1", first.Output.StdDev, err)
	}
	correlated, err := combine(makeEval([]float64{1e200, 1e200}), []float64{1, 1}, []float64{1, 1}, [][]float64{{1, -0.5}, {-0.5, 1}})
	if err != nil || math.Abs(correlated.Output.StdDev/1e200-1) > 1e-14 {
		t.Fatalf("negative correlation: got %v, err %v; want 1e200", correlated.Output.StdDev, err)
	}
	ordinary, err := combine(makeEval([]float64{3, 4}), []float64{1, 1}, []float64{1, 2}, nil)
	if err != nil || math.Abs(ordinary.Output.StdDev-math.Sqrt(73)) > 1e-14 {
		t.Fatalf("ordinary: got %v, err %v; want sqrt(73)", ordinary.Output.StdDev, err)
	}
}
