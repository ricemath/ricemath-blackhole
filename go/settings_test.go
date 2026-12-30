package blackhole

import (
	"errors"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"testing"

	"github.com/ricemath/ricemath-blackhole/go/internal/fixture"
)

func TestConfigCases(t *testing.T) {
	table, err := fixture.Read("spec/config_cases.tsv", "id", "form", "text", "expect", "checks")
	if err != nil {
		t.Fatal(err)
	}
	if len(table.Rows) < 40 {
		t.Fatalf("only %d cases", len(table.Rows))
	}
	for _, row := range table.Rows {
		t.Run(row["id"], func(t *testing.T) {
			s := BuiltinSettings()
			text := fixture.Unescape(row["text"])
			var n int
			var err error
			if row["form"] == "yaml" {
				n, err = s.ApplyYAML(text)
			} else {
				n, err = s.ApplyEnvText(text)
			}
			fields := strings.Fields(row["expect"])
			if fields[0] == "ok" {
				want, _ := strconv.Atoi(fields[1])
				if err != nil || n != want {
					t.Fatalf("want ok %d, got %d, %v", want, n, err)
				}
			} else {
				var e *Error
				line, _ := strconv.Atoi(fields[2])
				if !errors.As(err, &e) || string(e.Kind) != fields[1] || e.Line != line {
					t.Fatalf("want error %s line %d, got %v", fields[1], line, err)
				}
			}
			if row["checks"] == "" {
				return
			}
			for _, check := range strings.Split(row["checks"], ";") {
				key, rest, _ := strings.Cut(check, "=")
				vs := strings.Fields(rest)
				wantV, _ := fixture.Float(vs[0])
				wantSD, _ := fixture.Float(vs[1])
				got, err := s.Get(key)
				if err != nil || got.Value != wantV || got.SD != wantSD {
					t.Fatalf("%s: want %v %v, got %+v %v", key, wantV, wantSD, got, err)
				}
			}
		})
	}
}

func TestSettingsFile(t *testing.T) {
	dir := t.TempDir()
	good := filepath.Join(dir, "ricemath.yml")
	text := "# file\nother:\n  x: 1\nblackhole:\n  radiative_efficiency: 0.2\n  radiative_efficiency_sd: 0.02\n" +
		"  recoil:\n    set: gerosa_kesden16_kick\n    zeta_deg: 100\n"
	if err := os.WriteFile(good, []byte(text), 0o600); err != nil {
		t.Fatal(err)
	}
	s, err := SettingsFromFile(good)
	if err != nil {
		t.Fatal(err)
	}
	if m, _ := s.Get("radiative_efficiency"); m != (Measured{0.2, 0.02}) {
		t.Fatalf("got %+v", m)
	}
	if m, _ := s.Get("recoil.zeta_deg"); m.Value != 100 || m.SD != 0 {
		t.Fatalf("got %+v", m)
	}
	bad := filepath.Join(dir, "bad.yml")
	if err := os.WriteFile(bad, []byte("blackhole:\n  radiative_efficiency: 7\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	_, err = SettingsFromFile(bad)
	var e *Error
	if !errors.As(err, &e) || e.Kind != KindOutOfRange || e.Argument != "radiative_efficiency" || e.Line != 2 {
		t.Fatalf("bad file gave %#v", err)
	}
}

func TestSettingsFromEnv(t *testing.T) {
	s, err := SettingsFromEnv(map[string]string{
		"PATH": "/usr/bin",
		"RICEMATH_BLACKHOLE_RADIATIVE_EFFICIENCY":    "0.3",
		"RICEMATH_BLACKHOLE_RADIATIVE_EFFICIENCY_SD": "0.01",
		"RICEMATH_BLACKHOLE_REMNANT_SPIN__S4":        "-0.5",
		"RICEMATH_BLACKHOLE_DENSITY_BOOST":           "dubois12_boost",
	})
	if err != nil {
		t.Fatal(err)
	}
	if m, _ := s.Get("radiative_efficiency"); m != (Measured{0.3, 0.01}) {
		t.Fatalf("got %+v", m)
	}
	if m, _ := s.Get("remnant_spin.s4"); m.Value != -0.5 || m.SD != 0 {
		t.Fatalf("got %+v", m)
	}
	if name, _ := s.SetName("density_boost"); name != "dubois12_boost" {
		t.Fatalf("set %q", name)
	}
	_, err = SettingsFromEnv(map[string]string{"RICEMATH_BLACKHOLE_NOPE": "1"})
	var e *Error
	if !errors.As(err, &e) || e.Kind != KindUnknownKey || e.Argument != "RICEMATH_BLACKHOLE_NOPE" {
		t.Fatalf("got %#v", err)
	}
	one := BuiltinSettings()
	if ok, err := one.ApplyEnvVar("HOME", "x"); ok || err != nil {
		t.Fatalf("foreign variable: %v %v", ok, err)
	}
	if ok, err := one.ApplyEnvVar("RICEMATH_BLACKHOLE_BONDI_RADIUS_FACTOR", "2"); !ok || err != nil {
		t.Fatalf("own variable: %v %v", ok, err)
	}
}

func TestYAMLRoundTripAndDescribe(t *testing.T) {
	d := BuiltinSettings()
	back, err := FromYAML(d.YAML())
	if err != nil || back != d || back.Fingerprint() != d.Fingerprint() {
		t.Fatalf("defaults do not round trip: %v", err)
	}
	c := d
	for key, v := range map[string]Measured{"bondi_radius_factor": {1.5, 0.1}, "constants.speed_of_light": {3e8, 0}, "recoil.zeta_deg": {99, 2}} {
		if err := c.Set(key, v); err != nil {
			t.Fatal(err)
		}
	}
	if err := c.SetNamed("quasinormal_mode", "berti06_l3_m3_n0"); err != nil {
		t.Fatal(err)
	}
	back, err = FromYAML(c.YAML())
	if err != nil || back != c {
		t.Fatalf("changed settings do not round trip: %v", err)
	}
	if c.Fingerprint() == d.Fingerprint() {
		t.Fatal("the fingerprint did not change")
	}
	desc := d.Describe()
	if len(desc) != len(Info()) || len(desc) != 18 {
		t.Fatalf("describe has %d rows", len(desc))
	}
	for i, row := range desc {
		if row.Key != Info()[i].Key || row.Text == "" || row.Citation == "" {
			t.Fatalf("bad row %+v", row)
		}
	}
	if err := d.Validate(); err != nil {
		t.Fatal(err)
	}
}

func TestDefaultSettings(t *testing.T) {
	t.Setenv("RICEMATH_CONFIG", "")
	if err := SetDefaultSettings(BuiltinSettings()); err != nil {
		t.Fatal(err)
	}
	s := BuiltinSettings()
	_ = s.Set("bondi_radius_factor", Measured{Value: 2})
	if err := SetDefaultSettings(s); err != nil {
		t.Fatal(err)
	}
	if got := Resolve(nil); got != s {
		t.Fatal("Resolve(nil) is not the default")
	}
	other := BuiltinSettings()
	if got := Resolve(&other); got != other {
		t.Fatal("Resolve(&s) is not s")
	}
	var bad Settings
	if err := SetDefaultSettings(bad); !errors.Is(err, KindOutOfRange) {
		t.Fatalf("zero settings accepted: %v", err)
	}
	_ = SetDefaultSettings(BuiltinSettings())
}
