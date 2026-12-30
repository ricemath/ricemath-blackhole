"""Writes tests/data/orbit.tsv: reference values and derivatives for src/orbit.rs.

Run: python3 -I tools/oracle/orbit.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Kepler's equation is solved
with mpmath `findroot`, the true anomaly comes from the half-angle form with `atan2`, and derivatives come
from mpmath numerical differentiation at 50 digits. Columns: name, six inputs (empty when unused), value,
six derivatives (empty when unused). Rows whose name starts with `check_` are independent checks:
- check_rv: dz/dt from dz/dE and dE/dt = 2 pi / (P (1 - e cos E)), in km/s;
- check_redshift: G M / (r c^2) + v^2 / (2 c^2) with v^2 from the derivatives of the three coordinates;
- check_precession: angle between two pericentres in the Schwarzschild metric, minus 2 pi, from the exact
  orbit integral (units G M / c^2 = 1).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant, row
from mpmath import atan2, cos, diff, findroot, log, mp, mpf, nint, pi, quad, sin, sqrt

GM = constant("solar_mass_parameter")
C = constant("speed_of_light")
AU = constant("astronomical_unit")
YEAR = constant("julian_year")


def period(m, a):
    return 2 * pi * sqrt((a * AU) ** 3 / (GM * m)) / YEAR


def kepler(m, e):
    return findroot(lambda x: x - e * sin(x) - m, m + e * sin(m), tol=mpf(10) ** -45)


def true_anomaly(ea, e):
    f = 2 * atan2(sqrt(1 + e) * sin(ea / 2), sqrt(1 - e) * cos(ea / 2))
    return f + 2 * pi * nint((ea - f) / (2 * pi))


def pos(a, e, i, node, w, ea):
    r = a * (1 - e * cos(ea))
    u = w + true_anomaly(ea, e)
    north = r * (cos(node) * cos(u) - sin(node) * sin(u) * cos(i))
    east = r * (sin(node) * cos(u) + cos(node) * sin(u) * cos(i))
    return north, east, r * sin(i) * sin(u)


def north(*x):
    return pos(*x)[0]


def east(*x):
    return pos(*x)[1]


def velocity(m, a, e, i, w, ea):
    """Velocity vector in m/s from the derivatives of north, east and z (node 0, a in au)."""
    dedt = 2 * pi / (period(m, a) * YEAR * (1 - e * cos(ea)))
    return [diff(lambda t, k=k: pos(a * AU, e, i, mpf(0), w, t)[k], ea) * dedt for k in range(3)]


def rv(m, a, e, i, w, ea):
    return velocity(m, a, e, i, w, ea)[2] / 1000


def v2(m, a, e, i, w, ea):
    return sum(v * v for v in velocity(m, a, e, i, w, ea))


def redshift(m, a, e, ea):
    r = a * AU * (1 - e * cos(ea))
    return GM * m / (r * C ** 2) + v2(m, a, e, mpf(1), mpf(0), ea) / (2 * C ** 2)


def precession(m, a, e):
    return 6 * pi * GM * m / (C ** 2 * a * AU * (1 - e ** 2))


def roemer(a, e, i, w, ea):
    return pos(a * AU, e, i, mpf(0), w, ea)[2] / C


def shapiro(m, e, i, w, ea):
    """-(2 G M / c^3) ln((r - z) / a), with r and z from the positions (a = 1)."""
    z = pos(mpf(1), e, i, mpf(0), w, ea)[2]
    r = 1 - e * cos(ea)
    return -2 * GM * m / C ** 3 * log(r - z)


def schwarzschild_exact(m, a_au, e):
    """Pericentre advance of the exact Schwarzschild orbit; length unit G M / c^2."""
    a = a_au * AU * C ** 2 / (GM * m)
    up, ua = 1 / (a * (1 - e)), 1 / (a * (1 + e))
    u3 = mpf(1) / 2 - up - ua
    # (du/dphi)^2 = 2 (u - ua) (up - u) (u3 - u); u = ua + (up - ua) sin^2(t)
    dphi = 2 * quad(lambda t: 2 / sqrt(2 * (u3 - ua - (up - ua) * sin(t) ** 2)), [0, pi / 2])
    return dphi - 2 * pi


SKY = [(0.1, 0.5, 1.0, 0.7, 2.0, 0.8), (0.2, 0.9, 2.5, -1.0, 4.0, 3.5), (0.05, 0.3, 0.4, 5.0, -1.5, -2.0)]
RV = [(4e6, 1000.0, 0.5, 1.2, 0.7, 0.9), (4e6, 200.0, 0.9, 2.5, -1.0, 3.0), (1.0, 1.0, 0.1, 0.5, 3.0, -1.0)]
CASES = [
    ("orbital_period_yr", period, 2, [(1.0, 1.0), (4e6, 1000.0), (4.3e6, 0.5)]),
    ("eccentric_anomaly_rad", kepler, 2, [(0.5, 0.1), (1.0, 0.9), (3.0, 0.5), (-2.0, 0.7), (10.0, 0.3),
                                         (1e-3, 0.999), (3.1, 0.99), (0.2, 0.999999), (7.0, 0.2)]),
    ("true_anomaly_rad", true_anomaly, 2, [(0.5, 0.1), (2.0, 0.9), (-1.0, 0.5), (4.0, 0.7), (8.0, 0.3)]),
    ("sky_offset_north_arcsec", north, 6, SKY),
    ("sky_offset_east_arcsec", east, 6, SKY),
    ("radial_velocity_km_s", rv, 6, RV),
    ("schwarzschild_precession_rad", precession, 3, [(4e6, 1000.0, 0.5), (1e6, 50.0, 0.1), (1.0, 1.0, 0.9)]),
    ("relativistic_redshift", redshift, 4, [(4e6, 1000.0, 0.5, 0.9), (4e6, 200.0, 0.9, 3.0), (1.0, 1.0, 0.1, -1.0)]),
    ("roemer_delay_s", roemer, 5, [(1000.0, 0.5, 1.2, 0.7, 0.9), (200.0, 0.9, 2.5, -1.0, 3.0), (1.0, 0.1, 0.5, 3.0, -1.0)]),
    ("shapiro_delay_s", shapiro, 5, [(4e6, 0.5, 1.2, 0.7, 0.9), (4e6, 0.9, 2.5, -1.0, 3.0), (1.0, 0.1, 0.5, 3.0, -1.0)]),
]

lines = []
for name, fn, n, points in CASES:
    for p in points:
        x = [mpf(v) for v in p]
        val = fn(*x)
        ders = [diff(lambda t, fn=fn, x=x, i=i: fn(*x[:i], t, *x[i + 1:]), x[i]) for i in range(n)]
        lines.append(row(name, p, val, ders, width=6))

for p in RV:
    lines.append(row("check_rv", p, rv(*[mpf(v) for v in p]), [mpf(0)] * 6, width=6))
for p in ((4e6, 1000.0, 0.5, 0.9), (4e6, 200.0, 0.9, 3.0), (1.0, 1.0, 0.1, -1.0)):
    lines.append(row("check_redshift", p, redshift(*[mpf(v) for v in p]), [mpf(0)] * 4, width=6))
with mp.workdps(30):
    for p in ((1e6, 1000.0, 0.5), (1e6, 1000.0, 0.1), (1e6, 100000.0, 0.5)):
        lines.append(row("check_precession", p, schwarzschild_exact(*[mpf(v) for v in p]), [mpf(0)] * 3, width=6))
(ROOT / "tests" / "data" / "orbit.tsv").write_text("\n".join(lines) + "\n")
