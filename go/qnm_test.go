package blackhole

import (
	"errors"
	"math"
	"reflect"
	"strings"
	"testing"

	"ricemath.com/blackhole/internal/fixture"
)

// The reference rows of the mode functions: the function name has the mode key after a colon.
func TestQnmReplayAndInvalidInput(t *testing.T) {
	cols := []string{"function", "in1", "in2", "in3", "in4", "in5", "in6", "in7", "value", "d1", "d2", "d3", "d4", "d5", "d6", "d7"}
	table, err := fixture.Read("tests/data/remnant.tsv", cols...)
	if err != nil {
		t.Fatal(err)
	}
	rows := 0
	for _, r := range table.Rows {
		name, key, ok := strings.Cut(r["function"], ":")
		if !ok {
			continue
		}
		rows++
		want, _ := fixture.Float(r["value"])
		var x, d []float64
		for i, c := range []string{"in1", "in2"} {
			if r[c] == "" {
				break
			}
			v, _ := fixture.Float(r[c])
			g, _ := fixture.Float(r["d"+string(rune('1'+i))])
			x, d = append(x, v), append(d, g)
		}
		var got float64
		var grad []float64
		sd := make([]float64, len(x))
		if name == "qnm_frequency_hz" {
			if got, err = QnmFrequencyHz(key, x[0], x[1]); err != nil {
				t.Fatal(err)
			}
			p, err := QnmFrequencyHzPropagate(key, x, sd, nil)
			if err != nil {
				t.Fatal(err)
			}
			u, err := QnmFrequencyHzU(key, Measured{Value: x[0]}, Measured{Value: x[1]})
			if err != nil || !reflect.DeepEqual(u, p.Output) {
				t.Fatalf("%s %v: measured form %+v differs from propagated %+v: %v", r["function"], x, u, p.Output, err)
			}
			grad = p.Gradient
		} else {
			if got, err = QnmQualityFactor(key, x[0]); err != nil {
				t.Fatal(err)
			}
			p, err := QnmQualityFactorPropagate(key, x, sd, nil)
			if err != nil {
				t.Fatal(err)
			}
			grad = p.Gradient
		}
		if !near(got, want, 1e-11) {
			t.Errorf("%s %v: %v, want %v", r["function"], x, got, want)
		}
		for i := range d {
			if !near(grad[i], d[i], 1e-8) && math.Abs(grad[i]-d[i]) > 1e-12*math.Abs(want) {
				t.Errorf("%s %v: d%d %v, want %v", r["function"], x, i, grad[i], d[i])
			}
		}
	}
	if rows == 0 {
		t.Fatal("no mode rows in the reference data")
	}
	var e *Error
	if _, err := QnmFrequencyHz("berti06_l2_m2_n0", math.NaN(), 0.5); !errors.As(err, &e) || e.Argument != "mass_final_msun" || e.Kind != KindOutOfRange {
		t.Errorf("mass: %v", err)
	}
	if _, err := QnmQualityFactor("berti06_l2_m2_n0", 1); !errors.As(err, &e) || e.Argument != "spin_final" {
		t.Errorf("spin: %v", err)
	}
	if _, err := QnmQualityFactor("no_such_mode", 0.5); !errors.As(err, &e) || e.Argument != "mode_key" || !errors.Is(err, KindUnknownSet) {
		t.Errorf("mode key: %v", err)
	}
}
