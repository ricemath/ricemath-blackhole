"""Wheel contract: a copy of python/ with the built C library in _lib/ gives a wheel that works alone.

Steps, in order: copy and place the library; build the wheel without network; count the C libraries in it;
unpack it into an empty folder; call one function from there. A missing build tool skips only the step that needs
it, with the reason. Run: python3 -m unittest discover -s python/tests (the C library must be built).
"""
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path
from typing import ClassVar

HERE = os.path.dirname(os.path.abspath(__file__))
PKG_ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(PKG_ROOT)
LIB_NAME = {"win32": "ricemath_blackhole_capi.dll", "darwin": "libricemath_blackhole_capi.dylib"}.get(
    sys.platform, "libricemath_blackhole_capi.so")
LIB_EXTENSIONS = (".so", ".dylib", ".dll")


def find_library():
    given = os.environ.get("PYRMATHBLACKHOLE_LIB")
    target = os.environ.get("CARGO_TARGET_DIR") or os.path.join(REPO, "target")
    for path in (given, *(os.path.join(target, p, LIB_NAME) for p in ("release", "debug"))):
        if path and os.path.isfile(path):
            return path
    return None


class TestWheelContract(unittest.TestCase):
    """The tests run in the order of their names; each one uses the result of the step before."""

    state: ClassVar[dict] = {}

    @classmethod
    def setUpClass(cls):
        cls.work = tempfile.mkdtemp(prefix="wheel-contract-")
        cls.state = {}

    @classmethod
    def tearDownClass(cls):
        shutil.rmtree(cls.work, ignore_errors=True)

    def need(self, key):
        if key not in self.state:
            self.skipTest(f"an earlier step did not run: {key}")
        return self.state[key]

    def test_1_copy_with_library(self):
        lib = find_library()
        if lib is None:
            self.skipTest("the built C library was not found (cargo build -p ricemath-blackhole-capi)")
        copy = os.path.join(self.work, "python")
        shutil.copytree(PKG_ROOT, copy, ignore=shutil.ignore_patterns(
            "__pycache__", "*.pyc", "build", "dist", "*.egg-info", "tests"))
        libdir = os.path.join(copy, "pyrmathblackhole", "_lib")
        for old in (os.listdir(libdir) if os.path.isdir(libdir) else []):
            if old.endswith(LIB_EXTENSIONS):
                Path(libdir, old).unlink()
        Path(libdir).mkdir(parents=True, exist_ok=True)
        shutil.copy(lib, os.path.join(libdir, LIB_NAME))
        self.assertTrue(os.path.isfile(os.path.join(libdir, LIB_NAME)))
        self.state["copy"] = copy

    def test_2_build_wheel_offline(self):
        copy = self.need("copy")
        missing = [m for m in ("setuptools", "wheel") if importlib.util.find_spec(m) is None]
        if missing:
            self.skipTest("build tool missing: " + ", ".join(missing))
        out = os.path.join(self.work, "dist")
        env = os.environ | {"PIP_NO_INDEX": "1", "PIP_DISABLE_PIP_VERSION_CHECK": "1"}
        run = subprocess.run([sys.executable, "-m", "pip", "wheel", "--no-build-isolation", "--no-deps",
                              "--no-index", "-q", "-w", out, copy], capture_output=True, text=True, env=env,
                             cwd=self.work, check=False)
        if run.returncode != 0 and "No module named pip" in run.stderr:
            self.skipTest("build tool missing: pip")
        self.assertEqual(run.returncode, 0, run.stderr[-2000:])
        wheels = [f for f in os.listdir(out) if f.endswith(".whl")]
        self.assertEqual(len(wheels), 1, wheels)
        self.state["wheel"] = os.path.join(out, wheels[0])

    def test_3_wheel_has_exactly_one_c_library(self):
        wheel = self.need("wheel")
        with zipfile.ZipFile(wheel) as z:
            libs = [n for n in z.namelist() if n.endswith(LIB_EXTENSIONS)]
        self.assertEqual(libs, [f"pyrmathblackhole/_lib/{LIB_NAME}"])

    def test_4_unpack_and_call_one_function(self):
        wheel = self.need("wheel")
        empty = os.path.join(self.work, "installed")
        Path(empty).mkdir()
        with zipfile.ZipFile(wheel) as z:
            z.extractall(empty)
        env = {k: v for k, v in os.environ.items() if k not in ("PYRMATHBLACKHOLE_LIB", "PYTHONPATH")}
        code = ("import sys; sys.path.insert(0, sys.argv[1]); import pyrmathblackhole as rb; "
                "assert rb.__file__.startswith(sys.argv[1]), rb.__file__; print(rb.kerr.isco_radius_rg(0.0)); "
                "from importlib.resources import files; "
                "assert files('pyrmathblackhole').joinpath('assistant.json').read_bytes() == "
                "open(sys.argv[2], 'rb').read()")
        catalog = os.path.join(REPO, "docs", "assistant", "functions.json")
        run = subprocess.run([sys.executable, "-I", "-c", code, empty, catalog],
                             capture_output=True, text=True,
                             env=env, cwd=empty, check=False)
        self.assertEqual(run.returncode, 0, run.stderr[-2000:])
        self.assertEqual(run.stdout.strip(), "6.0")


if __name__ == "__main__":
    unittest.main()
