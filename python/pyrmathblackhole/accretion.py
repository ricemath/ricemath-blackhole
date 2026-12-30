"""Functions of the module `accretion`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["bondi_accretion_rate_msun_yr", "bondi_eigenvalue", "bondi_hoyle_lyttleton_rate_msun_yr", "bondi_radius", "disc_viscous_time_yr", "eddington_accretion_rate_msun_yr", "eddington_luminosity_erg_s", "thin_disc_flux", "thin_disc_temperature", "toomre_q_gas"]


_bondi_accretion_rate_msun_yr = Fn("accretion_bondi_accretion_rate_msun_yr", 4, False, True, True, True)


def bondi_accretion_rate_msun_yr(mass_msun: float | Measured, density: float | Measured, sound_speed: float | Measured, adiabatic_index: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Mdot = 4 pi lambda (G M)^2 rho / c_s^3.

    Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
    Range: mass, density, sound_speed > 0; 1 <= adiabatic_index <= 5/3.
    Source: steady spherical inflow of a polytropic gas; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.bondi_accretion_rate_msun_yr(mass_msun=1000000.0, density=1e-20, sound_speed=100000.0, adiabatic_index=1.2)
        3.06005e-05
    """
    return invoke(_bondi_accretion_rate_msun_yr, settings, [mass_msun, density, sound_speed, adiabatic_index], None, correlation)


_bondi_eigenvalue = Fn("accretion_bondi_eigenvalue", 1, False, False, False, False)


