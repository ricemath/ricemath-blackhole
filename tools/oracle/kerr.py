"""Writes tests/data/kerr.tsv: reference values and derivatives of the functions of src/kerr.rs.

Run: python3 -I tools/oracle/kerr.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Each input is the exact
value of an f64. Derivatives of the radii at the ends of the spin range come from the implicit
derivative of F = r^2 - 6 r + 8 a sqrt(r) - 3 a^2; other derivatives come from mpmath numerical
differentiation at 50 digits. A derivative that is infinite is written `inf` or `-inf`.
Columns: function, three inputs (empty when unused), value, three derivatives (empty when unused).
"""
from fractions import Fraction
from pathlib import Path

from mpmath import acos, cbrt, cos, diff, mp, mpf, pi, sqrt

mp.dps = 50
ROOT = Path(__file__).resolve().parent.parent.parent


def constant(field):
    for line in (ROOT / "spec/constants.tsv").read_text().splitlines()[1:]:
        cells = line.split("\t")
        if cells[1] == field:
            return mpf(float(Fraction(cells[2])))
    raise KeyError(field)


GM = constant("solar_mass_parameter")
C = constant("speed_of_light")


def isco(a):
    z1 = 1 + cbrt(1 - a * a) * (cbrt(1 + a) + cbrt(1 - a))
    z2 = sqrt(3 * a * a + z1 * z1)
    s = 1 if a >= 0 else -1
    r = 3 + z2 - s * sqrt((3 - z1) * (3 + z1 + 2 * z2))
    assert abs(r * r - 6 * r + 8 * a * sqrt(r) - 3 * a * a) < mpf(10) ** -25
    return r


def d_isco(a):
    if a == 1:
        return mpf("-inf")
    r = isco(a)
    return -(8 * sqrt(r) - 6 * a) / (2 * r - 6 + 4 * a / sqrt(r))


def photon(a):
    return 2 * (1 + cos(mpf(2) / 3 * acos(-a)))


def eff(a):
    r = isco(a)
    return 1 - sqrt(1 - 2 / (3 * r))


def d_eff(a):
    if a == 1:
        return mpf("inf")
    r = isco(a)
    q = 2 / (3 * r)
    return d_isco(a) * (-q / r) / (2 * sqrt(1 - q))


def energy(a, r):
    return (r ** 1.5 - 2 * sqrt(r) + a) / (r ** 0.75 * sqrt(r ** 1.5 - 3 * sqrt(r) + 2 * a))


def freq(m, a, r):
    return C ** 3 / (2 * pi * GM * m) / (r ** 1.5 + a)


def radial(m, a, r):
    q = 1 - 6 / r + 8 * a * r ** -1.5 - 3 * a * a / r ** 2
    return freq(m, a, r) * sqrt(q)


def vertical(m, a, r):
    return freq(m, a, r) * sqrt(1 - 4 * a * r ** -1.5 + 3 * a * a / r ** 2)


def spin_of(eta):
    r = 2 / (3 * eta * (2 - eta))
    return sqrt(r) / 3 * (4 - sqrt(3 * r - 2))


SPINS = [-1, -0.9, -0.5, -1e-3, -1e-6, -1e-9, 0, 1e-9, 1e-6, 1e-3, 0.3, 0.5, 0.9, 0.99, 0.998, 1]
MASSES = [1.0, 10.0, 4e6]
RADII = [4.5, 6.0, 10.0, 100.0]
rows = []


def fmt(x):
    if x is None:
        return ""
    if x == mpf("inf"):
        return "inf"
    if x == mpf("-inf"):
        return "-inf"
    return mp.nstr(x, 30)


def add(name, inputs, value, grads):
    ins = [repr(float(x)) for x in inputs] + [""] * (3 - len(inputs))
    gs = [fmt(g) for g in grads] + [""] * (3 - len(grads))
    rows.append("\t".join([name] + ins + [fmt(value)] + gs))


for s in SPINS:
    a = mpf(s)
    add("horizon_radius_rg", [a], 1 + sqrt((1 - a) * (1 + a)),
        [mpf("-inf") if abs(a) == 1 else -a / sqrt(1 - a * a)])
    add("isco_radius_rg", [a], isco(a), [d_isco(a)])
    if a == 1:
        dp = mpf("-inf")
    elif a == -1:
        dp = diff(photon, a, direction=1)
    else:
        dp = diff(photon, a)
    add("photon_orbit_radius_rg", [a], photon(a), [dp])
    add("isco_efficiency", [a], eff(a), [d_eff(a)])
    eta = mpf(float(eff(a)))
    add("spin_from_isco_efficiency", [eta], spin_of(eta), [diff(spin_of, eta)])
    for r in RADII:
        r = mpf(r)
        add("orbit_specific_energy", [a, r], energy(a, r),
            [diff(energy, (a, r), (1, 0)), diff(energy, (a, r), (0, 1))])
        for m in MASSES:
            m = mpf(m)
            for name, fn in (("orbital_frequency_hz", freq), ("vertical_epicyclic_frequency_hz", vertical)):
                add(name, [m, a, r], fn(m, a, r),
                    [diff(fn, (m, a, r), (1, 0, 0)), diff(fn, (m, a, r), (0, 1, 0)),
                     diff(fn, (m, a, r), (0, 0, 1))])
    for k in (1.001, 1.5, 3.0, 20.0):
        r = mpf(float(isco(a) * mpf(k)))
        m = mpf(10.0)
        add("radial_epicyclic_frequency_hz", [m, a, r], radial(m, a, r),
            [diff(radial, (m, a, r), (1, 0, 0)), diff(radial, (m, a, r), (0, 1, 0)),
             diff(radial, (m, a, r), (0, 0, 1))])
for m in MASSES:
    m = mpf(m)
    add("gravitational_radius", [m], GM * m / C ** 2, [GM / C ** 2])

out = ROOT / "tests/data/kerr.tsv"
out.write_text("function\tin1\tin2\tin3\tvalue\td1\td2\td3\n" + "\n".join(rows) + "\n")
print(len(rows), "rows")


def row(name, p, val, ders, width=4):
    """One TSV line: name, inputs, value, derivatives, padded to `width` columns."""
    pad = [""] * (width - len(p))
    return "\t".join([name] + [repr(float(v)) for v in p] + pad + [mp.nstr(val, mp.dps - 10)]
                     + [mp.nstr(d, mp.dps - 10) for d in ders] + pad)
