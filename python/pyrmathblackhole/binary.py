"""Functions of the module `binary`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["chirp_mass_msun", "eccentricity_enhancement", "merger_time_yr", "stellar_hardening_time_yr"]


_chirp_mass_msun = Fn("binary_chirp_mass_msun", 2, False, False, False, False)


def chirp_mass_msun(mass1_msun: float | Measured, mass2_msun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5).

    Units: masses and result in solar masses.
    Range: each mass > 0.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> binary.chirp_mass_msun(mass1_msun=100000000.0, mass2_msun=100000000.0)
        8.70551e+07
    """
    return invoke(_chirp_mass_msun, settings, [mass1_msun, mass2_msun], None, correlation)


_eccentricity_enhancement = Fn("binary_eccentricity_enhancement", 1, False, False, False, False)


def eccentricity_enhancement(eccentricity: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2).

    Units: no unit.
    Range: 0 <= e < 1.
    Source: derived from the orbit average of the quadrupole power of a Kepler orbit; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> binary.eccentricity_enhancement(eccentricity=0.1)
        1.06735
    """
    return invoke(_eccentricity_enhancement, settings, [eccentricity], None, correlation)


_merger_time_yr = Fn("binary_merger_time_yr", 4, False, True, True, True)


def merger_time_yr(mass1_msun: float | Measured, mass2_msun: float | Measured, semi_major_axis_pc: float | Measured, eccentricity: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M).

    Units: masses in solar masses, a in parsec; result in years.
    Range: masses and a > 0, 0 <= e < 1; warning outside_calibration for e outside the range of the set.
    Source: Mandel 2021 RNAAS arXiv:2110.09254 (v3) Eq. 5 (record mandel21_merger_time_fit; read: direct); T_c derived from the quadrupole formula; fit error below 3 % for e up to 0.99999; work: mandel2021.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> binary.merger_time_yr(mass1_msun=100000000.0, mass2_msun=100000000.0, semi_major_axis_pc=0.01, eccentricity=0.3)
        2.08936e+06
    """
    return invoke(_merger_time_yr, settings, [mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity], None, correlation)


_stellar_hardening_time_yr = Fn("binary_stellar_hardening_time_yr", 4, False, True, True, True)


def stellar_hardening_time_yr(semi_major_axis_pc: float | Measured, stellar_density_msun_pc3: float | Measured, velocity_dispersion_km_s: float | Measured, hardening_rate: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma.

    Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
    Range: each argument > 0.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> binary.stellar_hardening_time_yr(semi_major_axis_pc=1.0, stellar_density_msun_pc3=100000.0, velocity_dispersion_km_s=200.0, hardening_rate=16.0)
        28418.1
    """
    return invoke(_stellar_hardening_time_yr, settings, [semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate], None, correlation)
