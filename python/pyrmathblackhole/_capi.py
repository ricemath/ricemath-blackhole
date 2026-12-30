"""Loader of the C library and its ctypes prototypes."""
from __future__ import annotations

import ctypes
import os
import sys
from ctypes import (
    POINTER,
    c_char_p,
    c_double,
    c_int32,
    c_int64,
    c_size_t,
    c_uint32,
    c_uint64,
    c_void_p,
)

_NAMES = {"win32": "ricemath_blackhole_capi.dll", "darwin": "libricemath_blackhole_capi.dylib"}
_NAME = _NAMES.get(sys.platform, "libricemath_blackhole_capi.so")


class Detail(ctypes.Structure):
    _fields_ = [("kind", c_int32), ("argument", c_void_p), ("argument_len", c_size_t),
                ("reason", c_void_p), ("reason_len", c_size_t),
                ("line", c_uint32), ("start", c_uint32), ("end", c_uint32)]


class Measured(ctypes.Structure):
    _fields_ = [("value", c_double), ("std_dev", c_double)]


class Info(ctypes.Structure):
    _fields_ = [("key", c_void_p), ("key_len", c_size_t), ("unit", c_void_p), ("unit_len", c_size_t),
                ("citation", c_void_p), ("citation_len", c_size_t), ("locator", c_void_p),
                ("locator_len", c_size_t), ("text", c_void_p), ("text_len", c_size_t), ("exact", c_int32)]


def _candidates():
    here = os.path.dirname(os.path.abspath(__file__))
    yield os.path.join(here, "_lib", _NAME)
    # Places of a build from source: PYRMATHBLACKHOLE_LIB, then the cargo target folders of the repository.
    given = os.environ.get("PYRMATHBLACKHOLE_LIB")
    if given:
        yield given
    root = os.path.dirname(os.path.dirname(here))
    target = os.environ.get("CARGO_TARGET_DIR") or os.path.join(root, "target")
    for profile in ("release", "debug"):
        yield os.path.join(target, profile, _NAME)


def load() -> ctypes.CDLL:
    tried = []
    for path in _candidates():
        tried.append(path)
        if os.path.isfile(path):
            return _prototypes(ctypes.CDLL(path))
    raise ImportError("pyrmathblackhole: C library not found; build it with "
                      "`cargo build --release -p ricemath-blackhole-capi`. Tried: " + ", ".join(tried))


def _prototypes(lib: ctypes.CDLL) -> ctypes.CDLL:
    d, p8, sz = POINTER(Detail), c_char_p, c_size_t
    sig = {
        "settings_size": [POINTER(sz)],
        "settings_align": [POINTER(sz)],
        "settings_default": [c_void_p, d],
        "settings_get": [c_void_p, p8, sz, POINTER(Measured), d],
        "settings_set": [c_void_p, p8, sz, c_double, c_double, d],
        "settings_set_fraction": [c_void_p, p8, sz, c_int64, c_int64, d],
        "settings_set_named": [c_void_p, p8, sz, p8, sz, d],
        "settings_apply_yaml": [c_void_p, p8, sz, POINTER(sz), d],
        "settings_apply_env_text": [c_void_p, p8, sz, POINTER(sz), d],
        "settings_apply_env_var": [c_void_p, p8, sz, p8, sz, POINTER(c_int32), d],
        "settings_yaml": [c_void_p, c_void_p, sz, POINTER(sz), d],
        "settings_fingerprint": [c_void_p, POINTER(c_uint64), d],
        "settings_validate": [c_void_p, d],
        "settings_info_count": [POINTER(sz)],
        "settings_info": [sz, POINTER(Info), d],
    }
    for name, args in sig.items():
        fn = getattr(lib, "rm_blackhole_" + name)
        fn.argtypes = args
        fn.restype = c_int32
    return lib


LIB = load()
