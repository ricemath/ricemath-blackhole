"""Writes tests/data/remnant.tsv: reference values and derivatives for src/remnant.rs.

Run: python3 -I tools/oracle/remnant.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. The coefficients are read
from spec/calibrations/shipped.tsv. Derivatives come from mpmath numerical differentiation at 50 digits.
Columns: name, seven inputs (empty when unused), value, seven derivatives (empty when unused). A name
`qnm_frequency_hz:<set>` or `qnm_quality_factor:<set>` gives the key of the mode set. Rows whose name
starts with `check_` are independent checks: `check_isco_energy` (input: spin; value E_ISCO from the
closed form at 50 digits), `check_isco_radius` (input: spin; value: r).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant, row
from mpmath import cbrt, cos, diff, mp, mpf, pi, sin, sqrt

mp.dps = 50
GM = constant("solar_mass_parameter")
C = constant("speed_of_light")


def coefficient(key, name):
    for line in (ROOT / "spec/calibrations/shipped.tsv").read_text().splitlines()[1:]:
        cells = line.split("\t")
        if cells[0] == key and cells[1] == name:
            return mpf(cells[2])
    raise KeyError((key, name))


def spin_set(name):
    return coefficient("barausse09_spin_aligned", name)


def isco_r(a):
    z1 = 1 + cbrt(1 - a ** 2) * (cbrt(1 + a) + cbrt(1 - a))
    z2 = sqrt(3 * a ** 2 + z1 ** 2)
    sign = 1 if a >= 0 else -1
    return 3 + z2 - sign * sqrt((3 - z1) * (3 + z1 + 2 * z2))


def isco_e(a):
    return sqrt(1 - mpf(2) / (3 * isco_r(a)))


def aligned(q, a1, a2):
    s4, s5, t0, t2, t3 = (spin_set(n) for n in ("s4", "s5", "t0", "t2", "t3"))
    nu = q / (1 + q) ** 2
    at = (a1 + q ** 2 * a2) / (1 + q ** 2)
    return at + at * nu * (s4 * at + s5 * nu + t0) + nu * (2 * sqrt(3) + t2 * nu + t3 * nu ** 2)


def vec(s, t, phi):
    return [s * sin(t) * cos(phi), s * sin(t) * sin(phi), s * cos(t)]


def final_spin(q, s1, s2, t1, t2, dphi):
    s4, s5, t0, tt2, tt3 = (spin_set(n) for n in ("s4", "s5", "t0", "t2", "t3"))
    nu = q / (1 + q) ** 2
    c1, c2 = vec(s1, t1, 0), vec(s2, t2, dphi)
    chit = [(c1[i] + q ** 2 * c2[i]) / (1 + q) ** 2 for i in range(3)]
    sq = sum(c * c for c in chit)
    ell = (2 * sqrt(3) + tt2 * nu + tt3 * nu ** 2 + s4 * (1 + q) ** 4 / (1 + q ** 2) ** 2 * sq
           + (s5 * nu + t0 + 2) * (1 + q) ** 2 / (1 + q ** 2) * chit[2])
    total = [chit[0], chit[1], chit[2] + nu * ell]
    return sqrt(sum(c * c for c in total))


def mass_fraction(q, a1, a2):
    p0, p1 = coefficient("bmr12_radiated_energy_equal_mass", "p0"), coefficient("bmr12_radiated_energy_equal_mass", "p1")
    nu = q / (1 + q) ** 2
    at = (a1 + q ** 2 * a2) / (1 + q) ** 2
    e = isco_e(at)
    return 1 - ((1 - e) * nu + 4 * nu ** 2 * (4 * p0 + 16 * p1 * at * (at + 1) + e - 1))


def recoil(q, s1, s2, t1, t2, dphi, phase):
    k = {n: coefficient("gerosa_kesden16_kick", n) for n in
         ("a_km_s", "b", "h_km_s", "v11_km_s", "va_km_s", "vb_km_s", "vc_km_s", "c2_km_s", "c3_km_s", "zeta_deg")}
    eta = q / (1 + q) ** 2
    c1, c2 = vec(s1, t1, 0), vec(s2, t2, dphi)
    chit = [(c1[i] + q ** 2 * c2[i]) / (1 + q) ** 2 for i in range(3)]
    delta = [(c1[i] - q * c2[i]) / (1 + q) for i in range(3)]
    perp = lambda v: sqrt(v[0] ** 2 + v[1] ** 2)  # |v x L| for L = z
    x = chit[2]
    vm = k["a_km_s"] * eta ** 2 * (1 - q) / (1 + q) * (1 + k["b"] * eta)
    vs_perp = k["h_km_s"] * eta ** 2 * delta[2]
    vs_par = 16 * eta ** 2 * (perp(delta) * (k["v11_km_s"] + 2 * k["va_km_s"] * x + 4 * k["vb_km_s"] * x ** 2 + 8 * k["vc_km_s"] * x ** 3)
                              + 2 * perp(chit) * delta[2] * (k["c2_km_s"] + 2 * k["c3_km_s"] * x)) * cos(phase)
    zeta = k["zeta_deg"] * pi / 180
    return sqrt(vm ** 2 + 2 * vm * vs_perp * cos(zeta) + vs_perp ** 2 + vs_par ** 2)


def qnm_f(key):
    f1, f2, f3 = (coefficient(key, n) for n in ("f1", "f2", "f3"))
    return lambda m, j: (f1 + f2 * (1 - j) ** f3) * C ** 3 / (2 * pi * GM * m)


def qnm_q(key):
    q1, q2, q3 = (coefficient(key, n) for n in ("q1", "q2", "q3"))
    return lambda j: q1 + q2 * (1 - j) ** q3


MODES = ["berti06_l2_m2_n0", "berti06_l2_m2_n1", "berti06_l2_m2_n2", "berti06_l2_m1_n0",
         "berti06_l2_m0_n0", "berti06_l3_m3_n0", "berti06_l4_m4_n0"]
CASES = [
    ("final_spin_aligned", aligned, [(1, 0, 0), (0.5, 0.5, 0.3), (0.3, -0.4, 0.8), (0.8, 0.9, -0.6)]),
    ("final_spin", final_spin, [(1, 0.7, 0.5, 0.4, 1.2, 0.9), (0.5, 0.8, 0.3, 2.0, 0.7, 1.5),
                                (0.2, 0.5, 0.9, 0.3, 2.5, -0.8), (0.9, 0.2, 0.6, 1.0, 0.5, 7.0)]),
    ("final_mass_fraction", mass_fraction, [(1, 0, 0), (0.5, 0.5, 0.3), (0.01, 0.9, -0.6), (0.3, -0.8, 0.2),
                                            (0.7, 0.04, -0.03), (0.6, 0.9, 0.9)]),
    ("recoil_speed_km_s", recoil, [(0.5, 0.7, 0.4, 0.8, 1.9, 0.6, 0.3), (1, 0.9, 0.9, 1.4, 1.2, 2.9, 0.2),
                                   (0.3, 0.5, 0.8, 0.5, 2.2, 4.0, 1.0), (0.7, 0.3, 0.6, 1.0, 1.5, -1.0, 2.0)]),
]
for key in MODES:
    CASES.extend((("qnm_frequency_hz:" + key, qnm_f(key), [(10, 0.0), (20, 0.69), (5e8, 0.95)]),
                  ("qnm_quality_factor:" + key, qnm_q(key), [(0.0,), (0.8,)])))


lines = []
for name, fn, points in CASES:
    for p in points:
        x = [mpf(v) for v in p]
        ders = [diff(lambda t, fn=fn, x=x, i=i: fn(*x[:i], t, *x[i + 1:]), x[i]) for i in range(len(x))]
        lines.append(row(name, p, fn(*x), ders, 7))
for a in (-0.9, -0.3, -0.01, 0.0, 0.01, 0.3, 0.49, 0.51, 0.9, 0.99):
    lines.extend((row("check_isco_energy", (a,), isco_e(mpf(a)), [mpf(0)], 7),
                  row("check_isco_radius", (a,), isco_r(mpf(a)), [mpf(0)], 7)))
(ROOT / "tests" / "data" / "remnant.tsv").write_text("\n".join(lines) + "\n")
