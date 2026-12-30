"""Functions of the module `kerr`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["gravitational_radius", "horizon_radius_rg", "isco_efficiency", "isco_radius_rg", "orbit_specific_energy", "orbital_frequency_hz", "photon_orbit_radius_rg", "radial_epicyclic_frequency_hz", "spin_from_isco_efficiency", "vertical_epicyclic_frequency_hz"]


_gravitational_radius = Fn("kerr_gravitational_radius", 1, False, True, True, True)


def gravitational_radius(mass_msun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """r_g = G M / c^2, G M = solar_mass_parameter * mass_msun.

    Units: mass in solar masses; result in metres.
    Range: mass_msun > 0.
    Source: Kerr metric in Boyer-Lindquist coordinates, gravitational radius of a mass; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.gravitational_radius(mass_msun=1.0)
        1476.63
    """
    return invoke(_gravitational_radius, settings, [mass_msun], None, correlation)


_horizon_radius_rg = Fn("kerr_horizon_radius_rg", 1, False, False, False, False)


def horizon_radius_rg(spin: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """1 + sqrt((1 - a)(1 + a)).

    Units: spin has no unit; result in G M / c^2.
    Range: -1 <= spin <= 1.
    Source: Kerr metric in Boyer-Lindquist coordinates, outer horizon of the Kerr metric; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.horizon_radius_rg(spin=-1.0)
        1
    """
    return invoke(_horizon_radius_rg, settings, [spin], None, correlation)


_isco_efficiency = Fn("kerr_isco_efficiency", 1, False, False, False, False)


def isco_efficiency(spin: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included.

    Units: spin has no unit; result has no unit.
    Range: -1 <= spin <= 1.
    Source: Kerr metric in Boyer-Lindquist coordinates, radiative efficiency of a thin disc that ends at the innermost stable orbit; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.isco_efficiency(spin=-1.0)
        0.0377496
    """
    return invoke(_isco_efficiency, settings, [spin], None, correlation)


_isco_radius_rg = Fn("kerr_isco_radius_rg", 1, False, False, False, False)


def isco_radius_rg(spin: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100.

    Units: spin has no unit; result in G M / c^2.
    Range: -1 <= spin <= 1.
    Source: Kerr metric in Boyer-Lindquist coordinates, innermost stable circular orbit of the Kerr metric, equatorial geodesics; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.isco_radius_rg(spin=-1.0)
        9
    """
    return invoke(_isco_radius_rg, settings, [spin], None, correlation)


_orbit_specific_energy = Fn("kerr_orbit_specific_energy", 2, False, False, False, False)


def orbit_specific_energy(spin: float | Measured, radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """(r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)).

    Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
    Range: -1 <= spin <= 1; radius above the photon orbit; a value above 1 is an unbound orbit.
    Source: Kerr metric in Boyer-Lindquist coordinates, energy of a circular equatorial timelike geodesic; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.orbit_specific_energy(spin=-1.0, radius_rg=4.5)
        1.28111
    """
    return invoke(_orbit_specific_energy, settings, [spin, radius_rg], None, correlation)


_orbital_frequency_hz = Fn("kerr_orbital_frequency_hz", 3, False, True, True, True)


def orbital_frequency_hz(mass_msun: float | Measured, spin: float | Measured, radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """c^3 / (2 pi G M) / (r^(3/2) + a).

    Units: mass in solar masses; radius in G M / c^2; result in hertz.
    Range: mass_msun > 0; -1 <= spin <= 1; radius above the photon orbit.
    Source: Kerr metric in Boyer-Lindquist coordinates, orbital frequency for a distant observer, circular equatorial geodesic; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.orbital_frequency_hz(mass_msun=1.0, spin=-1.0, radius_rg=4.5)
        3781.03
    """
    return invoke(_orbital_frequency_hz, settings, [mass_msun, spin, radius_rg], None, correlation)


_photon_orbit_radius_rg = Fn("kerr_photon_orbit_radius_rg", 1, False, False, False, False)


def photon_orbit_radius_rg(spin: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """2 (1 + cos((2/3) arccos(-a))).

    Units: spin has no unit; result in G M / c^2.
    Range: -1 <= spin <= 1.
    Source: Kerr metric in Boyer-Lindquist coordinates, circular photon orbit of the Kerr metric, equatorial null geodesics; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.photon_orbit_radius_rg(spin=-1.0)
        4
    """
    return invoke(_photon_orbit_radius_rg, settings, [spin], None, correlation)


_radial_epicyclic_frequency_hz = Fn("kerr_radial_epicyclic_frequency_hz", 3, False, True, True, True)


def radial_epicyclic_frequency_hz(mass_msun: float | Measured, spin: float | Measured, radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO.

    Units: mass in solar masses; radius in G M / c^2; result in hertz.
    Range: mass_msun > 0; -1 <= spin <= 1; radius at or above the ISCO.
    Source: Kerr metric in Boyer-Lindquist coordinates, radial epicyclic frequency of perturbed circular equatorial geodesics; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.radial_epicyclic_frequency_hz(mass_msun=10.0, spin=-1.0, radius_rg=9.008999999999999)
        4.26943
    """
    return invoke(_radial_epicyclic_frequency_hz, settings, [mass_msun, spin, radius_rg], None, correlation)


_spin_from_isco_efficiency = Fn("kerr_spin_from_isco_efficiency", 1, False, False, False, False)


def spin_from_isco_efficiency(efficiency: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search.

    Units: efficiency has no unit; result is the spin.
    Range: 1 - sqrt(25/27) <= efficiency <= 1 - sqrt(1/3).
    Source: Kerr metric in Boyer-Lindquist coordinates, inverse of isco_efficiency; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.spin_from_isco_efficiency(efficiency=0.037749551350623724)
        -1
    """
    return invoke(_spin_from_isco_efficiency, settings, [efficiency], None, correlation)


_vertical_epicyclic_frequency_hz = Fn("kerr_vertical_epicyclic_frequency_hz", 3, False, True, True, True)


def vertical_epicyclic_frequency_hz(mass_msun: float | Measured, spin: float | Measured, radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2).

    Units: mass in solar masses; radius in G M / c^2; result in hertz.
    Range: mass_msun > 0; -1 <= spin <= 1; radius above the photon orbit.
    Source: Kerr metric in Boyer-Lindquist coordinates, vertical epicyclic frequency of perturbed circular equatorial geodesics; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> kerr.vertical_epicyclic_frequency_hz(mass_msun=1.0, spin=-1.0, radius_rg=4.5)
        4733.36
    """
    return invoke(_vertical_epicyclic_frequency_hz, settings, [mass_msun, spin, radius_rg], None, correlation)
