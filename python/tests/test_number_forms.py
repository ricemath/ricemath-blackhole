"""Check indexed number forms and precision edges through the existing Python names."""

import csv
import ctypes
import inspect
import math
import runpy
import struct
import subprocess
import sys
import unittest
from fractions import Fraction
from pathlib import Path
from typing import Any
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "python"))
import numpy as np
import pyrmathblackhole as rb
from pyrmathblackhole._call import _Ratio
from pyrmathblackhole._capi import Detail

HELPERS = runpy.run_path(str(ROOT / "tools/gen_number_forms.py"))
ROWS = list(
    csv.DictReader(
        (ROOT / "docs/number-forms.tsv").read_text().splitlines(), delimiter="\t"
    )
)
MODULES = (
    "kerr",
    "accretion",
    "winds",
    "subgrid",
    "tde",
    "binary",
    "gw",
    "remnant",
    "orbit",
)


def example(row: dict[str, str]) -> tuple[Any, Any, list[str], list[Fraction]]:
    """Read inputs from the shared index, including its default settings and mode."""
    args = [
        HELPERS["number"](s)
        for s in HELPERS["split_top"](row["example"])
        if not s.startswith("&Settings")
    ]
    mod = getattr(rb, row["module"])
    name = row["function"].removesuffix("_with")
    function = getattr(mod, name)
    descriptor = getattr(mod, "_" + name)
    prefix = [rb.settings._set_name("quasinormal_mode")] if descriptor.mode else []
    return function, descriptor, prefix, args


def bits(value: float) -> bytes:
    """Compare the full plain result, including signed zero."""
    return struct.pack("!d", value)


