"""The class `Settings`: a block of the C library with a name access.

Python opens files and reads the environment. The text goes to the parser of the C library.
"""
from __future__ import annotations

import ctypes
import os
from collections.abc import Mapping
from fractions import Fraction
from typing import Any, Self

from ._capi import LIB, Detail, Info
from ._capi import Measured as _CMeasured
from .errors import ConfigError, LibraryError, RicemathError, SettingError

_KINDS = {30: "UnknownKey", 31: "UnknownSet", 32: "BadNumber", 33: "OutOfRange", 34: "NegativeStdDev",
          35: "BadSyntax", 36: "TooDeep", 37: "DuplicateKey", 38: "DuplicateSection", 39: "NotSupported"}
_BUFFER_TOO_SMALL = 4
ENV_PREFIX = "RICEMATH_BLACKHOLE_"

_size = ctypes.c_size_t()
_align = ctypes.c_size_t()
LIB.rm_blackhole_settings_size(ctypes.byref(_size))
LIB.rm_blackhole_settings_align(ctypes.byref(_align))
_SIZE, _ALIGN = _size.value, _align.value


def _text(ptr: int | None, length: int) -> str:
    return ctypes.string_at(ptr, length).decode("utf-8", "replace") if ptr and length else ""


def _check(status: int, detail: Detail, file: str | None = None) -> None:
    if status == 0:
        return
    key = _text(detail.argument, detail.argument_len)
    reason = _text(detail.reason, detail.reason_len)
    if status in _KINDS:
        raise ConfigError(_KINDS[status], reason, detail.line, key, file)
    if status in (10, 11, 3, 20, 21):
        raise SettingError("BadValue" if status != 3 else "BadArgument", reason, detail.line, key, file)
    raise LibraryError(f"Status{status}", reason, detail.line, key, file)


class Measured(float):
    """A value (the float itself) with its standard deviation in `std_dev` (0 for an exact number)."""

    std_dev: float

    def __new__(cls, value: float, std_dev: float = 0.0) -> Self:
        self = super().__new__(cls, value)
        self.std_dev = std_dev
        return self

    def __repr__(self) -> str:
        return f"Measured({float(self)!r}, {self.std_dev!r})"


