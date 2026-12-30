"""Writes tests/data/accretion.tsv: reference values and derivatives of the functions of src/accretion.rs.

Run: python3 -I tools/oracle/accretion.py   (needs mpmath; 50 digits)
Written from the equations of the task text; it shares no code with the crate. Each input is the exact
value of an f64. Derivatives come from mpmath numerical differentiation at 50 digits, except the points
where the formula has no finite derivative or the closed form is 0/0; those come from the limits
named in the comments. An infinite derivative is written `inf` or `-inf`.
Columns: function, four inputs (empty when unused), value, four derivatives (empty when unused).
"""
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kerr import ROOT, constant  # same constants.tsv reader
from mpmath import diff, exp, log, mp, mpf, pi, sqrt

GM = constant("solar_mass_parameter")
G = constant("gravitational_constant")
C = constant("speed_of_light")
MP = constant("proton_mass")
SIGMA_T = constant("thomson_cross_section")
SIGMA_SB = constant("stefan_boltzmann_constant")
YEAR = constant("julian_year")
MSUN = GM / G
MU_E = mpf(1)
ETA = mpf(float(Fraction(1, 10)))
RB_FACTOR = mpf(1)
BHL_FACTOR = mpf(4)


def fmt(x):
    if x == mpf("inf"):
        return "inf"
    if x == mpf("-inf"):
        return "-inf"
    return mp.nstr(x, 40)


def l_edd(m):
    return 4 * pi * GM * m * MP * C * MU_E / SIGMA_T * 10 ** 7


def mdot_edd(m):
    return 4 * pi * GM * m * MP * C * MU_E / SIGMA_T / (ETA * C ** 2) * YEAR / MSUN


def flux(m, mdot, r, rin):
    big_r = r * GM * m / C ** 2
    return 3 * GM * m * mdot * MSUN / YEAR / (8 * pi * big_r ** 3) * (1 - sqrt(rin / r))


def temp(m, mdot, r, rin):
    return (flux(m, mdot, r, rin) / SIGMA_SB) ** (mpf(1) / 4)


def visc(m, r, alpha, h):
    big_r = r * GM * m / C ** 2
    omega = sqrt(GM * m / big_r ** 3)
    return 1 / (alpha * h * h * omega) / YEAR


def toomre(cs, kappa, sigma):
    return cs * kappa / (pi * G * sigma)


def brad(m, cs):
    return RB_FACTOR * GM * m / cs ** 2


def eigen(gamma):
    d = gamma - 1
    return exp(-2 * log(2) - (2 - 3 * d) * log(1 - 3 * d / 2) / (2 * d))


def brate(m, rho, cs, gamma):
    return 4 * pi * eigen(gamma) * (GM * m) ** 2 * rho / cs ** 3 * YEAR / MSUN


def bhl(m, rho, cs, v):
    return BHL_FACTOR * pi * (GM * m) ** 2 * rho / (cs ** 2 + v ** 2) ** mpf("1.5") * YEAR / MSUN


rows = []


def emit(name, inputs, value, grads):
    pad = [""] * (4 - len(inputs))
    cells = [name, *(repr(float(x)) for x in inputs), *pad, fmt(value)]
    cells += [fmt(g) for g in grads] + [""] * (4 - len(grads))
    rows.append("\t".join(cells))


def grads(fn, xs):
    n = len(xs)
    return [diff(fn, tuple(xs), tuple(1 if j == i else 0 for j in range(n))) for i in range(n)]


def f64(x):
    return mpf(float(x))


for m in (mpf(1), mpf(10), mpf(10) ** 8):
    emit("eddington_luminosity_erg_s", [m], l_edd(m), grads(l_edd, [m]))
    emit("eddington_accretion_rate_msun_yr", [m], mdot_edd(m), grads(mdot_edd, [m]))

for m in (mpf(10), mpf(10) ** 6):
    for mdot in (mpf(0), f64("1e-9"), f64("0.5")):
        for rin in (mpf(1), mpf(6), mpf(9)):
            for k in (mpf(1), f64("1.0000001"), f64("1.5"), mpf(49) / 36, mpf(10), mpf(1000)):
                r = f64(rin * k)
                xs = [m, mdot, r, rin]
                emit("thin_disc_flux", xs, flux(*xs), grads(flux, xs))
                if r == rin or mdot == 0:
                    # T goes as the fourth root of mdot and of (r - rin): those derivatives are
                    # infinite (the sign of the one for rin is negative), the others are 0.
                    g = [mpf(0)] * 4
                    if mdot == 0:
                        g[1] = mpf("inf")
                    if r == rin:
                        g[2], g[3] = mpf("inf"), mpf("-inf")
                    emit("thin_disc_temperature", xs, temp(*xs), g)
                else:
                    emit("thin_disc_temperature", xs, temp(*xs), grads(temp, xs))

for m in (mpf(1), mpf(10), mpf(10) ** 7):
    for r in (mpf(3), mpf(100), mpf(10) ** 4):
        for alpha, h in ((1, 1), ("0.1", "0.1"), ("0.01", 1), ("0.3", "0.05")):
            xs = [m, r, f64(alpha), f64(h)]
            emit("disc_viscous_time_yr", xs, visc(*xs), grads(visc, xs))

for xs in ([f64(1e4), f64(1e-10), f64(1e3)], [f64(2e3), f64(3e-8), f64(5e5)], [mpf(1), mpf(1), mpf(1)]):
    emit("toomre_q_gas", xs, toomre(*xs), grads(toomre, xs))

for xs in ([mpf(1), f64(1e4)], [f64(1e6), f64(1e5)], [f64(4e6), f64(2e6)]):
    emit("bondi_radius", xs, brad(*xs), grads(brad, xs))

TOP = f64(Fraction(5, 3))
for g in (f64(1 + 1e-9), f64(1.001), f64(1.2), f64(1.4), f64(1.5), f64(1.6), f64(1.66)):
    emit("bondi_eigenvalue", [g], eigen(g), [diff(eigen, g)])
# Limits (task text): lambda(1) = e^(3/2)/4 with derivative -(9/8) lambda; lambda(5/3) = 1/4, derivative not finite.
lam1 = exp(mpf(3) / 2) / 4
emit("bondi_eigenvalue", [mpf(1)], lam1, [-mpf(9) / 8 * lam1])
emit("bondi_eigenvalue", [TOP], mpf(1) / 4, [mpf("-inf")])

for m in (f64(1e6), f64(1e9)):
    for rho in (f64(1e-20), f64(1e-15)):
        for cs in (f64(1e5), f64(3e6)):
            for g in (f64(1.2), f64(1.4), f64(1.5)):
                xs = [m, rho, cs, g]
                emit("bondi_accretion_rate_msun_yr", xs, brate(*xs), grads(brate, xs))
            for v in (mpf(0), f64(1e5), f64(7e6)):
                xs = [m, rho, cs, v]
                emit("bondi_hoyle_lyttleton_rate_msun_yr", xs, bhl(*xs), grads(bhl, xs))

out = ROOT / "tests/data/accretion.tsv"
out.write_text("function\tin1\tin2\tin3\tin4\tvalue\td1\td2\td3\td4\n" + "\n".join(rows) + "\n")
print(len(rows), "rows")
