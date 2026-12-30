"""Functions of the module `subgrid`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["black_hole_growth_rate_msun_yr", "capped_bondi_rate_msun_yr", "density_boost_factor", "rotation_limited_accretion_factor", "thermal_feedback_power_erg_s"]


_black_hole_growth_rate_msun_yr = Fn("subgrid_black_hole_growth_rate_msun_yr", 1, False, True, True, True)


def black_hole_growth_rate_msun_yr(accretion_rate_msun_yr: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """(1 - eps_r) Mdot.

    Units: solar masses for each year.
    Range: Mdot >= 0.
    Source: Booth and Schaye 2009 arXiv:0904.2572 (record bs09_accretion, growth rule mdot_BH = mdot_accr (1 - eps_r)).
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> subgrid.black_hole_growth_rate_msun_yr(accretion_rate_msun_yr=2.0)
        1.8
    """
    return invoke(_black_hole_growth_rate_msun_yr, settings, [accretion_rate_msun_yr], None, correlation)


_capped_bondi_rate_msun_yr = Fn("subgrid_capped_bondi_rate_msun_yr", 5, False, True, True, True)


def capped_bondi_rate_msun_yr(mass_msun: float | Measured, density: float | Measured, sound_speed: float | Measured, relative_speed: float | Measured, boost_factor: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate).

    Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    Range: mass, density, sound_speed, boost_factor > 0; relative_speed >= 0.
    Source: Booth and Schaye 2009 arXiv:0904.2572 (record bs09_accretion); cap derived; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> subgrid.capped_bondi_rate_msun_yr(mass_msun=1000000.0, density=1e-20, sound_speed=100000.0, relative_speed=10000.0, boost_factor=5.0)
        0.000173029
    """
    return invoke(_capped_bondi_rate_msun_yr, settings, [mass_msun, density, sound_speed, relative_speed, boost_factor], None, correlation)


_density_boost_factor = Fn("subgrid_density_boost_factor", 1, False, True, True, True)


def density_boost_factor(hydrogen_density_cm3: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """1 for n <= n*, else (n / n*)^slope.

    Units: n in hydrogen atoms for each cm^3; no unit for the result.
    Range: n > 0.
    Source: Booth and Schaye 2009 arXiv:0904.2572 Eq. 4 (record bs09_boost); Dubois et al. 2012 arXiv:1108.0110 Section 2.1.2 (record dubois12_boost). The value is continuous at n*; the derivative is not (seam)..
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> subgrid.density_boost_factor(hydrogen_density_cm3=1.0)
        100
    """
    return invoke(_density_boost_factor, settings, [hydrogen_density_cm3], None, correlation)


_rotation_limited_accretion_factor = Fn("subgrid_rotation_limited_accretion_factor", 3, False, False, False, False)


def rotation_limited_accretion_factor(sound_speed: float | Measured, rotation_speed: float | Measured, viscosity_parameter: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """min(1, (c_s / V_phi)^3 / C_visc).

    Units: speeds in one unit; no unit for the result.
    Range: each argument > 0.
    Source: Schaye et al. 2015 arXiv:1407.7040 (record eagle_accretion); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> subgrid.rotation_limited_accretion_factor(sound_speed=100000.0, rotation_speed=300000.0, viscosity_parameter=1.0)
        0.037037
    """
    return invoke(_rotation_limited_accretion_factor, settings, [sound_speed, rotation_speed, viscosity_parameter], None, correlation)


_thermal_feedback_power_erg_s = Fn("subgrid_thermal_feedback_power_erg_s", 1, False, True, True, True)


def thermal_feedback_power_erg_s(accretion_rate_msun_yr: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off.

    Units: Mdot in solar masses for each year; result in erg/s.
    Range: Mdot >= 0.
    Source: Booth and Schaye 2009 arXiv:0904.2572 Eq. 6 (record bs09_feedback); Springel, Di Matteo and Hernquist 2005 arXiv:astro-ph/0411108 Eq. 34 (record sdh05_feedback).
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> subgrid.thermal_feedback_power_erg_s(accretion_rate_msun_yr=1.0)
        8.49444e+44
    """
    return invoke(_thermal_feedback_power_erg_s, settings, [accretion_rate_msun_yr], None, correlation)
