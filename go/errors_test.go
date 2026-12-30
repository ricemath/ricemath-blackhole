package blackhole

import (
	"errors"
	"fmt"
	"testing"
)

func TestErrorIsAndAs(t *testing.T) {
	s := BuiltinSettings()
	err := s.Set("no_such_key", Measured{Value: 1})
	wrapped := fmt.Errorf("while testing: %w", err)
	if !errors.Is(wrapped, KindUnknownKey) {
		t.Fatalf("errors.Is with the kind failed: %v", wrapped)
	}
	if errors.Is(wrapped, KindBadNumber) {
		t.Fatal("errors.Is matched another kind")
	}
	if !errors.Is(wrapped, &Error{Kind: KindUnknownKey, Argument: "no_such_key"}) {
		t.Fatal("errors.Is with kind and argument failed")
	}
	if errors.Is(wrapped, &Error{Kind: KindUnknownKey, Argument: "other"}) {
		t.Fatal("errors.Is matched another argument")
	}
	var e *Error
	if !errors.As(wrapped, &e) || e.Kind != KindUnknownKey || e.Argument != "no_such_key" {
		t.Fatalf("errors.As gave %+v", e)
	}
	if k, ok := KindOf(wrapped); !ok || k != KindUnknownKey {
		t.Fatalf("KindOf gave %v %v", k, ok)
	}
	if _, ok := KindOf(errors.New("plain")); ok {
		t.Fatal("KindOf accepted a plain error")
	}
}

func TestIoErrorKeepsCause(t *testing.T) {
	_, err := SettingsFromFile("/no/such/dir/ricemath.yml")
	var e *Error
	if !errors.As(err, &e) || e.Kind != KindIo || e.Argument != "file" || e.Err == nil {
		t.Fatalf("bad Io error: %#v", err)
	}
}

func TestBadInputGivesErrorNotPanic(t *testing.T) {
	s := BuiltinSettings()
	for _, text := range []string{"", "\x00\xff", "blackhole:\n  a: [", "blackhole:\n\t", "blackhole:\n  x:\n", ":", "blackhole:\n  'a: 1\n"} {
		before := s
		if _, err := s.ApplyYAML(text); err != nil && s != before {
			t.Fatalf("settings changed after an error for %q", text)
		}
	}
	if err := s.Set("radiative_efficiency", Measured{Value: 2}); !errors.Is(err, KindOutOfRange) {
		t.Fatalf("want OutOfRange, got %v", err)
	}
	if err := s.SetNamed("constants", "nope"); !errors.Is(err, KindUnknownSet) {
		t.Fatalf("want UnknownSet, got %v", err)
	}
	if err := s.SetNamed("density_boost", "bs09_feedback"); !errors.Is(err, KindUnknownSet) {
		t.Fatalf("a set of another field: %v", err)
	}
}
