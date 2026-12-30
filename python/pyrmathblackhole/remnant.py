"""Functions of the module `remnant`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, QnmMode, Settings, Uncertain, invoke

__all__ = ["final_mass_fraction", "final_spin", "final_spin_aligned", "qnm_frequency_hz", "qnm_quality_factor", "recoil_speed_km_s"]


_final_mass_fraction = Fn("remnant_final_mass_fraction", 3, False, True, True, True)


def final_mass_fraction(mass_ratio: float | Measured, spin1_parallel: float | Measured, spin2_parallel: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)).

    Units: dimensionless.
    Range: 0 < q <= 1; each parallel spin from -1 to 1.
    Source: Barausse, Morozova & Rezzolla 2012 ApJ arXiv:1206.3803 Eqs. 13, 18 (record bmr12_radiated_energy_general; read: direct); E_ISCO derived from the definition (read: none, locator: missing); work: barausse2012.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.final_mass_fraction(mass_ratio=1.0, spin1_parallel=0.0, spin2_parallel=0.0)
        0.95173
    """
    return invoke(_final_mass_fraction, settings, [mass_ratio, spin1_parallel, spin2_parallel], None, correlation)


_final_spin = Fn("remnant_final_spin", 6, False, True, True, True)


def final_spin(mass_ratio: float | Measured, spin1: float | Measured, spin2: float | Measured, tilt1_rad: float | Measured, tilt2_rad: float | Measured, delta_phi_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par.

    Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
    Range: 0 < q <= 1; spins 0 to 1; tilts 0 to pi; delta_phi any finite number.
    Source: Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067 Eqs. 42, 43 (record gerosa_kesden16_spin; read: direct) with the coefficients of Barausse & Rezzolla 2009; work: gerosa2016; work: barausse2009.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.final_spin(mass_ratio=1.0, spin1=0.7, spin2=0.5, tilt1_rad=0.4, tilt2_rad=1.2, delta_phi_rad=0.9)
        0.821316
    """
    return invoke(_final_spin, settings, [mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad], None, correlation)


_final_spin_aligned = Fn("remnant_final_spin_aligned", 3, False, True, True, True)


def final_spin_aligned(mass_ratio: float | Measured, spin1_parallel: float | Measured, spin2_parallel: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign.

    Units: dimensionless; negative is opposite to L.
    Range: 0 < q <= 1; each parallel spin from -1 to 1.
    Source: Barausse & Rezzolla 2009 ApJL arXiv:0904.2577 Eqs. 1-3 (record barausse09_spin_aligned; read: direct); work: barausse2009.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.final_spin_aligned(mass_ratio=1.0, spin1_parallel=0.0, spin2_parallel=0.0)
        0.686461
    """
    return invoke(_final_spin_aligned, settings, [mass_ratio, spin1_parallel, spin2_parallel], None, correlation)


_qnm_frequency_hz = Fn("remnant_qnm_frequency_hz", 2, True, True, True, True)


def qnm_frequency_hz(mode_key: QnmMode | str, mass_final_msun: float | Measured, spin_final: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass.

    Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
    Range: mass above 0; 0 <= spin_final < 1; warning outside_calibration above the range of the mode (0.99).
    Source: Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Eq. E1 and Tables VIII to X (records berti06_qnm_fit_form, berti06_qnm_table_l2, _l3, _l4; read: direct); work: berti2006.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.qnm_frequency_hz("berti06_l2_m2_n0", mass_final_msun=10.0, spin_final=0.0)
        1190.07
    """
    return invoke(_qnm_frequency_hz, settings, [mass_final_msun, spin_final], mode_key, correlation)


_qnm_quality_factor = Fn("remnant_qnm_quality_factor", 1, True, False, False, False)


def qnm_quality_factor(mode_key: QnmMode | str, spin_final: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f).

    Units: dimensionless.
    Range: 0 <= spin_final < 1; warning outside_calibration above the range of the mode (0.99).
    Source: Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Eq. E2 and Tables VIII to X (records berti06_qnm_fit_form, berti06_qnm_table_l2, _l3, _l4; read: direct); work: berti2006.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.qnm_quality_factor("berti06_l2_m2_n0", spin_final=0.0)
        2.1187
    """
    return invoke(_qnm_quality_factor, settings, [spin_final], mode_key, correlation)


_recoil_speed_km_s = Fn("remnant_recoil_speed_km_s", 7, False, True, True, True)


def recoil_speed_km_s(mass_ratio: float | Measured, spin1: float | Measured, spin2: float | Measured, tilt1_rad: float | Measured, tilt2_rad: float | Measured, delta_phi_rad: float | Measured, phase_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q).

    Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
    Range: 0 < q <= 1; spins 0 to 1; tilts 0 to pi; delta_phi_rad and phase_rad any finite number.
    Source: Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067 Eqs. 44-47 (record gerosa_kesden16_kick; read: direct); work: gerosa2016.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> remnant.recoil_speed_km_s(mass_ratio=0.5, spin1=0.7, spin2=0.4, tilt1_rad=0.8, tilt2_rad=1.9, delta_phi_rad=0.6, phase_rad=0.3)
        1236.79
    """
    return invoke(_recoil_speed_km_s, settings, [mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad], None, correlation)
