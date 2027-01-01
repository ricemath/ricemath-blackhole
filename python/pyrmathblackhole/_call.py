"""Shared call code of the generated function modules: plain, uncertain (`_u`) and `_propagate` forms."""
from __future__ import annotations

import ctypes
import enum
import math
import sys
from collections.abc import Mapping, Sequence
from ctypes import POINTER, c_char_p, c_double, c_int32, c_size_t, c_void_p
from dataclasses import dataclass
from fractions import Fraction
from itertools import chain, starmap
from typing import Any, Protocol, Self

from ._calibrations import QnmMode
from ._capi import LIB, Detail
from ._capi import Measured as CMeasured
from ._settings import Measured, Settings, _check, _text

__all__ = ["WARNING_KINDS", "Fn", "Measured", "QnmMode", "Settings", "Uncertain", "UncertainWarning", "WarningKind", "invoke"]


class WarningKind(enum.IntEnum):
    """The kind of a warning of an uncertain result (`RM_BLACKHOLE_WARNING_*`)."""

    NEAR_LIMIT = 1
    OUTSIDE_CALIBRATION = 2


WARNING_KINDS = (WarningKind.NEAR_LIMIT, WarningKind.OUTSIDE_CALIBRATION)


@dataclass(frozen=True)
class UncertainWarning:
    """A warning: its kind and the name of the input that causes it."""

    kind: WarningKind
    input: str

    def __str__(self) -> str:
        return f"{self.kind.name}: {self.input}"


class CUncertain(ctypes.Structure):
    _fields_ = [("value", c_double), ("std_dev", c_double), ("warning_kind", c_int32),
                ("warning_input", c_void_p), ("warning_input_len", c_size_t)]


class Uncertain(Measured):
    """A result with its standard deviation (`std_dev`) and an optional `warning`.

    It is a `Measured`, so it can be the argument of the next call. `gradient` is the tuple of partial
    derivatives for each input when `correlation=` was given, otherwise None.
    """

    warning: UncertainWarning | None
    gradient: tuple[float, ...] | None

    def __new__(cls, value: float, std_dev: float = 0.0, warning: UncertainWarning | None = None,
                gradient: tuple[float, ...] | None = None) -> Self:
        self = super().__new__(cls, value, std_dev)
        self.warning = warning
        self.gradient = gradient
        return self

    @property
    def value(self) -> float:
        return float(self)

    def __repr__(self) -> str:
        return f"Uncertain({float(self)!r}, {self.std_dev!r}, warning={self.warning!r})"


class _Float32(Protocol):
    """A floating scalar accepted without importing its optional provider."""

    def __float__(self) -> float: ...


class _Ratio(ctypes.Structure):
    _fields_ = [("num", ctypes.c_int64), ("den", ctypes.c_int64)]


def _is_float32(value: Any) -> bool:
    numpy = sys.modules.get("numpy")
    scalar = getattr(numpy, "float32", None)
    return scalar is not None and isinstance(value, scalar)


def _checked_float(value: Any) -> float:
    result = float(value)
    integer = isinstance(value, int) or isinstance(value, Fraction) and value.denominator == 1
    if integer and result != value:
        raise ValueError("integer cannot be represented exactly by a float")
    return result


def _ratio_arg(value: Any) -> _Ratio:
    fraction = Fraction(value)
    if not (-(2**63) <= fraction.numerator < 2**63 and 0 < fraction.denominator < 2**63):
        raise OverflowError("ratio components must fit signed 64-bit integers")
    return _Ratio(fraction.numerator, fraction.denominator)


def _number_args(fn: Fn, args: list[Any]) -> tuple[str, list[Any]]:
    if all(_is_float32(a) for a in args) and fn.number_names[0] is not None:
        return "f32", [float(a) for a in args]
    if all(isinstance(a, int) for a in args) and fn.number_names[2] is not None:
        if any(not -(2**63) <= a < 2**63 for a in args):
            raise OverflowError("integer must fit signed 64-bit")
        return "i64", args
    if all(isinstance(a, (int, Fraction)) for a in args):
        if fn.number_names[1] is not None:
            return "ratio", [_ratio_arg(a) for a in args]
    return "plain", [_checked_float(a) for a in args]


