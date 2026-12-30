"""The user page python/README.md: its examples run and their output is compared; each function is listed."""
import doctest
import os
import sys
import unittest
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__))
PKG_ROOT = os.path.dirname(HERE)
sys.path.insert(0, PKG_ROOT)

import pyrmathblackhole as rb

PAGE = os.path.join(PKG_ROOT, "README.md")


class TestUserPage(unittest.TestCase):
    def test_mark(self):
        with open(PAGE, encoding="utf-8") as handle:
            self.assertTrue(handle.readline().startswith("<!-- user-page -->"))

    def test_examples_run_and_output_matches(self):
        # one-line reason: the page is the documentation, so its examples are the test.
        result = doctest.testfile(PAGE, module_relative=False, globs={}, optionflags=0, verbose=False)
        self.assertEqual(result.failed, 0)
        self.assertGreater(result.attempted, 10)

    def test_every_function_is_listed(self):
        page = Path(PAGE).read_text(encoding="utf-8")
        for name in ("kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit"):
            for function in getattr(rb, name).__all__:
                if not function.endswith("_batch"):
                    self.assertIn(f"`{name}.{function}`", page)


if __name__ == "__main__":
    unittest.main()
