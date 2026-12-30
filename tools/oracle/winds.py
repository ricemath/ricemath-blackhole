"""Writes tests/data/winds.tsv: reference values and derivatives for src/winds.rs and src/subgrid.rs.

Run: python3 -I tools/oracle/winds.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Derivatives come from
mpmath numerical differentiation at 50 digits. Columns: function, five inputs (empty when unused), value,
five derivatives (empty when unused). Only points away from a seam are written.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant  # same constants.tsv reader
from mpmath import cbrt, diff, mp, mpf, pi, sqrt

mp.dps = 50
GM = constant("solar_mass_parameter")
G = constant("gravitational_constant")
C = constant("speed_of_light")
MP = constant("proton_mass")
SIGMA_T = constant("thomson_cross_section")
YEAR = constant("julian_year")
MSUN = GM / G
ETA = mpf(0.1)  # f64 value of the exact 1/10
MU_E = mpf(1)
KAPPA = SIGMA_T / (MP * MU_E)


def m_sigma(s, f):
    return f * KAPPA * (s * 1000) ** 4 / (pi * G * GM)


def shell(s, l, q):
    return cbrt(2 * ETA * l * q * s * s * (C / 1000) / 3)


def outflow(s, l, q, g):
    return shell(s, l, q) * (g + 1) / 2


def bhl(m, rho, cs, v):
    w = cs * cs + v * v
    return 4 * pi * (GM * m) ** 2 * rho / (w * sqrt(w)) * YEAR / MSUN


def edd(m):
    return 4 * pi * GM * m * MP * C * MU_E / SIGMA_T / (ETA * C ** 2) * YEAR / MSUN


def capped(m, rho, cs, v, b):
    return min(b * bhl(m, rho, cs, v), edd(m))


def rot(cs, v, c):
    return min(mpf(1), (cs / v) ** 3 / c)


N_STAR = mpf(0.1)  # f64 value of 0.1 cm^-3 (set bs09_boost)
SLOPE = mpf(2)
EPS_F = mpf(0.15)  # f64 value (set bs09_feedback)
ERG_PER_W = mpf(10) ** 7


def boost(n):
    return max(mpf(1), (n / N_STAR) ** SLOPE)


def power(mdot):
    return EPS_F * ETA * mdot * MSUN / YEAR * C ** 2 * ERG_PER_W


def growth(mdot):
    return (1 - ETA) * mdot


CASES = [
    ("momentum_driven_critical_mass_msun", m_sigma, [(200, 0.16), (100, 1), (300, 0.5)]),
    ("energy_driven_shell_speed_km_s", shell, [(200, 1, 1), (150, 0.3, 2), (400, 2, 0.5)]),
    ("energy_driven_outflow_speed_km_s", outflow,
     [(200, 1, 1, 5 / 3), (150, 0.3, 2, 1.4), (400, 2, 0.5, 1.1)]),
    ("capped_bondi_rate_msun_yr", capped,
     [(1e6, 1e-20, 1e5, 1e4, 5), (1e6, 1e-12, 1e5, 0, 100), (1e8, 1e-18, 3e5, 1e5, 1), (1e6, 1e-5, 1e5, 0, 10)]),
    ("density_boost_factor", boost, [(1,), (5.5,), (0.3,), (40,)]),
    ("thermal_feedback_power_erg_s", power, [(1,), (0.01,), (50,)]),
    ("black_hole_growth_rate_msun_yr", growth, [(2,), (0.3,), (100,)]),
    ("rotation_limited_accretion_factor", rot,
     [(1e5, 3e5, 1), (2e5, 1e5, 2), (1e4, 1e5, 0.5)]),
]

def partial(fn, x, i):
    """Return the function of argument i with the other arguments fixed at x."""

    def g(t):
        return fn(*x[:i], t, *x[i + 1:])

    return g


lines = []
for name, fn, points in CASES:
    for p in points:
        x = [mpf(v) for v in p]
        val = fn(*x)
        ders = [diff(partial(fn, x, i), x[i]) for i in range(len(x))]
        pad = [""] * (5 - len(x))
        row = [name] + [repr(float(v)) for v in p] + pad + [mp.nstr(val, mp.dps - 10)] + [mp.nstr(d, mp.dps - 10) for d in ders] + pad
        lines.append("\t".join(row))
(ROOT / "tests" / "data" / "winds.tsv").write_text("\n".join(lines) + "\n")
