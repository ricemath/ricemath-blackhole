"""Writes tests/data/binary.tsv: reference values and derivatives for src/binary.rs and src/gw.rs.

Run: python3 -I tools/oracle/binary.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Derivatives come from
mpmath numerical differentiation at 50 digits. Columns: name, four inputs (empty when unused), value,
four derivatives (empty when unused). Rows whose name starts with `check_` are not functions of the
crate: they are independent checks (numerical average, exact integral of Peters 1964 as printed in Eq. 1
of Mandel 2021, Legendre series).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant, row
from mpmath import cos, diff, log, mp, mpf, pi, quad, sin

mp.dps = 50
GM = constant("solar_mass_parameter")
C = constant("speed_of_light")
PC = constant("parsec")
YEAR = constant("julian_year")
C1, N1, C2, N2, C3, N3 = mpf("0.27"), 10, mpf("0.33"), 20, mpf("0.2"), 1000


def chirp(m1, m2):
    return (m1 * m2) ** (mpf(3) / 5) / (m1 + m2) ** (mpf(1) / 5)


def enh(e):
    return (1 + mpf(73) / 24 * e ** 2 + mpf(37) / 96 * e ** 4) / (1 - e ** 2) ** (mpf(7) / 2)


def tc(m1, m2, a):
    return mpf(5) / 256 * C ** 5 * (a * PC) ** 4 / (GM ** 3 * m1 * m2 * (m1 + m2)) / YEAR


def merger(m1, m2, a, e):
    f = 1 + C1 * e ** N1 + C2 * e ** N2 + C3 * e ** N3
    return tc(m1, m2, a) * f * (1 - e ** 2) ** (mpf(7) / 2)


def hardening(a, rho, sigma, h):
    return sigma * 1000 / (GM * rho / PC ** 3 * h * a * PC) / YEAR


def freq(p, z):
    return 2 / (p * YEAR * (1 + z))


def strain(mc, f, d):
    return 4 * (GM * mc) ** (mpf(5) / 3) * (pi * f) ** (mpf(2) / 3) / (C ** 4 * d * 1000000 * PC)


def hc(f, a, fref, alpha):
    return a * (f / fref) ** alpha


def hd(theta):
    x = sin(theta / 2) ** 2
    return mpf(1) / 2 - x / 4 + mpf(3) / 2 * x * log(x)


def enh_average(e):
    """Mean over the true anomaly of the radiated power of a Kepler orbit, per circular power."""
    def g(p):
        u = 1 + e * cos(p)
        return u ** 2 * (12 * u ** 2 + e ** 2 * sin(p) ** 2)

    return quad(g, [0, pi, 2 * pi]) / (2 * pi) / 12 / (1 - e ** 2) ** (mpf(7) / 2)


def merger_exact(m1, m2, a, e0):
    """Eq. 1 of Mandel 2021 (Peters 1964): the integral over the eccentricity."""
    def integrand(e):
        return e ** (mpf(29) / 19) * (1 + mpf(121) / 304 * e ** 2) ** (mpf(1181) / 2299) / (1 - e ** 2) ** (mpf(3) / 2)

    pre = (mpf(48) / 19 * ((1 - e0 ** 2) / (e0 ** (mpf(12) / 19) * (1 + mpf(121) / 304 * e0 ** 2) ** (mpf(870) / 2299))) ** 4)
    return tc(m1, m2, a) * pre * quad(integrand, [0, e0 / 2, e0])


def hd_series(theta, top=3000):
    c = cos(theta)
    total = mpf(0)
    p_prev, p_now = mpf(1), c  # Legendre recurrence: P_0, P_1
    for ell in range(1, top):
        p_prev, p_now = p_now, ((2 * ell + 1) * c * p_now - ell * p_prev) / (ell + 1)
        n = ell + 1
        if n >= 2:
            total += mpf(3) / 2 * (2 * n + 1) / ((n + 2) * (n + 1) * n * (n - 1)) * p_now
    return total


PAIRS = [(1e8, 1e8, 0.01), (3e7, 1e6, 0.05), (1e9, 2e8, 0.3)]
CASES = [
    ("chirp_mass_msun", chirp, [(1e8, 1e8), (3e7, 1e6), (1e9, 2e8)]),
    ("eccentricity_enhancement", enh, [(0.1,), (0.5,), (0.9,)]),
    ("merger_time_yr", merger, [p + (e,) for p in PAIRS for e in (0.0, 0.3, 0.8, 0.95)][1:]),
    ("stellar_hardening_time_yr", hardening, [(1.0, 1e5, 200.0, 16.0), (0.1, 1e6, 150.0, 10.0), (3.0, 1e4, 300.0, 20.0)]),
    ("gw_frequency_hz", freq, [(1.0, 0.0), (0.1, 0.5), (3.0, 2.0)]),
    ("strain_amplitude_face_on", strain, [(1e9, 1e-8, 100.0), (3e8, 3e-9, 16.5), (5e9, 2e-8, 1000.0)]),
    ("background_characteristic_strain", hc, [(1e-8, 1e-15, 3.17e-8, -2 / 3), (5e-9, 2e-15, 3.17e-8, -0.5), (2e-8, 1e-15, 1e-8, 1.5)]),
    ("hellings_downs", hd, [(0.3,), (1.0,), (2.0,), (3.0,)]),
]


lines = []
for name, fn, points in CASES:
    for p in points:
        x = [mpf(v) for v in p]
        val = fn(*x)
        ders = []
        for i in range(len(x)):
            if name == "merger_time_yr" and i == 3 and x[3] == 0:
                ders.append(mpf(0))
            else:
                ders.append(diff(lambda t, fn=fn, x=x, i=i: fn(*x[:i], t, *x[i + 1:]), x[i]))
        lines.append(row(name, p, val, ders))

mp.dps = 30
for e in (0.1, 0.5, 0.9, 0.99):
    lines.append(row("check_enhancement_average", (e,), enh_average(mpf(e)), [mpf(0)]))
for e in (0.05, 0.2, 0.5, 0.8, 0.95, 0.99):
    lines.append(row("check_merger_exact", (1e8, 1e8, 0.01, e), merger_exact(mpf(1e8), mpf(1e8), mpf(0.01), mpf(e)), [mpf(0)] * 4))
mp.dps = 20
for th in (0.3, 1.0, 2.0, 3.0):
    lines.append(row("check_hd_legendre", (th,), hd_series(mpf(th)), [mpf(0)]))
(ROOT / "tests" / "data" / "binary.tsv").write_text("\n".join(lines) + "\n")
