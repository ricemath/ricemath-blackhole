"""Writes tests/fixtures/exact_numbers.tsv: the f64 bits of exact fractions and of two constants.

Run: python3 -I tools/oracle/exact_numbers.py   (needs mpmath for the two constants)
Columns: kind, id, numerator, denominator, the 16 hexadecimal digits of the f64.
"""
import struct
from fractions import Fraction
from pathlib import Path

from mpmath import mp, mpf, pi

ROOT = Path(__file__).resolve().parent.parent.parent
FRACTIONS = [
    (1, 3), (2, 3), (-1, 5), (1, 10), (4, 405), (743, 336), (46, 25515),
    (9007199254740992, 1), (1, 9007199254740992), (9007199254740991, 9007199254740992),
    (8999999999999989, 9007199254740881), (1234567890123456, 7654321098765431),
    (4503599627370497, 3), (123456789, 987654321),
]


def bits(value):
    return struct.pack(">d", float(value)).hex()


def source_value(field):
    for line in (ROOT / "spec/constants.tsv").read_text().splitlines()[1:]:
        cells = line.split("\t")
        if cells[1] == field:
            return Fraction(cells[2])
    raise KeyError(field)


def main():
    mp.dps = 60
    rows: list[tuple[str, str, int | str, int | str, str]] = [("fraction", f"{n}/{d}", n, d, bits(Fraction(n, d))) for n, d in FRACTIONS]
    h, c, k, au = (mpf(source_value(f).numerator) / source_value(f).denominator
                   for f in ("planck_constant", "speed_of_light", "boltzmann_constant",
                             "astronomical_unit"))
    sigma = 2 * pi**5 * k**4 / (15 * h**3 * c**2)
    parsec = 648000 / pi * au
    rows.append(("constant", "stefan_boltzmann_constant", "-", "-", bits(sigma)))
    rows.append(("constant", "parsec", "-", "-", bits(parsec)))
    out = ROOT / "tests/fixtures/exact_numbers.tsv"
    out.write_text("kind\tid\tnumerator\tdenominator\tbits\n"
                   + "".join("\t".join(map(str, r)) + "\n" for r in rows))


main()
