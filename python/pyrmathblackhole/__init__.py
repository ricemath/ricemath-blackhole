"""Python package of ricemath-blackhole. See docs/python.md."""
from __future__ import annotations

import os
from collections.abc import Mapping
from typing import Any

from ._calibrations import CITATIONS as _CITATIONS
from ._calibrations import QnmMode
from ._settings import Measured, Settings
from .errors import ConfigError, LibraryError, RicemathError, SettingError

__version__ = "0.1.0"
__all__ = ["ConfigError", "LibraryError", "Measured", "QnmMode", "RicemathError", "SettingError", "Settings",
           "Uncertain", "UncertainWarning", "WarningKind", "accretion", "binary", "calibrations", "gw", "kerr",
           "load_env_file", "orbit", "remnant", "resolve", "settings", "subgrid", "tde", "winds"]


def load_env_file(path: str | os.PathLike[str]) -> Settings:
    """Read a `.env` file into new `Settings`. `os.environ` is not changed."""
    s = Settings()
    with open(path, encoding="utf-8", newline="") as handle:
        s.apply_env_text(handle.read(), file=os.fspath(path))
    return s


def _initial() -> Settings:
    """Defaults, then the file that RICEMATH_CONFIG names, then RICEMATH_BLACKHOLE_*. No folder is searched."""
    s = Settings()
    path = os.environ.get("RICEMATH_CONFIG")
    if path:
        s.apply_file(path)
    s.apply_env()
    return s


settings: Settings = _initial()
"""The module object: defaults, file, environment. A program changes it with attributes."""


def resolve(override: Settings | Mapping[str, Any] | None = None) -> Settings:
    """The settings of one call: the module `settings`, or the argument `settings=` (a `Settings`, or a
    mapping of keys that replace values of a copy of the module `settings`)."""
    if override is None:
        return settings
    if isinstance(override, Settings):
        return override
    s = settings.copy()
    for key, value in override.items():
        s.set(key, value)
    return s


def calibrations() -> dict[str, str]:
    """The keys of the calibration sets that the library ships, each with its citation (the source)."""
    return _CITATIONS.copy()


from . import _batch, accretion, binary, gw, kerr, orbit, remnant, subgrid, tde, winds
from ._call import Uncertain, UncertainWarning, WarningKind

_batch.install()
