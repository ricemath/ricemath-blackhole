"""Functions of the module `tde`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["debris_energy_spread", "fallback_rate_msun_yr", "fallback_time_yr", "hills_mass_msun", "peak_fallback_eddington_ratio", "peak_fallback_rate_msun_yr", "penetration_factor", "super_eddington_end_time_yr", "tidal_radius", "tidal_radius_rg"]


_debris_energy_spread = Fn("tde_debris_energy_spread", 3, False, True, True, True)


def debris_energy_spread(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """d_eps = k G M R / r_t^2.

    Units: as tidal_radius; result in J/kg.
    Range: each argument > 0.
    Source: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_energy_spread); Stone, Sari and Loeb 2013 arXiv:1210.3374 (record stone13_energy_spread_frozen_tidal); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.debris_energy_spread(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        1.90761e+13
    """
    return invoke(_debris_energy_spread, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_fallback_rate_msun_yr = Fn("tde_fallback_rate_msun_yr", 4, False, True, True, True)


def fallback_rate_msun_yr(time_yr: float | Measured, mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0.

    Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
    Range: each argument > 0; seam at t = t_fb in the _u and _propagate forms.
    Source: Lodato, King and Pringle 2009 arXiv:0810.1288 (record lodato09_fallback_rate); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.fallback_rate_msun_yr(time_yr=0.5, mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        0.246075
    """
    return invoke(_fallback_rate_msun_yr, settings, [time_yr, mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_fallback_time_yr = Fn("tde_fallback_time_yr", 3, False, True, True, True)


def fallback_time_yr(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """t_fb = 2 pi G M / (2 d_eps)^(3/2).

    Units: as tidal_radius; result in Julian years.
    Range: each argument > 0.
    Source: derived from the definition; rounded form: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_fallback_time); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.fallback_time_yr(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        0.112126
    """
    return invoke(_fallback_time_yr, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_hills_mass_msun = Fn("tde_hills_mass_msun", 2, False, True, True, True)


def hills_mass_msun(star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m).

    Units: star mass in solar masses, radius in solar radii; result in solar masses.
    Range: each argument > 0.
    Source: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_hills_mass); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.hills_mass_msun(star_mass_msun=1.0, star_radius_rsun=1.0)
        1.14336e+08
    """
    return invoke(_hills_mass_msun, settings, [star_mass_msun, star_radius_rsun], None, correlation)


_peak_fallback_eddington_ratio = Fn("tde_peak_fallback_eddington_ratio", 3, False, True, True, True)


def peak_fallback_eddington_ratio(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T.

    Units: as tidal_radius; result has no unit.
    Range: each argument > 0.
    Source: derived from the definition; rounded form: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_peak_fallback_eddington); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.peak_fallback_eddington_ratio(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        133.923
    """
    return invoke(_peak_fallback_eddington_ratio, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_peak_fallback_rate_msun_yr = Fn("tde_peak_fallback_rate_msun_yr", 3, False, True, True, True)


def peak_fallback_rate_msun_yr(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """(n - 1) w m / t_fb.

    Units: as tidal_radius; result in solar masses for each year.
    Range: each argument > 0.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.peak_fallback_rate_msun_yr(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        2.97283
    """
    return invoke(_peak_fallback_rate_msun_yr, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_penetration_factor = Fn("tde_penetration_factor", 4, False, True, True, True)


def penetration_factor(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, pericentre_radius: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """beta = r_t / r_p.

    Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
    Range: each argument > 0.
    Source: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_tidal_radius); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.penetration_factor(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0, pericentre_radius=30000000000.0)
        2.319
    """
    return invoke(_penetration_factor, settings, [mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius], None, correlation)


_super_eddington_end_time_yr = Fn("tde_super_eddington_end_time_yr", 3, False, True, True, True)


def super_eddington_end_time_yr(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """t_edd = t_fb ratio^(1/n).

    Units: as tidal_radius; result in years.
    Range: each argument > 0; the Eddington ratio of the peak at least 1.
    Source: derived from the definition; rounded form: Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_eddington_duration); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.super_eddington_end_time_yr(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        2.11749
    """
    return invoke(_super_eddington_end_time_yr, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_tidal_radius = Fn("tde_tidal_radius", 3, False, True, True, True)


def tidal_radius(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """r_t = R (eta^2 M / m)^(1/3).

    Units: masses in solar masses, radius in solar radii; result in metres.
    Range: each argument > 0.
    Source: Gezari 2021 arXiv:2104.14580 (record gezari21_tidal_radius_eta); Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_tidal_radius); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.tidal_radius(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        6.957e+10
    """
    return invoke(_tidal_radius, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)


_tidal_radius_rg = Fn("tde_tidal_radius_rg", 3, False, True, True, True)


def tidal_radius_rg(mass_msun: float | Measured, star_mass_msun: float | Measured, star_radius_rsun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """r_t c^2 / (G M).

    Units: as tidal_radius; result has no unit.
    Range: each argument > 0.
    Source: derived from the definitions; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> tde.tidal_radius_rg(mass_msun=1000000.0, star_mass_msun=1.0, star_radius_rsun=1.0)
        47.1142
    """
    return invoke(_tidal_radius_rg, settings, [mass_msun, star_mass_msun, star_radius_rsun], None, correlation)