class Settings:
    """Settings of the library. `Settings()` gives the defaults.

    A numeric key is an attribute (a `Measured`). A set field has a view: `s.constants.speed_of_light`.
    Assign a number, a `Fraction` (exact), a `(value, std_dev)` pair or a `Measured`. Assign a text to a set field
    to select a named set.
    """

    __slots__ = ("_buf", "_ptr", "_sources")

    def __init__(self) -> None:
        self._buf = ctypes.create_string_buffer(_SIZE + _ALIGN)
        addr = ctypes.addressof(self._buf)
        self._ptr = addr + (-addr) % _ALIGN
        self._sources: dict[str, tuple[str, str, int]] = {}
        d = Detail()
        _check(LIB.rm_blackhole_settings_default(self._ptr, ctypes.byref(d)), d)

    # -- sources -----------------------------------------------------------------------------
    @classmethod
    def from_file(cls, path: str | os.PathLike[str]) -> Settings:
        s = cls()
        s.apply_file(path)
        return s

    @classmethod
    def from_env(cls, environ: Mapping[str, str] | None = None) -> Settings:
        s = cls()
        s.apply_env(environ)
        return s

    def apply_file(self, path: str | os.PathLike[str]) -> int:
        with open(path, encoding="utf-8", newline="") as handle:
            text = handle.read()
        return self.apply_yaml(text, file=os.fspath(path))

    def apply_yaml(self, text: str, file: str | None = None) -> int:
        n = self._apply(LIB.rm_blackhole_settings_apply_yaml, text, file)
        self._note_yaml(text, file)
        return n

    def apply_env_text(self, text: str, file: str | None = None) -> int:
        n = self._apply(LIB.rm_blackhole_settings_apply_env_text, text, file)
        for number, line in enumerate(text.splitlines(), 1):
            name, _, _v = line.strip().removeprefix("export ").partition("=")
            if name.strip().startswith(ENV_PREFIX):
                self._note_env(name.strip(), file, number)
        return n

    def apply_env(self, environ: Mapping[str, str] | None = None) -> int:
        """Apply the variables `RICEMATH_BLACKHOLE_*` (a value before its `_SD`, a set before its coefficients)."""
        env = os.environ if environ is None else environ
        names = sorted((n for n in env if n.startswith(ENV_PREFIX)),
                       key=lambda n: (n.endswith("_SD"), "__" in n, n))
        trial = self.copy()
        used = 0
        for name in names:
            raw, val = name.encode(), env[name].encode()
            flag = ctypes.c_int32()
            d = Detail()
            status = LIB.rm_blackhole_settings_apply_env_var(trial._ptr, raw, len(raw), val, len(val),
                                                             ctypes.byref(flag), ctypes.byref(d))
            if status:
                try:
                    _check(status, d)
                except ConfigError as error:
                    raise ConfigError(error.kind, error.reason, 0, name, f"environment variable {name}") from None
            used += flag.value
            if flag.value:
                trial._note_env(name, None, 0)
        ctypes.memmove(self._ptr, trial._ptr, _SIZE)
        self._sources = trial._sources
        return used

    def _apply(self, fn: Any, text: str, file: str | None) -> int:
        raw = text.encode("utf-8")
        n = ctypes.c_size_t()
        d = Detail()
        _check(fn(self._ptr, raw, len(raw), ctypes.byref(n), ctypes.byref(d)), d, file)
        return n.value

    # -- output ------------------------------------------------------------------------------
    def yaml(self) -> str:
        needed = ctypes.c_size_t()
        d = Detail()
        status = LIB.rm_blackhole_settings_yaml(self._ptr, None, 0, ctypes.byref(needed), ctypes.byref(d))
        if status not in (0, _BUFFER_TOO_SMALL):
            _check(status, d)
        buf = ctypes.create_string_buffer(needed.value + 1)
        _check(LIB.rm_blackhole_settings_yaml(self._ptr, buf, len(buf), ctypes.byref(needed), ctypes.byref(d)), d)
        return buf.raw[:needed.value].decode("utf-8")

    def fingerprint(self) -> int:
        out = ctypes.c_uint64()
        d = Detail()
        _check(LIB.rm_blackhole_settings_fingerprint(self._ptr, ctypes.byref(out), ctypes.byref(d)), d)
        return out.value

    def copy(self) -> Settings:
        other = Settings.__new__(Settings)
        other._buf = ctypes.create_string_buffer(_SIZE + _ALIGN)
        addr = ctypes.addressof(other._buf)
        other._ptr = addr + (-addr) % _ALIGN
        ctypes.memmove(other._ptr, self._ptr, _SIZE)
        other._sources = self._sources.copy()
        return other

    # -- access by key -----------------------------------------------------------------------
    def get(self, key: str) -> Measured:
        try:
            return self._get(key)
        except RicemathError as error:
            error.key = error.key or key
            raise

    def _get(self, key: str) -> Measured:
        raw = key.encode()
        out = _CMeasured()
        d = Detail()
        _check(LIB.rm_blackhole_settings_get(self._ptr, raw, len(raw), ctypes.byref(out), ctypes.byref(d)), d)
        return Measured(out.value, out.std_dev)

    def set(self, key: str, value: Any, std_dev: float | None = None) -> None:
        try:
            self._set(key, value, std_dev)
        except RicemathError as error:
            error.key = error.key or key
            raise

    def _set(self, key: str, value: Any, std_dev: float | None) -> None:
        raw = key.encode()
        d = Detail()
        if isinstance(value, tuple):
            value, std_dev = value
        if isinstance(value, Measured) and std_dev is None:
            std_dev = value.std_dev
        if isinstance(value, str):
            name = value.encode()
            status = LIB.rm_blackhole_settings_set_named(self._ptr, raw, len(raw), name, len(name), ctypes.byref(d))
        elif isinstance(value, Fraction):
            if std_dev:
                raise SettingError("BadArgument", "a Fraction has no standard deviation", 0, key)
            if not (-(2**63) <= value.numerator < 2**63 and value.denominator < 2**63):
                raise SettingError("BadArgument", "fraction does not fit in 64 bits", 0, key)
            status = LIB.rm_blackhole_settings_set_fraction(self._ptr, raw, len(raw), value.numerator,
                                                            value.denominator, ctypes.byref(d))
        elif isinstance(value, (int, float)) and not isinstance(value, bool):
            status = LIB.rm_blackhole_settings_set(self._ptr, raw, len(raw), float(value), float(std_dev or 0.0),
                                                   ctypes.byref(d))
        else:
            raise SettingError("BadArgument", f"unsupported type {type(value).__name__}", 0, key)
        _check(status, d)
        self._mark(key, ("program", "", 0), whole_set=isinstance(value, str))

    # -- where a value came from -------------------------------------------------------------
    def _mark(self, key: str, source: tuple[str, str, int], whole_set: bool = False) -> None:
        """Record the source of `key`. A named set replaces the field and each of its coefficients."""
        if key.endswith("_sd") and key[:-3] in _known_keys():
            key = key[:-3]
        self._sources[key] = source
        if whole_set or key in _set_fields():
            for other in _known_keys():
                if other.startswith(key + "."):
                    self._sources[other] = source

    def _note_yaml(self, text: str, file: str | None) -> None:
        """Mark each key that the text sets, with its line (the section `blackhole` only)."""
        name = file or "<text>"
        in_section, first, block, found = False, None, None, []
        for number, raw in enumerate(text.splitlines(), 1):
            line = raw.split(" #")[0].rstrip()
            if not line.strip() or line.lstrip().startswith("#") or line.strip() == "---":
                continue
            indent = len(line) - len(line.lstrip(" "))
            key, _, value = line.strip().partition(":")
            value = value.strip()
            if indent == 0:
                in_section, first, block = key == "blackhole", None, None
            elif in_section:
                first = indent if first is None else first
                if indent == first:
                    block = key if not value else None
                    found.append((key, number))
                elif block:
                    found.append((f"{block}.{key}" if key != "set" else block, number))
        known = _known_keys()
        seen: set[str] = set()
        for key, number in found:
            base = key[:-3] if key.endswith("_sd") and key[:-3] in known else key
            if base in known and base not in seen:
                seen.add(base)
                self._mark(base, ("file", name, number), whole_set=base in _set_fields())

    def _note_env(self, name: str, file: str | None, line: int) -> None:
        key = name[len(ENV_PREFIX):].lower().replace("__", ".")
        key = key.removesuffix("_sd")
        where = f"{name} ({file} line {line})" if file else name
        self._mark(key, ("environment", where, line), whole_set=key in _set_fields())

    # -- describe ----------------------------------------------------------------------------
    def describe(self, as_dict: bool = False) -> Any:
        """For each key: the value, the standard deviation, the unit, the citation and the source of the value
        (default, file with its line, environment variable, program). Text, or a dictionary with `as_dict=True`."""
        info = _info()
        rows: dict[str, dict[str, Any]] = {}
        for key in _known_keys():
            top = key.split(".")[0]
            meta = info.get(key) or info.get(top) or {"unit": "-", "citation": "-"}
            kind, name, line = self._sources.get(key, ("default", "", 0))
            source: dict[str, Any] = {"kind": kind}
            if kind != "default":
                source["name"] = name
                if kind == "file":
                    source["line"] = line
            if key in _set_fields():
                rows[key] = {"value": self._set_name(key), "std_dev": None, "unit": "-",
                             "citation": meta["citation"], "source": source}
                continue
            m = self.get(key)
            rows[key] = {"value": float(m), "std_dev": m.std_dev, "unit": meta["unit"],
                         "citation": meta["citation"], "source": source}
        if as_dict:
            return rows
        return "\n".join(f"{k} = {r['value']!r}" + ("" if r["std_dev"] is None else f" +- {r['std_dev']!r}")
                         + f" [{r['unit']}] cite: {r['citation']}; source: {_source_text(r['source'])}"
                         for k, r in rows.items()) + "\n"

    def _set_name(self, field: str) -> str:
        for line in self.yaml().splitlines():
            if line.strip().startswith("set:") and self._block_of(line) == field:
                return line.split(":", 1)[1].split("#")[0].strip()
        return ""

    def _block_of(self, line: str) -> str:
        lines = self.yaml().splitlines()
        index = lines.index(line)
        while index >= 0 and not (lines[index].startswith("  ") and not lines[index].startswith("   ")):
            index -= 1
        return lines[index].strip().split(":")[0]

    def __getattr__(self, name: str) -> Any:
        if name.startswith("_"):
            raise AttributeError(name)
        if name in _set_fields():
            return SetView(self, name)
        try:
            return self.get(name)
        except ConfigError as error:
            raise AttributeError(f"Settings has no key {name!r}") from error

    def __setattr__(self, name: str, value: Any) -> None:
        if name.startswith("_"):
            object.__setattr__(self, name, value)
            return
        try:
            self.set(name, value)
        except ConfigError as error:
            if error.kind in ("UnknownKey", "UnknownSet") and name not in _set_fields():
                raise AttributeError(f"Settings has no key {name!r}") from error
            raise

    def __eq__(self, other: object) -> bool:
        return isinstance(other, Settings) and self.yaml() == other.yaml()

    def __hash__(self) -> int:
        return hash(self.fingerprint())

    def __repr__(self) -> str:
        return f"Settings(fingerprint={self.fingerprint():#018x})"


