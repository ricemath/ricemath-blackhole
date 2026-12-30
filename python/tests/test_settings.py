"""Tests of the package. Run: python3 -m unittest discover -s python/tests (the C library must be built)."""
import os
import subprocess
import sys
import tempfile
import threading
import unittest
from fractions import Fraction
from pathlib import Path

__all__ = ["Api", "Sources", "SpecCases"]
HERE = os.path.dirname(os.path.abspath(__file__))
PKG_ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(PKG_ROOT)
sys.path.insert(0, PKG_ROOT)

import pyrmathblackhole as rb
from pyrmathblackhole import kerr


def read_cases():
    cases = []
    with open(os.path.join(REPO, "spec", "config_cases.tsv"), encoding="utf-8") as handle:
        for line in handle:
            row = line.rstrip("\n")
            if not row or row.startswith("#"):
                continue
            cols = row.split("\t")
            cols += [""] * (5 - len(cols))
            cid, form, text, expect, checks = cols[:5]
            text = text.replace("\\n", "\n").replace("\\r", "\r").replace("\\t", "\t")
            cases.append((cid, form, text, expect, checks))
    return cases


def run_py(code, env=None, cwd=None):
    full = os.environ.copy()
    for name in list(full):
        if name.startswith("RICEMATH_"):
            del full[name]
    full.update(env or {})
    full["PYTHONPATH"] = PKG_ROOT
    run = subprocess.run([sys.executable, "-c", code], env=full, cwd=cwd, capture_output=True, text=True, check=False)
    return run


class SpecCases(unittest.TestCase):
    def test_every_case_of_config_cases_tsv(self):
        cases = read_cases()
        self.assertGreaterEqual(len(cases), 40)
        for cid, form, text, expect, checks in cases:
            with self.subTest(case=cid):
                s = rb.Settings()
                apply = s.apply_yaml if form == "yaml" else s.apply_env_text
                words = expect.split()
                if words[0] == "ok":
                    self.assertEqual(apply(text), int(words[1]))
                else:
                    with self.assertRaises(rb.ConfigError) as ctx:
                        apply(text)
                    self.assertEqual(ctx.exception.kind, words[1])
                    self.assertEqual(ctx.exception.line, int(words[2]))
                    self.assertIsInstance(ctx.exception, ValueError)
                for check in filter(None, checks.split(";")):
                    key, pair = check.split("=")
                    value, sd = pair.split()
                    got = s.get(key)
                    self.assertEqual(float(got), float(value), key)
                    self.assertEqual(got.std_dev, float(sd), key)


class Api(unittest.TestCase):
    def test_defaults_yaml_roundtrip_and_fingerprint(self):
        a, b = rb.Settings(), rb.Settings()
        self.assertEqual(a.fingerprint(), b.fingerprint())
        b.constants.speed_of_light = 3e8
        self.assertNotEqual(a.fingerprint(), b.fingerprint())
        c = rb.Settings()
        c.apply_yaml(b.yaml())
        self.assertEqual(c, b)
        self.assertEqual(c.copy(), c)

    def test_from_file_matches_apply_file(self):
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / "ricemath.yml"
            path.write_text(rb.Settings().yaml(), encoding="utf-8")
            self.assertEqual(rb.Settings.from_file(path).fingerprint(), rb.Settings().fingerprint())

    def test_copy_is_independent(self):
        a = rb.Settings()
        b = a.copy()
        b.radiative_efficiency = 0.2
        self.assertEqual(float(a.radiative_efficiency), 0.1)

    def test_fraction_stays_exact(self):
        s = rb.Settings()
        s.radiative_efficiency = Fraction(1, 3)
        self.assertEqual(float(s.radiative_efficiency), 1 / 3)
        self.assertEqual(s.get("radiative_efficiency").std_dev, 0.0)
        s.radiative_efficiency = (0.2, 0.01)
        self.assertEqual(s.get("radiative_efficiency").std_dev, 0.01)

    def test_wrong_key_and_value(self):
        s = rb.Settings()
        with self.assertRaises(AttributeError):
            s.no_such_key = 1
        with self.assertRaises(AttributeError):
            _ = s.no_such_key
        with self.assertRaises(AttributeError):
            _ = s.constants.gravity
        with self.assertRaises(rb.ConfigError) as ctx:
            s.radiative_efficiency = 5
        self.assertEqual(ctx.exception.kind, "OutOfRange")
        self.assertEqual(ctx.exception.key, "radiative_efficiency")
        with self.assertRaises(ValueError):
            s.set("constants", "codata1900")

    def test_load_env_file_does_not_touch_environ(self):
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, ".env")
            Path(path).write_text("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3e8\nOTHER=1\n", encoding="utf-8")
            before = os.environ.copy()
            s = rb.load_env_file(path)
            self.assertEqual(float(s.constants.speed_of_light), 3e8)
            self.assertEqual(os.environ.copy(), before)
            Path(path).write_text("RICEMATH_BLACKHOLE_NOPE=1\n", encoding="utf-8")
            with self.assertRaises(rb.ConfigError) as ctx:
                rb.load_env_file(path)
            self.assertEqual((ctx.exception.file, ctx.exception.line), (path, 1))

    def test_from_env_mapping(self):
        s = rb.Settings.from_env({"RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT_SD": "5",
                                  "RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT": "3e8", "HOME": "x"})
        self.assertEqual(s.constants.speed_of_light.std_dev, 5.0)

    def test_four_threads_own_settings(self):
        results = {}

        def work(i):
            s = rb.Settings()
            s.constants.speed_of_light = 1e8 * (i + 1)
            v = 0.0
            for _ in range(200):
                assert float(s.constants.speed_of_light) == 1e8 * (i + 1)
                v = kerr.gravitational_radius(10.0, settings=s)
            results[i] = v

        threads = [threading.Thread(target=work, args=(i,)) for i in range(4)]
        for t in threads:
            t.start()
        for t in threads:
            t.join()
        self.assertEqual(len(results), 4)
        self.assertEqual(len(set(results.values())), 4)


