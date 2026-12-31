#!/bin/sh
# Exercise the same resource layout as the multi-platform Maven jar, entirely offline.
set -eu
cd "$(dirname "$0")/.."
ROOT=$(pwd)
VERSION=$(python3 -I tools/check_java_pom.py)
for tool in java javac jar; do
    command -v "$tool" >/dev/null 2>&1 || { echo "gate: missing tool: $tool" >&2; exit 1; }
done
nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole-capi
case $(uname -s) in
    Linux) OS=linux; FILE=libricemath_blackhole_capi.so ;;
    Darwin) OS=macos; FILE=libricemath_blackhole_capi.dylib ;;
    MINGW*|MSYS*|CYGWIN*) OS=windows; FILE=ricemath_blackhole_capi.dll ;;
    *) echo "Unsupported jar test OS" >&2; exit 1 ;;
esac
case $(uname -m) in
    x86_64|amd64) ARCH=x86_64 ;;
    arm64|aarch64) ARCH=aarch64 ;;
    *) echo "Unsupported jar test architecture" >&2; exit 1 ;;
esac
WORK=$(mktemp -d)
# TemporaryDirectory also handles cleanup on failure, without a shell removal command.
export WORK
python3 -I - "$ROOT" "$VERSION" "$OS-$ARCH" "$FILE" <<'PY'
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

root, version, platform, filename = sys.argv[1:]
root = Path(root)
work = Path(os.environ["WORK"])
try:
    classes, tests = work / "classes", work / "tests"
    native = classes / "native" / platform
    native.mkdir(parents=True)
    target = Path(os.environ.get("CARGO_TARGET_DIR", root / "target"))
    shutil.copy2(target / "debug" / filename, native / filename)
    meta = classes / "META-INF"
    meta.mkdir()
    for name in ("LICENSE-MIT", "LICENSE-APACHE", "NOTICE"):
        shutil.copy2(root / name, meta / name)
    sources = sorted(str(p) for folder in ("src", "generated") for p in (root / "java" / folder).rglob("*.java"))
    subprocess.run(["javac", "--release", "22", "-Xlint:all", "-Werror", "-d", str(classes), *sources], check=True)
    jar = work / f"ricemath-blackhole-{version}.jar"
    # jar --create keeps this check independent of Maven and its plugin cache.
    subprocess.run(["jar", "--create", "--file", str(jar), "-C", str(classes), "."], check=True)
    test_sources = sorted(str(p) for p in (root / "java/test").rglob("*.java"))
    subprocess.run(["javac", "--release", "22", "-Xlint:all", "-Werror", "-cp", str(jar), "-d", str(tests), *test_sources], check=True)
    env = dict(os.environ)
    for name in ("RICEMATH_BLACKHOLE_LIB", "LD_LIBRARY_PATH", "DYLD_LIBRARY_PATH", "JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS"):
        env.pop(name, None)
    # Equivalent to env -u RICEMATH_BLACKHOLE_LIB; no native path property is passed.
    with tempfile.TemporaryDirectory(prefix="blackhole-jar-replay-") as isolated:
        extraction = Path(isolated) / "extraction"
        extraction.mkdir()
        for name in ("ReplayTest", "LoaderTest", "ErrorsTest", "CoverageTest", "ConfigCasesTest", "UncertainTest", "PageTest"):
            subprocess.run(["java", "--enable-native-access=ALL-UNNAMED", f"-Drepo.root={root}",
                            f"-Djava.io.tmpdir={extraction}",
                            "-cp", os.pathsep.join((str(jar), str(tests))),
                            f"com.ricemath.blackhole.{name}"], env=env, cwd=isolated, check=True)
            if name != "PageTest" and list(extraction.iterdir()):
                raise SystemExit("native extraction directory was not removed at shutdown")
        thin = work / "without-native.jar"
        subprocess.run(["jar", "--create", "--file", str(thin), "-C", str(classes), "com"], check=True)
        command = ["java", "--enable-native-access=ALL-UNNAMED", f"-Drepo.root={root}",
                   "-cp", os.pathsep.join((str(thin), str(tests))), "com.ricemath.blackhole.ReplayTest"]
        library_path = str((native / filename).resolve())
        subprocess.run(command, env={**env, "RICEMATH_BLACKHOLE_LIB": library_path}, cwd=isolated, check=True)
        subprocess.run([*command[:2], f"-Dricemath.blackhole.lib={library_path}", *command[2:]],
                       env={**env, "RICEMATH_BLACKHOLE_LIB": "missing-environment-library"}, cwd=isolated, check=True)
        missing = subprocess.run(command, env=env, cwd=isolated, capture_output=True, text=True)
        if missing.returncode == 0 or platform not in missing.stderr or "ricemath.blackhole.lib" not in missing.stderr:
            raise SystemExit("missing platform diagnostic must name the platform and property")
    print("java jar: bundled replay and loader checks passed")
finally:
    shutil.rmtree(work)
PY
