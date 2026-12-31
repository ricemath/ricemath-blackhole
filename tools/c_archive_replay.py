"""Replay generated fixture inputs through two C libraries and compare result bits."""

import ctypes
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def signatures() -> dict[str, tuple[str, int, bool]]:
    """Read the plain, default-settings ABI from the generated header."""
    header = (ROOT / "capi/include/ricemath_blackhole.h").read_text(encoding="utf-8")
    result = {}
    for symbol, arguments in re.findall(r"int32_t (rm_blackhole_\w+)\(([^;]+)\);", header):
        args = arguments.split(", ")
        if args[-2:] != ["double* out", "rm_blackhole_detail* detail"]:
            continue
        mode = args[:2] == ["const uint8_t* mode_key", "size_t mode_key_len"]
        inputs = args[2:-2] if mode else args[:-2]
        if not all(re.fullmatch(r"double \w+", arg) for arg in inputs):
            continue
        name = symbol.removeprefix("rm_blackhole_").split("_", 1)[1]
        result[name] = (symbol, len(inputs), mode)
    return result


def call(library: ctypes.CDLL, signature: tuple[str, int, bool],
         values: list[float], mode: str) -> tuple[int, bytes]:
    """Call a plain export with valid local output storage and no detail output."""
    symbol, count, has_mode = signature
    function = getattr(library, symbol)
    function.argtypes = ([ctypes.c_char_p, ctypes.c_size_t] if has_mode else []) + [
        *([ctypes.c_double] * count), ctypes.POINTER(ctypes.c_double), ctypes.c_void_p,
    ]
    function.restype = ctypes.c_int32
    raw = mode.encode("utf-8")
    arguments = [raw, len(raw), *values] if has_mode else values
    output = ctypes.c_double()
    status = function(*arguments, ctypes.byref(output), None)
    return status, struct.pack("<d", output.value)


def replay(baseline: ctypes.CDLL, staged: ctypes.CDLL) -> int:
    """Compare statuses and exact output bits for the oracle-generated inputs."""
    table = signatures()
    count = 0
    for path in sorted((ROOT / "tests/data").glob("*.tsv")):
        if path.stem == "plain_api":
            continue  # This file uses Rust call expressions rather than TSV input columns.
        for line in path.read_text(encoding="utf-8").splitlines():
            cells = line.split("\t")
            name, _, mode = cells[0].partition(":")
            if name not in table:
                if name == "function" or name.startswith("check_"):
                    continue
                message = f"unknown fixture function: {name} in {path.name}"
                raise ValueError(message)
            signature = table[name]
            values = [float(value) for value in cells[1:] if value][:signature[1]]
            expected = call(baseline, signature, values, mode)
            actual = call(staged, signature, values, mode)
            if actual != expected:
                message = f"{path.name}: {cells[0]}({values}): {actual} != baseline {expected}"
                raise ValueError(message)
            count += 1
    if count < 500:
        message = f"too few fixture rows: {count}"
        raise ValueError(message)
    return count


def main() -> None:
    """Load only libraries whose processor level has already been checked."""
    baseline, staged = (ctypes.CDLL(str(Path(arg).resolve())) for arg in sys.argv[1:])
    count = replay(baseline, staged)
    print(f"C archive replay: {count} rows have baseline status and result bits")


if __name__ == "__main__":
    main()
