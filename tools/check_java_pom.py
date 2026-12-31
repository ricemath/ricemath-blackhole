"""Check Maven metadata against Cargo without Maven or network access."""

import sys
import tomllib
from pathlib import Path
from xml.etree.ElementTree import Element, XMLPullParser


def metadata(path: Path) -> dict[str, str]:
    """Read direct project fields, rejecting DTDs and package dependencies."""
    source = path.read_text(encoding="utf-8")
    if "<!DOCTYPE" in source:
        sys.exit("POM must not contain a document type declaration")
    parser = XMLPullParser(events=("start",))
    parser.feed(source)
    parser.close()
    project = next(parser.read_events())[-1]
    if not isinstance(project, Element):
        sys.exit("POM must have a root element")
    for element in project.iter():
        element.tag = element.tag.rsplit("}", 1)[-1]
    if project.find("dependencies/dependency") is not None:
        sys.exit("Java package must have no dependency")
    return {field.tag: (field.text or "").strip() for field in project}


def check(root: Path) -> str:
    """Return the matching package version or reject a missing or stale POM."""
    version = tomllib.loads((root / "Cargo.toml").read_text())["package"]["version"]
    pom = metadata(root / "java/pom.xml")
    if pom.get("version") != version:
        sys.exit("POM/Cargo version mismatch")
    if pom.get("groupId") != "com.ricemath":
        sys.exit("POM groupId mismatch")
    if pom.get("artifactId") != "ricemath-blackhole":
        sys.exit("POM artifactId mismatch")
    return version


if __name__ == "__main__":
    print(check(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent))
