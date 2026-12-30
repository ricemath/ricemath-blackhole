"""Writes tests/data/tde.tsv: reference values and derivatives for src/tde.rs.

Run: python3 -I tools/oracle/tde.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Derivatives come from
mpmath numerical differentiation at 50 digits. Columns: function, four inputs (empty when unused), value,
four derivatives (empty when unused).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant
from mpmath import cbrt, diff, mp, mpf, pi, sqrt

mp.dps = 50
GM = constant("solar_mass_parameter")
G = constant("gravitational_constant")
C = constant("speed_of_light")
MP = constant("proton_mass")
SIGMA_T = constant("thomson_cross_section")
YEAR = constant("julian_year")
RSUN = constant("solar_radius")
MSUN = GM / G
ETA = mpf(1)
X = mpf(2)
K = mpf(1)
W = mpf(1) / 2
N = mpf(5.0 / 3.0)  # the f64 value of 5/3, as in spec/settings.tsv
MU_E = mpf(1)
Q = mpf(0.1)  # f64 value of the exact 1/10


def rt(M, m, R):
    return R * RSUN * cbrt(ETA ** 2 * M / m)


def rt_rg(M, m, R):
    return rt(M, m, R) * C ** 2 / (GM * M)


def beta(M, m, R, rp):
    return rt(M, m, R) / rp


def hills(m, R):
    gmh = ETA * (R * RSUN * C ** 2 / X) ** mpf(1.5) / sqrt(GM * m)
    return gmh / GM


def deps(M, m, R):
    return K * GM * M * R * RSUN / rt(M, m, R) ** 2


def tfb(M, m, R):
    return 2 * pi * GM * M / (2 * deps(M, m, R)) ** mpf(1.5) / YEAR


def peak(M, m, R):
    return (N - 1) * W * m / tfb(M, m, R)


def rate(t, M, m, R):
    return peak(M, m, R) * (t / tfb(M, m, R)) ** (-N)


def ratio(M, m, R):
    ledd = 4 * pi * GM * M * MP * C * MU_E / SIGMA_T
    mdot = ledd / (Q * C ** 2) * YEAR / MSUN
    return peak(M, m, R) / mdot


def tedd(M, m, R):
    return tfb(M, m, R) * ratio(M, m, R) ** (1 / N)


STAR = [(1e6, 1, 1), (1e7, 0.5, 0.6), (3e5, 2, 1.7), (1e6, 10, 4)]
CASES = [
    ("tidal_radius", rt, STAR),
    ("tidal_radius_rg", rt_rg, STAR),
    ("penetration_factor", beta, [(1e6, 1, 1, 3e10), (1e7, 0.5, 0.6, 1e11), (3e5, 2, 1.7, 5e9)]),
    ("hills_mass_msun", hills, [(1, 1), (0.5, 0.6), (3, 2.5)]),
    ("debris_energy_spread", deps, STAR),
    ("fallback_time_yr", tfb, STAR),
    ("peak_fallback_rate_msun_yr", peak, STAR),
    ("fallback_rate_msun_yr", rate,
     [(0.5, 1e6, 1, 1), (3, 1e7, 0.5, 0.6), (0.2, 3e5, 2, 1.7), (10, 1e6, 10, 4)]),
    ("peak_fallback_eddington_ratio", ratio, STAR),
    ("super_eddington_end_time_yr", tedd, [(1e6, 1, 1), (1e7, 0.5, 0.6), (3e5, 2, 1.7)]),
]


def partial(fn, x, i):
    def g(t):
        return fn(*x[:i], t, *x[i + 1:])

    return g


lines = []
for name, fn, points in CASES:
    for p in points:
        x = [mpf(v) for v in p]
        val = fn(*x)
        ders = [diff(partial(fn, x, i), x[i]) for i in range(len(x))]
        pad = [""] * (4 - len(x))
        row = ([name] + [repr(float(v)) for v in p] + pad + [mp.nstr(val, mp.dps - 10)]
               + [mp.nstr(d, mp.dps - 10) for d in ders] + pad)
        lines.append("\t".join(row))
(ROOT / "tests" / "data" / "tde.tsv").write_text("\n".join(lines) + "\n")