class Fn:
    """One function: the C names and the shape of each form (built from the header by tools/gen_pywrap.py)."""

    def __init__(self, name: str, n: int, mode: bool, plain_s: bool, u_s: bool, p_s: bool,
                 number_names: tuple[str | None, str | None, str | None], exact: bool,
                 default_names: tuple[str | None, str | None, str | None]) -> None:
        self.name, self.n, self.mode = name, n, mode
        self.plain_s, self.u_s, self.p_s = plain_s, u_s, p_s
        self.number_names, self.exact = number_names, exact
        self.default_names = default_names
        self._cache: dict[tuple[str, bool], Any] = {}

    def c(self, form: str, *, defaults: bool = False) -> Any:
        key = (form, defaults)
        if key not in self._cache and form in ("f32", "ratio", "i64"):
            names = self.default_names if defaults else self.number_names
            name = names[("f32", "ratio", "i64").index(form)]
            fn = getattr(LIB, f"rm_blackhole_{name}")
            scalar = {"f32": ctypes.c_float, "ratio": _Ratio, "i64": ctypes.c_int64}[form]
            output = (_Ratio if self.exact and form != "f32" else
                      ctypes.c_float if form == "f32" else c_double)
            args: list[Any] = [c_void_p] if name is not None and "_with_" in name else []
            if self.mode:
                args += [c_char_p, c_size_t]
            fn.argtypes = args + [scalar] * self.n + [POINTER(output), POINTER(Detail)]
            fn.restype = c_int32
            self._cache[key] = fn
        if key not in self._cache:
            suffix = {"plain": "_with" if self.plain_s else "", "u": "_u", "propagate": "_propagate"}[form]
            fn = getattr(LIB, f"rm_blackhole_{self.name}{suffix}")
            has_s = {"plain": self.plain_s, "u": self.u_s, "propagate": self.p_s}[form]
            args = [c_void_p] if has_s else []
            if self.mode:
                args += [c_char_p, c_size_t]
            if form == "plain":
                args += [c_double] * self.n + [POINTER(c_double)]
            elif form == "u":
                args += [CMeasured] * self.n + [POINTER(CUncertain)]
            else:
                args += [POINTER(c_double)] * 4 + [POINTER(CUncertain)]
            fn.argtypes = args + [POINTER(Detail)]
            fn.restype = c_int32
            self._cache[key] = fn
        return self._cache[key]


def _prefix(fn: Fn, form: str, settings: Settings | Mapping[str, Any] | None, mode_key: Any) -> list[Any]:
    from . import resolve

    has_s = {"plain": fn.plain_s, "u": fn.u_s, "propagate": fn.p_s}[form]
    pre: list[Any] = []
    if settings is not None or has_s:
        s = resolve(settings)
        if has_s:
            pre.append(s._ptr)
    if fn.mode:
        raw = (mode_key.value if isinstance(mode_key, enum.Enum) else str(mode_key)).encode("utf-8")
        pre += [raw, len(raw)]
    return pre


def _matrix(correlation: Sequence[Sequence[float]], n: int) -> Any:
    if len(correlation) != n or any(len(row) != n for row in correlation):
        raise ValueError(f"correlation must be a {n} by {n} matrix")
    return (c_double * (n * n))(*chain.from_iterable(correlation))


def invoke(fn: Fn, settings: Settings | Mapping[str, Any] | None, args: list[Any], mode_key: Any,
           correlation: Sequence[Sequence[float]] | None) -> float | Fraction | _Float32 | Uncertain:
    """Plain call when no argument is a `Measured` and no `correlation` is given, else the uncertain call."""
    if any(isinstance(a, bool) for a in args):
        raise TypeError("bool is not a real argument")
    d = Detail()
    if correlation is None and not any(isinstance(a, Measured) for a in args):
        form, values = _number_args(fn, args)
        selected = (fn.number_names[("f32", "ratio", "i64").index(form)]
                    if form != "plain" else None)
        fallback = form != "plain" and fn.plain_s and "_with_" not in (selected or "")
        if fallback:
            # These scalar forms have no settings export: retain the existing settings call.
            values = [_checked_float(a) for a in args]
        output = (_Ratio if fn.exact and form in ("ratio", "i64") else
                  ctypes.c_float if form == "f32" and not fallback else c_double)
        out = output()
        status = fn.c("plain" if fallback else form)(
            *_prefix(fn, "plain", settings, mode_key), *values, ctypes.byref(out), ctypes.byref(d))
        _check(status, d)
        if isinstance(out, _Ratio):
            return Fraction(out.num, out.den)
        if form == "f32":
            rounded = ctypes.c_float(out.value).value
            if not math.isfinite(rounded):
                raise ValueError("result is outside the finite f32 range")
            return type(args[0])(rounded)
        return out.value
    pairs = [(_checked_float(a), float(getattr(a, "std_dev", 0.0))) for a in args]
    res = CUncertain()
    gradient = None
    if correlation is None:
        status = fn.c("u")(*_prefix(fn, "u", settings, mode_key), *list(starmap(CMeasured, pairs)),
                           ctypes.byref(res), ctypes.byref(d))
    else:
        n = len(args)
        grad = (c_double * n)()
        status = fn.c("propagate")(
            *_prefix(fn, "propagate", settings, mode_key), (c_double * n)(*[v for v, _ in pairs]),
            (c_double * n)(*[s for _, s in pairs]), _matrix(correlation, n), grad, ctypes.byref(res),
            ctypes.byref(d))
        gradient = tuple(grad)
    _check(status, d)
    warning = None
    if res.warning_kind:
        warning = UncertainWarning(WarningKind(res.warning_kind), _text(res.warning_input, res.warning_input_len))
    return Uncertain(res.value, res.std_dev, warning, gradient)
