// Package blackhole is a pure Go port of the ricemath blackhole library: formulas of black hole
// theory with cited, settable constants. Settings follow spec/settings.md.
package blackhole

import (
	"errors"
	"fmt"
)

// Kind names one kind of error. The names are the kinds of the Python, WebAssembly and R packages.
type Kind string

// The kinds of error.
const (
	KindBadArgument      Kind = "BadArgument"
	KindOutOfRange       Kind = "OutOfRange"
	KindNotFinite        Kind = "NotFinite"
	KindBadStdDev        Kind = "BadStdDev"
	KindBadCorrelation   Kind = "BadCorrelation"
	KindUnavailable      Kind = "Unavailable"
	KindUnknownKey       Kind = "UnknownKey"
	KindUnknownSet       Kind = "UnknownSet"
	KindBadNumber        Kind = "BadNumber"
	KindNegativeStdDev   Kind = "NegativeStdDev"
	KindBadSyntax        Kind = "BadSyntax"
	KindTooDeep          Kind = "TooDeep"
	KindDuplicateKey     Kind = "DuplicateKey"
	KindDuplicateSection Kind = "DuplicateSection"
	KindNotSupported     Kind = "NotSupported"
	KindIo               Kind = "Io"
	KindInternal         Kind = "Internal"
)

// Error is the one error type of the library. It carries the kind, the name of the argument,
// a reason and, for config text, the line (first line is 1; 0 when there is no text).
type Error struct {
	Kind     Kind
	Argument string
	Reason   string
	Line     int
	Err      error // the cause, for example an error of the file system
}

// Error gives the text "Kind: reason (argument)", with the line before it for config text.
func (e *Error) Error() string {
	text := fmt.Sprintf("%s: %s", e.Kind, e.Reason)
	if e.Argument != "" {
		text += " (" + e.Argument + ")"
	}
	if e.Line > 0 {
		text = fmt.Sprintf("line %d: %s", e.Line, text)
	}
	return text
}

// Unwrap gives the cause.
func (e *Error) Unwrap() error { return e.Err }

// Error makes a Kind usable as the target of errors.Is.
func (k Kind) Error() string { return string(k) }

// Is is true when target is the Kind of e, or an *Error with the same Kind (and the same
// Argument when the target has one).
func (e *Error) Is(target error) bool {
	switch t := target.(type) {
	case Kind:
		return e.Kind == t
	case *Error:
		return e.Kind == t.Kind && (t.Argument == "" || t.Argument == e.Argument)
	}
	return false
}

// KindOf gives the kind of an error of the library, and false for another error.
func KindOf(err error) (Kind, bool) {
	var e *Error
	if errors.As(err, &e) {
		return e.Kind, true
	}
	return "", false
}

func newError(kind Kind, argument, reason string, line int) *Error {
	return &Error{Kind: kind, Argument: argument, Reason: reason, Line: line}
}
