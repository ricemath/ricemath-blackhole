"""Check Maven metadata against Cargo without Maven or network access."""

import sys
import tomllib
import xml.etree.ElementTree as ET
from pathlib import Path


def check(root: Path) -> str:
    """Return the matching package version or reject a missing or stale POM."""
    version = tomllib.loads((root / "Cargo.toml").read_text())["package"]["version"]
    pom = ET.parse(root / "java/pom.xml").getroot()
    if pom.findtext("{*}version") != version:
        raise ValueError("POM/Cargo version mismatch")
    if pom.findtext("{*}groupId") != "com.ricemath":
        raise ValueError("POM groupId mismatch")
    if pom.findtext("{*}artifactId") != "ricemath-blackhole":
        raise ValueError("POM artifactId mismatch")
    if pom.findall("{*}dependencies/{*}dependency"):
        raise ValueError("Java package must have no dependency")
    return version


if __name__ == "__main__":
    print(check(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent))
