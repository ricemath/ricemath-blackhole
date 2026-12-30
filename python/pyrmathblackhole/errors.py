"""Errors of the settings. Each one is also a `ValueError`."""
from __future__ import annotations


class RicemathError(ValueError):
    """Base class. Fields: kind, line, key, reason (and file when a file is the source)."""

    def __init__(self, kind: str, reason: str, line: int = 0, key: str = "", file: str | None = None):
        self.kind = kind
        self.reason = reason
        self.line = line
        self.key = key
        self.file = file
        self.index: int | None = None  # set by the batch functions
        where = ""
        if file:
            where = f"{file}: "
        if line:
            where += f"line {line}: "
        super().__init__(f"{where}{kind}: {reason}" + (f" ({key})" if key else ""))


class ConfigError(RicemathError):
    """Config text that the C library refuses."""


class SettingError(RicemathError):
    """A wrong key or value given by a call."""


class LibraryError(RicemathError):
    """Another status of the C library."""
