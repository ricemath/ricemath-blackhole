"""Precision and dispatch checks for the generated Python number forms."""
import sys
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import pyrmathblackhole as rb


class NumberForms(unittest.TestCase):
    def test_rounded_integer_does_not_lose_bits(self):
        with self.assertRaises((ValueError, OverflowError)):
            rb.kerr.gravitational_radius(2**53 + 1)

    def test_fraction_and_bool(self):
        self.assertEqual(rb.kerr.horizon_radius_rg(Fraction(0)),
                         rb.kerr.horizon_radius_rg(0.0))
        with self.assertRaises((ValueError, TypeError)):
            rb.kerr.horizon_radius_rg(False)
