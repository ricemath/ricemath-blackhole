package fixture

import (
	"math"
	"testing"
)

func TestReadSpecAndData(t *testing.T) {
	cases, err := Read("spec/config_cases.tsv", "id", "form", "text", "expect", "checks")
	if err != nil || len(cases.Rows) == 0 || cases.Rows[0]["id"] != "y01" || cases.Rows[0]["form"] != "yaml" {
		t.Fatalf("config cases: %v", err)
	}
	kerr, err := Read("tests/data/kerr.tsv")
	if err != nil || len(kerr.Rows) < 10 || kerr.Header[0] != "function" || kerr.Rows[0]["function"] == "" {
		t.Fatalf("kerr: %v", err)
	}
	if _, err := Read("tests/data/no_such_file.tsv"); err == nil {
		t.Fatal("a missing file gave no error")
	}
}

func TestFloatAndUnescape(t *testing.T) {
	if v, err := Float("-inf"); err != nil || !math.IsInf(v, -1) {
		t.Fatal("-inf")
	}
	if v, err := Float("nan"); err != nil || !math.IsNaN(v) {
		t.Fatal("nan")
	}
	if v, err := Float("6.6743e-11"); err != nil || v != 6.6743e-11 {
		t.Fatal("number")
	}
	if _, err := Float("x"); err == nil {
		t.Fatal("bad number accepted")
	}
	if Unescape(`a\nb\r\t`) != "a\nb\r\t" {
		t.Fatal("unescape")
	}
}
