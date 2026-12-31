"""Check Maven metadata against Cargo without Maven or network access."""

import sys
import tomllib
from pathlib import Path
from xml.parsers import expat


def metadata(path: Path) -> dict[str, str]:
    """Read direct project fields, rejecting DTDs and package dependencies."""
    parser = expat.ParserCreate(namespace_separator="}")
    stack: list[str] = []
    fields: dict[str, str] = {}

    def start(name: str, _attributes: dict[str, str]) -> None:
        stack.append(name.rsplit("}", 1)[-1])
        if stack == ["project", "dependencies", "dependency"]:
            sys.exit("Java package must have no dependency")

    def end(_name: str) -> None:
        stack.pop()

    def text(value: str) -> None:
        if len(stack) == 2 and stack[0] == "project":
            key = stack[1]
            fields[key] = fields.get(key, "") + value

    def doctype(*_args: object) -> None:
        sys.exit("POM must not contain a document type declaration")

    parser.StartElementHandler = start
    parser.EndElementHandler = end
    parser.CharacterDataHandler = text
    parser.StartDoctypeDeclHandler = doctype
    with path.open("rb") as source:
        parser.ParseFile(source)
    return {key: value.strip() for key, value in fields.items()}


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