class Sources(unittest.TestCase):
    def test_bad_file_at_import_names_file_and_line(self):
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, "ricemath.yml")
            Path(path).write_text("blackhole:\n  constants.gravity: 1\n", encoding="utf-8")
            run = run_py("import pyrmathblackhole", {"RICEMATH_CONFIG": path})
            self.assertNotEqual(run.returncode, 0)
            self.assertIn(path, run.stderr)
            self.assertIn("line 2", run.stderr)
            self.assertIn("ConfigError", run.stderr)

    def test_order_defaults_file_environment_program_argument(self):
        with tempfile.TemporaryDirectory() as d:
            path = os.path.join(d, "ricemath.yml")
            Path(path).write_text("blackhole:\n  constants.speed_of_light: 1e8\n  radiative_efficiency: 0.2\n"
                        "  constants.planck_constant: 7e-34\n", encoding="utf-8")
            code = (
                "import pyrmathblackhole as rb\n"
                "c=lambda s,k: float(s.get(k))\n"
                "s=rb.settings\n"
                "print(c(s,'constants.boltzmann_constant')==c(rb.Settings(),'constants.boltzmann_constant'))\n"  # default
                "print(c(s,'constants.planck_constant'))\n"  # file
                "print(c(s,'constants.speed_of_light'))\n"  # environment over file
                "print(c(s,'radiative_efficiency'))\n"  # file
                "s.radiative_efficiency=0.3\n"  # program
                "print(c(s,'radiative_efficiency'))\n"
                "print(c(rb.resolve({'radiative_efficiency':0.4}),'radiative_efficiency'))\n"  # argument
                "print(c(s,'radiative_efficiency'))\n"
            )
            run = run_py(code, {"RICEMATH_CONFIG": path, "RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT": "2e8"})
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertEqual(run.stdout.split(), ["True", "7e-34", "200000000.0", "0.2", "0.3", "0.4", "0.3"])

    def test_argument_changes_one_call_only(self):
        base = kerr.gravitational_radius(10.0)
        other = rb.Settings()
        other.constants.speed_of_light = 1e8
        self.assertNotEqual(kerr.gravitational_radius(10.0, settings=other), base)
        self.assertEqual(kerr.gravitational_radius(10.0), base)

    def test_no_file_read_without_config_variable(self):
        with tempfile.TemporaryDirectory() as d:
            for name in ("ricemath.yml", "ricemath.yaml", ".env"):
                Path(os.path.join(d, name)).write_text("blackhole:\n  radiative_efficiency: 0.9\n", encoding="utf-8")
            code = (
                "import sys\nopened=[]\n"
                "sys.addaudithook(lambda e,a: opened.append(str(a[0])) if e=='open' else None)\n"
                "import pyrmathblackhole as rb\n"
                "bad=[p for p in opened if p.endswith(('.yml','.yaml','.env'))]\n"
                "print(bad, float(rb.settings.radiative_efficiency))\n"
            )
            run = run_py(code, cwd=d)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertEqual(run.stdout.strip(), "[] 0.1")


if __name__ == "__main__":
    unittest.main()
