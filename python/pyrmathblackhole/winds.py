"""Functions of the module `winds`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["energy_driven_outflow_speed_km_s", "energy_driven_shell_speed_km_s", "momentum_driven_critical_mass_msun"]


_energy_driven_outflow_speed_km_s = Fn("winds_energy_driven_outflow_speed_km_s", 4, False, True, True, True)


def energy_driven_outflow_speed_km_s(velocity_dispersion_km_s: float | Measured, eddington_ratio: float | Measured, gas_fraction_ratio: float | Measured, adiabatic_index: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """v_out = (gamma + 1)/2 times the shell speed.

    Units: sigma in km/s; result in km/s.
    Range: each of the first three > 0; 1 <= adiabatic_index <= 5/3.
    Source: King and Pounds 2015 arXiv:1503.05206 (record kp15_outflow_velocity); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> winds.energy_driven_outflow_speed_km_s(velocity_dispersion_km_s=200.0, eddington_ratio=1.0, gas_fraction_ratio=1.0, adiabatic_index=1.6666666666666667)
        1237.47
    """
    return invoke(_energy_driven_outflow_speed_km_s, settings, [velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index], None, correlation)


_energy_driven_shell_speed_km_s = Fn("winds_energy_driven_shell_speed_km_s", 3, False, True, True, True)


def energy_driven_shell_speed_km_s(velocity_dispersion_km_s: float | Measured, eddington_ratio: float | Measured, gas_fraction_ratio: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g.

    Units: sigma in km/s; result in km/s.
    Range: each argument > 0.
    Source: Zubovas and King 2012 arXiv:1201.0866 (record zk12_energy_shell_speed); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> winds.energy_driven_shell_speed_km_s(velocity_dispersion_km_s=200.0, eddington_ratio=1.0, gas_fraction_ratio=1.0)
        928.104
    """
    return invoke(_energy_driven_shell_speed_km_s, settings, [velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio], None, correlation)


_momentum_driven_critical_mass_msun = Fn("winds_momentum_driven_critical_mass_msun", 2, False, True, True, True)


def momentum_driven_critical_mass_msun(velocity_dispersion_km_s: float | Measured, gas_fraction: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e).

    Units: sigma in km/s; result in solar masses.
    Range: sigma > 0; 0 < gas_fraction <= 1.
    Source: King and Pounds 2015 arXiv:1503.05206 (record kp15_momentum_shell); read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> winds.momentum_driven_critical_mass_msun(velocity_dispersion_km_s=200.0, gas_fraction=0.16)
        3.65896e+08
    """
    return invoke(_momentum_driven_critical_mass_msun, settings, [velocity_dispersion_km_s, gas_fraction], None, correlation)