def bondi_eigenvalue(adiabatic_index: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0.

    Units: no unit.
    Range: 1 <= adiabatic_index <= 5/3 (nearest f64).
    Source: steady spherical inflow of a polytropic gas; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.bondi_eigenvalue(adiabatic_index=1.000000001)
        1.12042
    """
    return invoke(_bondi_eigenvalue, settings, [adiabatic_index], None, correlation)


_bondi_hoyle_lyttleton_rate_msun_yr = Fn("accretion_bondi_hoyle_lyttleton_rate_msun_yr", 4, False, True, True, True)


def bondi_hoyle_lyttleton_rate_msun_yr(mass_msun: float | Measured, density: float | Measured, sound_speed: float | Measured, relative_speed: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2).

    Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    Range: mass, density, sound_speed > 0; relative_speed >= 0.
    Source: Edgar 2004 arXiv:astro-ph/0406166 Eqs. 31, 32 (record edgar04_bhl_interpolation); read: none; locator: missing; work: edgar2004.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.bondi_hoyle_lyttleton_rate_msun_yr(mass_msun=1000000.0, density=1e-20, sound_speed=100000.0, relative_speed=0.0)
        3.51262e-05
    """
    return invoke(_bondi_hoyle_lyttleton_rate_msun_yr, settings, [mass_msun, density, sound_speed, relative_speed], None, correlation)


_bondi_radius = Fn("accretion_bondi_radius", 2, False, True, True, True)


def bondi_radius(mass_msun: float | Measured, sound_speed: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """R_B = f G M / c_s^2.

    Units: mass in solar masses; sound speed in m/s; result in metres.
    Range: mass > 0; sound_speed > 0.
    Source: Edgar 2004 arXiv:astro-ph/0406166 Eq. 30 (record edgar04_bondi_radius); read: none; locator: missing; work: edgar2004.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.bondi_radius(mass_msun=1.0, sound_speed=10000.0)
        1.32712e+12
    """
    return invoke(_bondi_radius, settings, [mass_msun, sound_speed], None, correlation)


_disc_viscous_time_yr = Fn("accretion_disc_viscous_time_yr", 4, False, True, True, True)


def disc_viscous_time_yr(mass_msun: float | Measured, radius_rg: float | Measured, viscosity_alpha: float | Measured, aspect_ratio: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3).

    Units: mass in solar masses; radius in G M / c^2; result in Julian years.
    Range: mass > 0; radius > 0; 0 < alpha <= 1; 0 < aspect_ratio <= 1.
    Source: alpha viscosity with nu = alpha c_s H; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.disc_viscous_time_yr(mass_msun=1.0, radius_rg=3.0, viscosity_alpha=1.0, aspect_ratio=1.0)
        8.11012e-13
    """
    return invoke(_disc_viscous_time_yr, settings, [mass_msun, radius_rg, viscosity_alpha, aspect_ratio], None, correlation)


_eddington_accretion_rate_msun_yr = Fn("accretion_eddington_accretion_rate_msun_yr", 1, False, True, True, True)


def eddington_accretion_rate_msun_yr(mass_msun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Mdot = L_Edd / (eta c^2), in solar masses for each Julian year.

    Units: mass in solar masses; result in solar masses for each year.
    Range: mass_msun > 0.
    Source: Yuan and Narayan 2014 arXiv:1401.0586 Section 1 (records yn14_mdot_edd, eddington_kappa); derived from the definition of the function; read: none; locator: missing; work: yuan2014.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.eddington_accretion_rate_msun_yr(mass_msun=1.0)
        2.2198e-08
    """
    return invoke(_eddington_accretion_rate_msun_yr, settings, [mass_msun], None, correlation)


_eddington_luminosity_erg_s = Fn("accretion_eddington_luminosity_erg_s", 1, False, True, True, True)


def eddington_luminosity_erg_s(mass_msun: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s.

    Units: mass in solar masses; result in erg/s.
    Range: mass_msun > 0.
    Source: Montesinos Armijo 2012 arXiv:1203.6851 Section 2.2 Eq. 44 (record eddington_pure_h); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.eddington_luminosity_erg_s(mass_msun=1.0)
        1.25707e+38
    """
    return invoke(_eddington_luminosity_erg_s, settings, [mass_msun], None, correlation)


_thin_disc_flux = Fn("accretion_thin_disc_flux", 4, False, True, True, True)


def thin_disc_flux(mass_msun: float | Measured, accretion_rate_msun_yr: float | Measured, radius_rg: float | Measured, inner_radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2.

    Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
    Range: mass > 0; rate >= 0; inner_radius_rg >= 1; radius_rg >= inner_radius_rg.
    Source: steady Newtonian thin disc with no torque at the inner edge; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.thin_disc_flux(mass_msun=10.0, accretion_rate_msun_yr=0.0, radius_rg=1.0, inner_radius_rg=1.0)
        0
    """
    return invoke(_thin_disc_flux, settings, [mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg], None, correlation)


_thin_disc_temperature = Fn("accretion_thin_disc_temperature", 4, False, True, True, True)


def thin_disc_temperature(mass_msun: float | Measured, accretion_rate_msun_yr: float | Measured, radius_rg: float | Measured, inner_radius_rg: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """T = (F / sigma_SB)^(1/4), no colour correction.

    Units: as thin_disc_flux; result in K.
    Range: as thin_disc_flux.
    Source: effective temperature of a steady thin disc; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.thin_disc_temperature(mass_msun=10.0, accretion_rate_msun_yr=0.0, radius_rg=1.0, inner_radius_rg=1.0)
        0
    """
    return invoke(_thin_disc_temperature, settings, [mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg], None, correlation)


_toomre_q_gas = Fn("accretion_toomre_q_gas", 3, False, True, True, True)


def toomre_q_gas(sound_speed: float | Measured, epicyclic_frequency: float | Measured, surface_density: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Q = c_s kappa / (pi G Sigma).

    Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
    Range: each argument > 0.
    Source: Toomre stability of a thin gas disc; derived from the definition of the function; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> accretion.toomre_q_gas(sound_speed=10000.0, epicyclic_frequency=1e-10, surface_density=1000.0)
        4.76919
    """
    return invoke(_toomre_q_gas, settings, [sound_speed, epicyclic_frequency, surface_density], None, correlation)
