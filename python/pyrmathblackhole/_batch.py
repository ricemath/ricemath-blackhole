"""The `_batch` functions: a list, an `array.array` or any buffer of doubles in, an `array.array('d')` out.

They call the batch functions of the C library. The functions are added to the modules `kerr` and `gw`.
NumPy is no dependency: a NumPy array of float64 works because it has the buffer protocol.
"""
from __future__ import annotations

import ctypes
from array import array
from collections.abc import Callable, Mapping
from ctypes import POINTER, c_double, c_size_t, c_void_p
from typing import Any

from ._capi import LIB, Detail
from ._settings import Settings, _check
from .errors import RicemathError

# (module, function, inputs, takes settings): the same list as the `rm_blackhole_batch_*` of the header.
_TABLE = (
    ("kerr", "horizon_radius_rg", ("spin",), False),
    ("kerr", "isco_radius_rg", ("spin",), False),
    ("kerr", "photon_orbit_radius_rg", ("spin",), False),
    ("kerr", "isco_efficiency", ("spin",), False),
    ("kerr", "orbital_frequency_hz", ("mass_msun", "spin", "radius_rg"), True),
    ("gw", "gw_frequency_hz", ("orbital_period_yr", "redshift"), True),
    ("gw", "strain_amplitude_face_on", ("chirp_mass_msun", "gw_frequency_hz", "distance_mpc"), True),
)


def to_doubles(values: Any, name: str = "values") -> array:
    """A new `array('d')` from a list or from a one-dimensional buffer. A float64 buffer is copied as bytes."""
    if isinstance(values, (list, tuple)):
        return array("d", values)
    try:
        view = memoryview(values)
    except TypeError:
        return array("d", values)
    if view.ndim != 1:
        raise ValueError(f"{name} must be one-dimensional")
    out = array("d")
    if view.format in ("d", "<d", "=d") and view.contiguous:
        out.frombytes(view.cast("B"))
    else:
        out.extend(float(x) for x in view.tolist())
    return out


def _make(module: str, name: str, inputs: tuple[str, ...], with_settings: bool) -> Callable[..., array]:
    cname = f"rm_blackhole_batch_{name}" + ("_with" if with_settings else "")
    fn = getattr(LIB, cname)
    fn.argtypes = ([c_void_p] if with_settings else []) + [POINTER(c_double)] * len(inputs) + [
        c_size_t, POINTER(c_double), c_size_t, POINTER(Detail)]
    fn.restype = ctypes.c_int32

    def call(*columns: Any, settings: Settings | Mapping[str, Any] | None = None) -> array:
        if len(columns) != len(inputs):
            raise TypeError(f"{name}_batch takes {len(inputs)} sequences ({', '.join(inputs)})")
        if settings is not None and not with_settings:
            raise TypeError(f"{name}_batch does not use settings")
        arrays = list(map(to_doubles, columns, inputs))
        n = len(arrays[0])
        if any(len(a) != n for a in arrays):
            raise ValueError("the sequences must have the same length: " + ", ".join(inputs))
        out = array("d", bytes(8 * n))
        d = Detail()
        pointers = [(c_double * n).from_buffer(a) if n else None for a in arrays]
        out_ptr = (c_double * n).from_buffer(out) if n else None
        head: list[Any] = []
        if with_settings:
            from . import resolve

            head.append(resolve(settings)._ptr)
        status = fn(*head, *pointers, n, out_ptr, n, ctypes.byref(d))
        try:
            _check(status, d)
        except RicemathError as error:
            error.index = d.start  # the index of the first invalid element
            raise
        return out

    attrs = {"__name__": f"{name}_batch", "__qualname__": f"{name}_batch", "__module__": f"pyrmathblackhole.{module}"}
    attrs["__doc__"] = (f"`{name}` for a list, an `array.array` or a buffer of each of {', '.join(inputs)}; gives an "
                    "`array.array('d')`. An invalid element gives NaN and the first error is raised with its "
                    "`index`." + (" `settings=` as in the plain function." if with_settings else ""))
    for attr, text in attrs.items():
        setattr(call, attr, text)
    return call


def install() -> None:
    import importlib

    for module, name, inputs, with_settings in _TABLE:
        mod = importlib.import_module(f"{__package__}.{module}")
        setattr(mod, f"{name}_batch", _make(module, name, inputs, with_settings))
