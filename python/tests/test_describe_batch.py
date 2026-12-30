"""Tests of `Settings.describe` and of the `_batch` functions."""
import os
import re
import sys
import tempfile
import unittest
from array import array

HERE = os.path.dirname(os.path.abspath(__file__))
PKG_ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(PKG_ROOT)
sys.path.insert(0, PKG_ROOT)

from pathlib import Path
from typing import Any

import pyrmathblackhole as rb
from pyrmathblackhole import gw, kerr

_kerr: Any = kerr
_gw: Any = gw
isco_batch = _kerr.isco_radius_rg_batch
gw_batch = _gw.gw_frequency_hz_batch


class TestDescribe(unittest.TestCase):
    def test_source_from_each_of_the_four_places(self):
        s = rb.Settings()
        with tempfile.TemporaryDirectory() as folder:
            path = os.path.join(folder, "c.yml")
            Path(path).write_text("blackhole:\n  bondi_radius_factor: 1.5\n  bondi_radius_factor_sd: 0.1\n")
            s.apply_file(path)
        s.apply_env({"RICEMATH_BLACKHOLE_HILLS_CRITICAL_RADIUS_RG": "3.5"})
        s.set("radiative_efficiency", (0.2, 0.01))
        d: Any = s.describe(as_dict=True)
        self.assertEqual(d["fallback_decay_index"]["source"], {"kind": "default"})
        self.assertEqual(d["bondi_radius_factor"]["source"], {"kind": "file", "name": path, "line": 2})
        self.assertEqual(d["hills_critical_radius_rg"]["source"],
                         {"kind": "environment", "name": "RICEMATH_BLACKHOLE_HILLS_CRITICAL_RADIUS_RG"})
        self.assertEqual(d["radiative_efficiency"]["source"]["kind"], "program")
        self.assertEqual((d["radiative_efficiency"]["value"], d["radiative_efficiency"]["std_dev"]), (0.2, 0.01))
        self.assertEqual(d["bondi_radius_factor"]["std_dev"], 0.1)

    def test_fields_and_text(self):
        d: Any = rb.Settings().describe(as_dict=True)
        for row in d.values():
            self.assertEqual(set(row), {"value", "std_dev", "unit", "citation", "source"})
            self.assertTrue(row["citation"])
        self.assertIn("constants.speed_of_light", d)
        text: Any = rb.Settings().describe()
        self.assertEqual(len(text.splitlines()), len(d))
        self.assertTrue(re.search(r"^constants.speed_of_light = 299792458.0 .*source: default$", text, re.MULTILINE))

    def test_named_set_marks_its_coefficients_and_copy_keeps_sources(self):
        s = rb.Settings()
        s.set("density_boost", "dubois12_boost")
        d: Any = s.copy().describe(as_dict=True)
        self.assertEqual(d["density_boost.slope"]["source"]["kind"], "program")
        self.assertEqual(rb.Settings().describe(as_dict=True)["density_boost.slope"]["source"]["kind"], "default")

    def test_env_text_names_file_and_failed_apply_marks_nothing(self):
        s = rb.Settings()
        s.apply_env_text("RICEMATH_BLACKHOLE_BONDI_HOYLE_FACTOR=1.2\n", file="x.env")
        src = s.describe(as_dict=True)["bondi_hoyle_factor"]["source"]
        self.assertEqual(src["kind"], "environment")
        self.assertIn("x.env", src["name"])
        with self.assertRaises(rb.ConfigError):
            s.apply_yaml("blackhole:\n  nope: 1\n")
        self.assertEqual(s.describe(as_dict=True)["fallback_decay_index"]["source"], {"kind": "default"})


class TestBatch(unittest.TestCase):
    def test_equals_plain_calls_for_list_array_and_buffer(self):
        spins = [-0.5, 0.0, 0.3, 0.99]
        want = [kerr.isco_radius_rg(x) for x in spins]
        for given in (spins, array("d", spins), memoryview(array("d", spins)), array("f", [0.5, 0.25])):
            out = isco_batch(given)
            self.assertIsInstance(out, array)
            self.assertEqual(out.typecode, "d")
        self.assertEqual(list(isco_batch(spins)), want)
        self.assertEqual(list(isco_batch(array("d", spins))), want)
        self.assertEqual(list(isco_batch(memoryview(array("d", spins)))), want)

    def test_settings_and_empty_and_errors(self):
        self.assertEqual(len(isco_batch([])), 0)
        out = gw_batch([1.0, 2.0], [0.0, 0.1], settings=rb.Settings())
        self.assertEqual(out[1], gw.gw_frequency_hz(2.0, 0.1))
        with self.assertRaises(ValueError):
            gw_batch([1.0], [0.0, 0.1])
        with self.assertRaises(TypeError):
            isco_batch([0.0], settings=rb.Settings())
        with self.assertRaises(rb.RicemathError) as ctx:
            isco_batch([0.0, 0.1, 5.0])
        self.assertEqual(ctx.exception.index, 2)

    def test_every_header_batch_function_has_a_python_form(self):
        header = Path(REPO, "capi", "include", "ricemath_blackhole.h").read_text(encoding="utf-8")
        names = re.findall(r"rm_blackhole_batch_(\w+?)(?:_with)?\(", header)
        self.assertGreaterEqual(len(names), 7)
        for name in names:
            self.assertTrue(any(hasattr(m, f"{name}_batch") for m in (kerr, gw)), name)


if __name__ == "__main__":
    unittest.main()
