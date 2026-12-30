"""Tests of the generated function modules: names, reference replay, exact inputs, invalid inputs."""
import ctypes
import inspect
import math
import os
import re
import struct
import sys
import unittest
from typing import cast

HERE = os.path.dirname(os.path.abspath(__file__))
PKG_ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(PKG_ROOT)
sys.path.insert(0, PKG_ROOT)

import pyrmathblackhole as rb
from pyrmathblackhole import _capi

__all__ = ["Forms", "Invalid", "Names", "Replay"]
MODULES = ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit")
# Public Rust functions that the Python modules leave out, with the reason.
LEFT_OUT: dict[str, str] = {}


def read(path):
    with open(path, encoding="utf-8") as handle:
        return handle.read()


def bits(x):
    return struct.pack("<d", x)


def rust_public(module):
    text = read(os.path.join(REPO, "src", module + ".rs"))
    names = re.findall(r"^pub fn (\w+)", text, re.MULTILINE)
    return {n for n in names if not n.endswith(("_u", "_propagate", "_with", "_budget"))}


def py_functions(module):
    mod = getattr(rb, module)
    return {n: getattr(mod, n) for n in mod.__all__}


def reference_rows():
    rows = []
    folder = os.path.join(REPO, "tests", "data")
    for name in sorted(os.listdir(folder)):
        for line in read(os.path.join(folder, name)).splitlines():
            cells = line.split("\t")
            if cells[0] != "function" and not cells[0].startswith("check_"):
                rows.append((cells[0], [c for c in cells[1:] if c != ""]))
    return rows


def raw_plain(fn, mode_key, args):
    """The C call itself, with prototypes written here and no code of the package."""
    lib = _capi.LIB
    suffix = "_with" if fn.plain_s else ""
    cfn = getattr(lib, f"rm_blackhole_{fn.name}{suffix}")
    argtypes = [ctypes.c_void_p] if fn.plain_s else []
    call = [rb.settings._ptr] if fn.plain_s else []
    if mode_key is not None:
        raw = mode_key.encode()
        argtypes += [ctypes.c_char_p, ctypes.c_size_t]
        call += [raw, len(raw)]
    cfn.argtypes = argtypes + [ctypes.c_double] * len(args) + [ctypes.POINTER(ctypes.c_double),
                                                              ctypes.POINTER(_capi.Detail)]
    cfn.restype = ctypes.c_int32
    out, detail = ctypes.c_double(), _capi.Detail()
    status = cfn(*call, *args, ctypes.byref(out), ctypes.byref(detail))
    return status, out.value


class Names(unittest.TestCase):
    def test_public_python_names_match_public_rust_functions(self):
        for module in MODULES:
            rust = rust_public(module)
            python = set(py_functions(module))
            missing = rust - python - {n for n in LEFT_OUT if n.startswith(module + ".")}
            self.assertFalse(missing, f"{module}: Rust functions with no Python name: {sorted(missing)}")
            self.assertFalse(python - rust, f"{module}: Python names that Rust does not have")
        for key, reason in LEFT_OUT.items():
            self.assertTrue(reason, key)

    def test_keywords_equal_rust_arguments_and_docstring(self):
        for module in MODULES:
            text = read(os.path.join(REPO, "src", module + ".rs"))
            for name, fn in py_functions(module).items():
                sig = re.search(rf"^pub fn {name}\(([^)]*)\)", text, re.MULTILINE | re.DOTALL)
                assert sig is not None
                rust_args = [a.split(":")[0].strip() for a in sig.group(1).split(",") if ":" in a]
                rust_args = [a for a in rust_args if a not in ("settings", "mode")]
                py_args = [p for p in inspect.signature(fn).parameters if p not in ("settings", "correlation", "mode_key")]
                self.assertTrue(set(py_args) <= set(rust_args) | {"mode_key"}, f"{module}.{name}: {py_args} {rust_args}")
                self.assertIn("Units:", fn.__doc__)
                self.assertIn("Source:", fn.__doc__)
                self.assertIn(">>>", fn.__doc__)


