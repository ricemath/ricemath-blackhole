"""Functions of the module `orbit`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["eccentric_anomaly_rad", "orbital_period_yr", "radial_velocity_km_s", "relativistic_redshift", "roemer_delay_s", "schwarzschild_precession_rad", "shapiro_delay_s", "sky_offset_east_arcsec", "sky_offset_north_arcsec", "true_anomaly_rad"]


_eccentric_anomaly_rad = Fn("orbit_eccentric_anomaly_rad", 2, False, False, False, False)


def eccentric_anomaly_rad(mean_anomaly_rad: float | Measured, eccentricity: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """E - e sin E = m.

    Units: radians.
    Range: m finite, 0 <= e < 1.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.eccentric_anomaly_rad(mean_anomaly_rad=0.5, eccentricity=0.1)
        0.55248
    """
    return invoke(_eccentric_anomaly_rad, settings, [mean_anomaly_rad, eccentricity], None, correlation)


_orbital_period_yr = Fn("orbit_orbital_period_yr", 2, False, True, True, True)


def orbital_period_yr(mass_msun: float | Measured, semi_major_axis_au: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """P = 2 pi sqrt(a^3 / (G M)).

    Units: mass in solar masses, a in au; result in Julian years.
    Range: mass > 0, a > 0.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.orbital_period_yr(mass_msun=1.0, semi_major_axis_au=1.0)
        1.00002
    """
    return invoke(_orbital_period_yr, settings, [mass_msun, semi_major_axis_au], None, correlation)


_radial_velocity_km_s = Fn("orbit_radial_velocity_km_s", 6, False, True, True, True)


def radial_velocity_km_s(mass_msun: float | Measured, semi_major_axis_au: float | Measured, eccentricity: float | Measured, inclination_rad: float | Measured, pericentre_rad: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))).

    Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
    Range: mass > 0, a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.radial_velocity_km_s(mass_msun=4000000.0, semi_major_axis_au=1000.0, eccentricity=0.5, inclination_rad=1.2, pericentre_rad=0.7, eccentric_anomaly_rad=0.9)
        -236.652
    """
    return invoke(_radial_velocity_km_s, settings, [mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad], None, correlation)


_relativistic_redshift = Fn("orbit_relativistic_redshift", 4, False, True, True, True)


def relativistic_redshift(mass_msun: float | Measured, semi_major_axis_au: float | Measured, eccentricity: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)).

    Units: mass in solar masses, a in au; result has no dimension.
    Range: mass > 0, a > 0, 0 <= e < 1, E finite.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.relativistic_redshift(mass_msun=4000000.0, semi_major_axis_au=1000.0, eccentricity=0.5, eccentric_anomaly_rad=0.9)
        9.48345e-05
    """
    return invoke(_relativistic_redshift, settings, [mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad], None, correlation)


_roemer_delay_s = Fn("orbit_roemer_delay_s", 5, False, True, True, True)


def roemer_delay_s(semi_major_axis_au: float | Measured, eccentricity: float | Measured, inclination_rad: float | Measured, pericentre_rad: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """delay = z / c, z = r sin i sin(w + f).

    Units: a in au, angles in radians; result in seconds.
    Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.roemer_delay_s(semi_major_axis_au=1000.0, eccentricity=0.5, inclination_rad=1.2, pericentre_rad=0.7, eccentric_anomaly_rad=0.9)
        277752
    """
    return invoke(_roemer_delay_s, settings, [semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad], None, correlation)


_schwarzschild_precession_rad = Fn("orbit_schwarzschild_precession_rad", 3, False, True, True, True)


def schwarzschild_precession_rad(mass_msun: float | Measured, semi_major_axis_au: float | Measured, eccentricity: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit.

    Units: mass in solar masses, a in au; result in radians.
    Range: mass > 0, a > 0, 0 <= e < 1.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.schwarzschild_precession_rad(mass_msun=4000000.0, semi_major_axis_au=1000.0, eccentricity=0.5)
        0.000992304
    """
    return invoke(_schwarzschild_precession_rad, settings, [mass_msun, semi_major_axis_au, eccentricity], None, correlation)


_shapiro_delay_s = Fn("orbit_shapiro_delay_s", 5, False, True, True, True)


def shapiro_delay_s(mass_msun: float | Measured, eccentricity: float | Measured, inclination_rad: float | Measured, pericentre_rad: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)).

    Units: mass in solar masses, angles in radians; result in seconds.
    Range: mass > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite; NotFinite when the argument of the logarithm is 0 or less.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.shapiro_delay_s(mass_msun=4000000.0, eccentricity=0.5, inclination_rad=1.2, pericentre_rad=0.7, eccentric_anomaly_rad=0.9)
        79.6173
    """
    return invoke(_shapiro_delay_s, settings, [mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad], None, correlation)


_sky_offset_east_arcsec = Fn("orbit_sky_offset_east_arcsec", 6, False, False, False, False)


def sky_offset_east_arcsec(semi_major_axis_arcsec: float | Measured, eccentricity: float | Measured, inclination_rad: float | Measured, node_rad: float | Measured, pericentre_rad: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f.

    Units: a and result in arcseconds, angles in radians.
    Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.sky_offset_east_arcsec(semi_major_axis_arcsec=0.1, eccentricity=0.5, inclination_rad=1.0, node_rad=0.7, pericentre_rad=2.0, eccentric_anomaly_rad=0.8)
        -0.0449575
    """
    return invoke(_sky_offset_east_arcsec, settings, [semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad], None, correlation)


_sky_offset_north_arcsec = Fn("orbit_sky_offset_north_arcsec", 6, False, False, False, False)


def sky_offset_north_arcsec(semi_major_axis_arcsec: float | Measured, eccentricity: float | Measured, inclination_rad: float | Measured, node_rad: float | Measured, pericentre_rad: float | Measured, eccentric_anomaly_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E).

    Units: a and result in arcseconds, angles in radians.
    Range: a > 0, 0 <= e < 1, 0 <= i <= pi, other angles finite.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.sky_offset_north_arcsec(semi_major_axis_arcsec=0.1, eccentricity=0.5, inclination_rad=1.0, node_rad=0.7, pericentre_rad=2.0, eccentric_anomaly_rad=0.8)
        -0.0466939
    """
    return invoke(_sky_offset_north_arcsec, settings, [semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad], None, correlation)


_true_anomaly_rad = Fn("orbit_true_anomaly_rad", 2, False, False, False, False)


def true_anomaly_rad(eccentric_anomaly_rad: float | Measured, eccentricity: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)).

    Units: radians.
    Range: E finite, 0 <= e < 1.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> orbit.true_anomaly_rad(eccentric_anomaly_rad=0.5, eccentricity=0.1)
        0.550264
    """
    return invoke(_true_anomaly_rad, settings, [eccentric_anomaly_rad, eccentricity], None, correlation)