class SetView:
    """A set field: read and write one coefficient with `view.coefficient`."""

    __slots__ = ("_field", "_settings")

    def __init__(self, settings: Settings, field: str) -> None:
        object.__setattr__(self, "_settings", settings)
        object.__setattr__(self, "_field", field)

    def __getattr__(self, name: str) -> Measured:
        try:
            return self._settings.get(f"{self._field}.{name}")
        except ConfigError as error:
            raise AttributeError(f"{self._field} has no coefficient {name!r}") from error

    def __setattr__(self, name: str, value: Any) -> None:
        self.__getattr__(name)
        self._settings.set(f"{self._field}.{name}", value)


_FIELDS: tuple[tuple[str, ...], tuple[str, ...]] | None = None


def _fields() -> tuple[tuple[str, ...], tuple[str, ...]]:
    """(numeric fields, set fields), read once from the written default settings."""
    global _FIELDS
    if _FIELDS is None:
        numeric: list[str] = []
        sets: list[str] = []
        for line in Settings().yaml().splitlines():
            if line.startswith("  ") and not line.startswith("   ") and ":" in line:
                key, rest = line.strip().split(":", 1)
                if key.endswith("_sd") or "." in key:
                    continue
                (sets if not rest.split("#")[0].strip() else numeric).append(key)
        _FIELDS = (tuple(numeric), tuple(sets))
    return _FIELDS