class Replay(unittest.TestCase):
    def test_reference_files_give_the_bits_of_the_c_calls(self):
        table = {}
        for module in MODULES:
            for name, fn in py_functions(module).items():
                table[name] = (module, fn)
        count = 0
        for key, cells in reference_rows():
            name, _, mode_key = key.partition(":")
            if name not in table:
                continue
            module, fn = table[name]
            n = len(inspect.signature(fn).parameters) - 2 - (1 if mode_key else 0)
            if len(cells) <= n:
                continue
            args = [float(c) for c in cells[:n]]
            status, expected = raw_plain(getattr(sys.modules[f"pyrmathblackhole.{module}"], "_" + name), mode_key or None, args)
            self.assertEqual(status, 0, (key, args))
            got = fn(mode_key, *args) if mode_key else fn(*args)
            self.assertEqual(bits(got), bits(expected), (key, args))
            reference = float(cells[n])
            if math.isfinite(reference):
                self.assertAlmostEqual(got, reference, delta=1e-6 * max(abs(reference), 1.0), msg=(key, args))
            count += 1
        self.assertGreater(count, 500)


class Forms(unittest.TestCase):
    def test_exact_input_gives_the_plain_value(self):
        plain = rb.kerr.orbital_frequency_hz(1e6, 0.5, 6.0)
        exact = cast(rb.Uncertain, rb.kerr.orbital_frequency_hz(rb.Measured(1e6), 0.5, 6.0))
        self.assertIsInstance(plain, float)
        self.assertIsInstance(exact, rb.Uncertain)
        self.assertEqual(bits(plain), bits(float(exact)))
        self.assertEqual(exact.std_dev, 0.0)

    def test_uncertain_result_and_correlation(self):
        r = cast(rb.Uncertain, rb.kerr.isco_radius_rg(rb.Measured(0.5, 0.01)))
        self.assertGreater(r.std_dev, 0.0)
        self.assertIsNone(r.warning)
        c = cast(rb.Uncertain, rb.kerr.orbital_frequency_hz(rb.Measured(1e6, 1e5), rb.Measured(0.5, 0.1), 6.0,
                                                           correlation=[[1, 0.5, 0], [0.5, 1, 0], [0, 0, 1]]))
        self.assertEqual(len(c.gradient or ()), 3)
        with self.assertRaises(ValueError):
            rb.kerr.orbital_frequency_hz(1e6, 0.5, 6.0, correlation=[[1.0]])

    def test_settings_argument(self):
        base = rb.kerr.gravitational_radius(1e6)
        other = rb.kerr.gravitational_radius(1e6, settings={"constants.speed_of_light": 1e8})
        self.assertNotEqual(base, other)

    def test_calibrations_and_enum(self):
        sets = rb.calibrations()
        self.assertIn(rb.QnmMode.BERTI06_L2_M2_N0.value, sets)
        self.assertTrue(all(sets.values()))
        a = rb.remnant.qnm_frequency_hz(rb.QnmMode.BERTI06_L2_M2_N0, 1e6, 0.5)
        b = rb.remnant.qnm_frequency_hz("berti06_l2_m2_n0", 1e6, 0.5)
        self.assertEqual(bits(a), bits(b))
        with self.assertRaises(ValueError):
            rb.remnant.qnm_frequency_hz("no_such_set", 1e6, 0.5)


class Invalid(unittest.TestCase):
    def test_one_invalid_input_for_each_function(self):
        for module in MODULES:
            for name, fn in py_functions(module).items():
                n = len(inspect.signature(fn).parameters) - 2
                mode = "mode_key" in inspect.signature(fn).parameters
                n -= 1 if mode else 0
                args = [1.0] * n
                args[0] = math.nan
                with self.subTest(function=f"{module}.{name}"), self.assertRaises(ValueError):
                    fn("berti06_l2_m2_n0", *args) if mode else fn(*args)


if __name__ == "__main__":
    unittest.main()