class NumberForms(unittest.TestCase):
    """Exercise generated dispatch and the precision guarantees of each number form."""

    def test_every_indexed_scalar_example(self) -> None:
        """Given an indexed form, its one Python name carries the indexed example."""
        for row in ROWS:
            if row["module"] not in MODULES:
                continue
            function, descriptor, prefix, values = example(row)
            for form, column in (
                ("plain", "f64"),
                ("f32", "f32"),
                ("ratio", "ratio"),
                ("i64", "integer"),
            ):
                if row[column] == "-":
                    continue
                with self.subTest(
                    module=row["module"], name=row["function"], form=form
                ):
                    args = (
                        [float(v) for v in values]
                        if form == "plain"
                        else [np.float32(float(v)) for v in values]
                        if form == "f32"
                        else [int(v) for v in values]
                        if form == "i64"
                        else values
                    )
                    # Integer examples use the same integral part as the C generator.
                    try:
                        expected = function(*prefix, *[float(a) for a in args])
                    except ValueError:
                        with self.assertRaises(ValueError):
                            function(*prefix, *args)
                        continue
                    result = function(*prefix, *args)
                    if form == "f32":
                        rounded = ctypes.c_float(expected).value
                        self.assertTrue(math.isfinite(rounded))
                        self.assertIsInstance(result, np.float32)
                        self.assertEqual(bits(float(result)), bits(rounded))
                    elif row["ratio"] == "exact" and form in ("ratio", "i64"):
                        self.assertIsInstance(result, Fraction)
                    else:
                        self.assertEqual(bits(result), bits(expected))
                    if form != "plain":
                        # Every C export stays usable, including default and settings variants.
                        cfn = descriptor.c(
                            form, defaults=not row["function"].endswith("_with")
                        )
                        call = (
                            [rb.settings._ptr]
                            if row["function"].endswith("_with")
                            else []
                        )
                        if prefix:
                            raw = prefix[0].encode()
                            call += [raw, len(raw)]
                        call += (
                            [_Ratio(v.numerator, v.denominator) for v in values]
                            if form == "ratio"
                            else [float(a) if form == "f32" else a for a in args]
                        )
                        output = (
                            _Ratio()
                            if row["ratio"] == "exact" and form != "f32"
                            else ctypes.c_float()
                            if form == "f32"
                            else ctypes.c_double()
                        )
                        detail = Detail()
                        self.assertEqual(
                            cfn(*call, ctypes.byref(output), ctypes.byref(detail)), 0
                        )
                        actual = (
                            Fraction(output.num, output.den)
                            if isinstance(output, _Ratio)
                            else output.value
                        )
                        self.assertEqual(actual, result)

    def test_index_coverage_and_signatures(self) -> None:
        """A missing indexed C form, dispatch entry or page exclusion fails coverage."""
        page = (ROOT / "python/README.md").read_text()
        for row in ROWS:
            if row["module"] not in MODULES:
                self.assertIn(f"`{row['module']}.{row['function']}`", page)
                continue
            function, descriptor, _, _ = example(row)
            names = (
                descriptor.number_names
                if row["function"].endswith("_with")
                else descriptor.default_names
            )
            for i, (form, column) in enumerate(
                (("f32", "f32"), ("ratio", "ratio"), ("i64", "integer"))
            ):
                expected = (
                    None
                    if row[column] == "-"
                    else f"{row['module']}_{row['function']}_{form}"
                )
                self.assertEqual(names[i], expected)
                if expected:
                    self.assertTrue(
                        callable(
                            descriptor.c(
                                form, defaults=not row["function"].endswith("_with")
                            )
                        )
                    )
            signature = inspect.signature(function)
            self.assertIn("Fraction", str(signature))
            self.assertFalse(
                any(
                    name.endswith(("_f32", "_i64", "_ratio"))
                    for name in getattr(rb, row["module"]).__all__
                    if name != "peak_fallback_eddington_ratio"
                )
            )

    def test_rounded_integer_does_not_lose_bits(self) -> None:
        """Given an unrepresentable integer, rounded and mixed calls refuse it."""
        big = 2**53 + 1
        for value in (big, Fraction(big)):
            with self.subTest(value=value), self.assertRaises(ValueError):
                rb.kerr.gravitational_radius(value)
            with self.subTest(mixed=value), self.assertRaises(ValueError):
                rb.binary.chirp_mass_msun(value, 1.0)
        self.assertEqual(
            rb.kerr.gravitational_radius(2**53),
            rb.kerr.gravitational_radius(float(2**53)),
        )
        with self.assertRaises(OverflowError):
            rb.kerr.gravitational_radius(2**100)

    def test_zero_denominator_and_ratio_bounds(self) -> None:
        """A zero denominator cannot cross the Python or C ratio boundary."""
        with self.assertRaises(ZeroDivisionError):
            rb.kerr.horizon_radius_rg(Fraction(1, 0))
        fn = rb.kerr._horizon_radius_rg.c("ratio")
        out, detail = ctypes.c_double(-1), Detail()
        self.assertNotEqual(
            fn(_Ratio(1, 0), ctypes.byref(out), ctypes.byref(detail)), 0
        )
        self.assertEqual(out.value, -1)
        with self.assertRaises(OverflowError):
            rb.kerr.horizon_radius_rg(Fraction(1, 2**100))

    def test_f32_output_range_and_bool(self) -> None:
        """The f32 form refuses overflow; bool never becomes a real number."""
        with self.assertRaises(ValueError):
            rb.kerr.horizon_radius_rg(np.float32(math.inf))
        large = np.finfo(np.float32).max
        with self.assertRaises(ValueError):
            rb.accretion.eddington_luminosity_erg_s(large)
        self.assertTrue(
            math.isfinite(rb.accretion.eddington_luminosity_erg_s(float(large)))
        )
        for value in (False, True):
            with self.assertRaises(TypeError):
                rb.kerr.horizon_radius_rg(value)
            with self.assertRaises(TypeError):
                rb.kerr.horizon_radius_rg(value, correlation=[[1.0]])
        self.assertEqual(
            rb.kerr.horizon_radius_rg(Fraction(0)), rb.kerr.horizon_radius_rg(0.0)
        )

    def test_settings_and_dispatch_paths(self) -> None:
        """Generated selection retains explicit settings and uses each C form."""
        for module, name, args in (
            ("accretion", "eddington_luminosity_erg_s", [1]),
            ("kerr", "gravitational_radius", [1]),
        ):
            function = getattr(getattr(rb, module), name)
            for values in (
                args,
                [Fraction(v) for v in args],
                [np.float32(v) for v in args],
            ):
                changed = function(*values, settings={"constants.speed_of_light": 1e8})
                self.assertNotEqual(changed, function(*values))
        descriptor = rb.kerr._horizon_radius_rg
        for values, expected in (
            ([np.float32(0)], "f32"),
            ([Fraction(0)], "ratio"),
            ([0], "i64"),
            ([0.0], "plain"),
        ):
            with patch.object(descriptor, "c", wraps=descriptor.c) as call:
                rb.kerr.horizon_radius_rg(*values)
                self.assertEqual(call.call_args.args[0], expected)

    def test_no_implicit_numpy_import(self) -> None:
        """Ordinary use leaves the optional numpy module unloaded."""
        code = (
            "import sys; import pyrmathblackhole as rb; "
            'rb.kerr.horizon_radius_rg(0.0); assert "numpy" not in sys.modules'
        )
        result = subprocess.run(
            [sys.executable, "-c", code],
            capture_output=True,
            text=True,
            check=False,
            cwd=ROOT / "python",
        )
        self.assertEqual(result.returncode, 0, result.stderr)
