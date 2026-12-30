package blackhole

import (
	"errors"
	"testing"
)

func TestBondiRadiusUsesTheFactorOfTheSettings(t *testing.T) {
	def, err := BondiRadius(1e8, 1e5)
	if err != nil {
		t.Fatal(err)
	}
	s := BuiltinSettings()
	if err := s.Set("bondi_radius_factor", Measured{2, 0}); err != nil {
		t.Fatal(err)
	}
	got, err := BondiRadius(1e8, 1e5, &s)
	if err != nil || !near(got, 2*def, 1e-12) {
		t.Fatalf("factor 2: %v %v, default %v", got, err, def)
	}
	// A value outside the range of the setting is an error that names the setting.
	var e *Error
	if err := s.Set("bondi_radius_factor", Measured{3, 0}); !errors.As(err, &e) || e.Kind != KindOutOfRange || e.Argument != "bondi_radius_factor" {
		t.Fatalf("out of range setting: %v", err)
	}
}

func TestMergerTimeWarnsOutsideTheCalibration(t *testing.T) {
	s := BuiltinSettings()
	if err := s.Set("eccentric_merger_time.valid_max.eccentricity", Measured{0.5, 0}); err != nil {
		t.Fatal(err)
	}
	inside, err := MergerTimeYrU(Measured{1e8, 0}, Measured{1e7, 0}, Measured{1, 0}, Measured{0.4, 0}, &s)
	if err != nil || inside.Warning != nil {
		t.Fatalf("inside: %+v %v", inside, err)
	}
	outside, err := MergerTimeYrU(Measured{1e8, 0}, Measured{1e7, 0}, Measured{1, 0}, Measured{0.7, 0}, &s)
	if err != nil || outside.Warning == nil || outside.Warning.String() != "outside_calibration: eccentricity" {
		t.Fatalf("outside: %+v %v", outside, err)
	}
	plain, _ := MergerTimeYr(1e8, 1e7, 1, 0.7, &s)
	if outside.Value != plain {
		t.Fatal("the value of the warning case is not the plain value")
	}
}
