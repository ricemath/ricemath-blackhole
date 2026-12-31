"""Exit 0 when this machine can run code built for an x86-64 level (x86-64-v3 or x86-64-v4)."""

import ctypes
import sys
from pathlib import Path

V3 = {"avx2", "bmi1", "bmi2", "fma", "movbe", "abm"}
V4 = V3 | {"avx512f", "avx512bw", "avx512cd", "avx512dq", "avx512vl"}


def linux_flags() -> set[str]:
    """Return the processor flags that Linux lists."""
    with Path("/proc/cpuinfo").open(encoding="utf-8") as f:
        for line in f:
            if line.startswith("flags"):
                flags = set(line.split(":", 1)[1].split())
                if "lzcnt" in flags:
                    flags.add("abm")
                return flags
    return set()


def windows_flags() -> set[str]:
    """Return the level flags that Windows reports."""
    windll = vars(ctypes)["windll"]  # this name exists on Windows only
    present = windll.kernel32.IsProcessorFeaturePresent
    flags = set()
    if present(40):  # PF_AVX2_INSTRUCTIONS_AVAILABLE
        flags |= V3
    if present(41):  # PF_AVX512F_INSTRUCTIONS_AVAILABLE
        flags |= V4
    return flags


def main() -> int:
    """Return 0 when the level can run here, 1 when not, 2 for a wrong argument."""
    level = sys.argv[1] if len(sys.argv) > 1 else ""
    need = {"x86-64-v3": V3, "x86-64-v4": V4}.get(level)
    if need is None:
        print("usage: cpu_level.py x86-64-v3|x86-64-v4", file=sys.stderr)
        return 2
    flags = windows_flags() if sys.platform == "win32" else linux_flags()
    return 0 if need <= flags else 1


if __name__ == "__main__":
    sys.exit(main())