def _set_fields() -> tuple[str, ...]:
    return _fields()[1]


_KEYS: tuple[str, ...] | None = None
_INFO: dict[str, dict[str, str]] | None = None


def _known_keys() -> tuple[str, ...]:
    """Each key of `describe`: the numeric fields, the set fields and `set.coefficient`, in the written order."""
    global _KEYS
    if _KEYS is None:
        keys: list[str] = []
        coefficients: dict[str, list[str]] = {}
        field = ""
        for line in Settings().yaml().splitlines():
            if line.startswith("   ") and ":" in line:
                name = line.strip().split(":", 1)[0]
                if name != "set" and not name.endswith("_sd"):
                    coefficients.setdefault(field, []).append(f"{field}.{name}")
            elif line.startswith("  ") and ":" in line:
                field = line.strip().split(":", 1)[0]
        for name in _info():
            keys.append(name)
            keys.extend(coefficients.get(name, []))
        _KEYS = tuple(keys)
    return _KEYS


def _info() -> dict[str, dict[str, str]]:
    global _INFO
    if _INFO is None:
        count = ctypes.c_size_t()
        LIB.rm_blackhole_settings_info_count(ctypes.byref(count))
        out: dict[str, dict[str, str]] = {}
        for i in range(count.value):
            item, d = Info(), Detail()
            _check(LIB.rm_blackhole_settings_info(i, ctypes.byref(item), ctypes.byref(d)), d)
            out[_text(item.key, item.key_len)] = {"unit": _text(item.unit, item.unit_len) or "-",
                                                  "citation": _text(item.citation, item.citation_len) or "-"}
        _INFO = out
    return _INFO


def _source_text(source: dict[str, Any]) -> str:
    kind = source["kind"]
    if kind == "file":
        return f"file {source['name']} line {source['line']}"
    if kind == "environment":
        return f"environment variable {source['name']}"
    return kind
