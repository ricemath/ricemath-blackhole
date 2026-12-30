"""Functions of the module `gw`. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

from collections.abc import Mapping
from typing import Any

from ._call import Fn, Measured, Settings, Uncertain, invoke

__all__ = ["background_characteristic_strain", "gw_frequency_hz", "hellings_downs", "strain_amplitude_face_on"]


_background_characteristic_strain = Fn("gw_background_characteristic_strain", 4, False, False, False, False)


def background_characteristic_strain(frequency_hz: float | Measured, amplitude: float | Measured, reference_frequency_hz: float | Measured, spectral_exponent: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """h_c = A (f / f_ref)^alpha.

    Units: frequencies in hertz; amplitude and result have no unit.
    Range: frequency, amplitude, reference frequency > 0; exponent any finite number.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> gw.background_characteristic_strain(frequency_hz=1e-08, amplitude=1e-15, reference_frequency_hz=3.17e-08, spectral_exponent=-0.6666666666666666)
        2.15794e-15
    """
    return invoke(_background_characteristic_strain, settings, [frequency_hz, amplitude, reference_frequency_hz, spectral_exponent], None, correlation)


_gw_frequency_hz = Fn("gw_gw_frequency_hz", 2, False, True, True, True)


def gw_frequency_hz(orbital_period_yr: float | Measured, redshift: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """f = 2 / (P (1 + z)).

    Units: period in years (frame of the source), result in hertz.
    Range: period > 0, redshift >= 0.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> gw.gw_frequency_hz(orbital_period_yr=1.0, redshift=0.0)
        6.33762e-08
    """
    return invoke(_gw_frequency_hz, settings, [orbital_period_yr, redshift], None, correlation)


_hellings_downs = Fn("gw_hellings_downs", 1, False, False, False, False)


def hellings_downs(separation_rad: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars).

    Units: angle in radians; result has no unit.
    Range: 0 <= angle <= pi.
    Source: derived from the definition; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> gw.hellings_downs(separation_rad=0.3)
        0.367068
    """
    return invoke(_hellings_downs, settings, [separation_rad], None, correlation)


_strain_amplitude_face_on = Fn("gw_strain_amplitude_face_on", 3, False, True, True, True)


def strain_amplitude_face_on(chirp_mass_msun: float | Measured, gw_frequency_hz: float | Measured, distance_mpc: float | Measured, *, settings: Settings | Mapping[str, Any] | None = None, correlation: list[list[float]] | None = None) -> float | Uncertain:
    """h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D).

    Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
    Range: each argument > 0.
    Source: derived from the quadrupole formula; read: none; locator: missing.
    A plain number gives a float. A `Measured` argument gives an `Uncertain` result
    (value, std_dev, warning); `correlation=` is the matrix of the inputs, in the order above.

    Example:
        >>> gw.strain_amplitude_face_on(chirp_mass_msun=1000000000.0, gw_frequency_hz=1e-08, distance_mpc=100.0)
        5.51712e-15
    """
    return invoke(_strain_amplitude_face_on, settings, [chirp_mass_msun, gw_frequency_hz, distance_mpc], None, correlation)
