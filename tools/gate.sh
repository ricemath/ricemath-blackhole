#!/bin/sh
# All checks are offline. Run from any directory.
set -eu
cd "$(dirname "$0")/.."
# A review names the base commit of the change: the steps of the languages that the change does not
# touch are left out first. When a step of this shorter gate fails, the whole gate decides.
if [ "$#" -eq 0 ] && [ -n "${SKYBUILD_REVIEW_BASE:-}" ]; then
  mkdir -p target
  if python3 -I tools/gate_scope.py target/gate-scoped.sh; then
    SCOPED=$(cat target/gate-scoped.sh)
    if env -u SKYBUILD_REVIEW_BASE sh -c "$SCOPED" "$PWD/tools/gate.sh"; then exit 0; fi
    printf '\n== A step of the shorter gate failed: the whole gate runs now\n'
  fi
  unset SKYBUILD_REVIEW_BASE
fi
step() { printf '\n== %s\n' "$1"; }
export CARGO_NET_OFFLINE=true
export RUSTUP_AUTO_INSTALL=0
export RICEMATH_REPO_TESTS=1
export PATH="$HOME/.cargo/bin:$PATH"
python3 -I tools/parts.py --write
python3 -I tools/parts.py --check
python3 -I tools/bibliography.py --write
step "Made files: third-party notices"
python3 -I tools/third_party_notices.py --check
step "Python: wheel licence files"
python3 -I - <<'PY'
import pathlib
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

with tempfile.TemporaryDirectory(prefix="blackhole-wheel-check-", dir="/tmp") as temporary:
    root = pathlib.Path.cwd()
    staging = pathlib.Path(temporary) / "python"
    shutil.copytree(
        root / "python",
        staging,
        ignore=shutil.ignore_patterns("build", "*.egg-info", "dist", "__pycache__"),
    )
    for leaf in ("LICENSE-MIT", "LICENSE-APACHE", "NOTICE"):
        shutil.copyfile(root / leaf, staging / leaf)
    wheelhouse = pathlib.Path(temporary) / "wheelhouse"
    wheelhouse.mkdir()
    subprocess.run(
        [sys.executable, "-m", "pip", "wheel", "--no-deps", "--no-build-isolation",
         "--wheel-dir", str(wheelhouse), str(staging)],
        check=True,
        stdout=subprocess.DEVNULL,
        env={**os.environ, "PIP_CACHE_DIR": str(pathlib.Path(temporary) / "pip-cache")},
    )
    wheels = list(wheelhouse.glob("*.whl"))
    if len(wheels) != 1:
        sys.exit("wheel notice check: expected one wheel")
    with zipfile.ZipFile(wheels[0]) as wheel:
        names = wheel.namelist()
        for leaf in ("LICENSE-MIT", "LICENSE-APACHE", "NOTICE"):
            matches = [name for name in names if ".dist-info/" in name and name.endswith("/" + leaf)]
            if len(matches) != 1 or wheel.read(matches[0]) != (root / leaf).read_bytes():
                sys.exit("wheel notice check: " + leaf + " differs from the root file")
print("wheel licence files and NOTICE match root files")
PY
step "WebAssembly: npm licence files"
if command -v npm >/dev/null 2>&1; then
    node - <<'JS'
const fs = require('fs');
const cp = require('child_process');
const path = require('path');
const root = process.cwd();
const out = cp.execFileSync('npm', ['pack', '--dry-run', '--json'], {cwd: 'wasm/js', encoding: 'utf8', env: {...process.env, npm_config_cache: '/tmp/blackhole-npm-cache'} });
const files = JSON.parse(out)[0].files.map(x => x.path);
for (const name of ['NOTICE', 'LICENSE-MIT', 'LICENSE-APACHE']) {
  if (!files.includes(name) || fs.readFileSync(path.join('wasm/js', name)).compare(fs.readFileSync(name)) !== 0) {
    throw new Error(`npm package ${name} is missing or differs from root`);
  }
}
console.log('npm licence files and NOTICE match root files');
JS
else
    echo "gate: missing tool: npm" >&2
    exit 1
fi
step "Made files: core snapshot, spec and number checks"
python3 -I tools/check_core_snapshot.py --self-test
python3 -I tools/check_core_snapshot.py
python3 -I tools/check_spec_functions.py
python3 -I tools/check_exact_numbers.py --self-test
python3 -I tools/check_exact_numbers.py
python3 -I tools/list_uncertain_forms.py --check
python3 -I tools/bibliography.py --check
step "Validation report"
python3 -I tools/validation_report.py --check
step "Made files: C API"
python3 -I tools/gen_capi.py --check
step "Python: made files"
python3 -I tools/gen_pywrap.py --check
step "WebAssembly: made files"
python3 -I tools/gen_wasm.py --check
step "R: made files"
python3 -I tools/gen_rwrap.py --check
step "COBOL: made files"
python3 -I tools/gen_cobol.py --check
step "Fortran: made files"
python3 -I tools/gen_fortran.py --check
step "Perl: made files"
python3 -I tools/gen_perl.py --check
step "MATLAB: made files"
python3 -I tools/gen_matlab.py --check
step "WebAssembly: JavaScript made files"
python3 -I tools/gen_js.py --check
step "Excel: made files"
python3 -I tools/gen_excel.py --check

step "C#: made files"
python3 -I tools/gen_csharp.py --check


step "XLL: made files"
python3 -I tools/gen_excel_xll.py --check
step "Go: made files"
python3 -I tools/gen_go.py --check
python3 -I tools/gen_go_forms.py --check
step "Java: made files"
python3 -I tools/gen_java.py --check
step "Ada: made files"
python3 -I tools/gen_ada.py --check
step "crate package: file list"
echo "== crates.io package: file list and size"
python3 -I - <<'EOF'
"""crates.io package: only the crate files, the required files, and a small archive."""
import os
import subprocess
import sys
import tarfile
import tempfile

ALLOWED = {"Cargo.toml", "Cargo.toml.orig", "Cargo.lock", ".cargo_vcs_info.json", "README.md",
           "LICENSE-MIT", "LICENSE-APACHE", "NOTICE", "PROVENANCE.md", "CHANGELOG.md",
           "CITATION.cff"}
REQUIRED = ("Cargo.toml", "README.md", "LICENSE-MIT", "LICENSE-APACHE", "src/lib.rs")
LIMIT = 5000000
try:
    run = subprocess.run(["cargo", "package", "--list", "--allow-dirty", "--offline"],
                         capture_output=True, text=True)
except OSError as error:
    sys.exit(f"crates.io package: cargo package --list failed: {error}")
if run.returncode != 0:
    sys.exit("crates.io package: cargo package --list failed:\n" + run.stderr)
paths = [line.strip() for line in run.stdout.splitlines() if line.strip()]
bad = [p for p in paths if p not in ALLOWED and not p.startswith(("src/", "tests/", "examples/", "benches/"))]
if bad:
    sys.exit("crates.io package: path not allowed in the package: " + ", ".join(bad))
missing = [p for p in REQUIRED if p not in paths]
if missing:
    sys.exit("crates.io package: required file not in the package: " + ", ".join(missing))
handle, archive = tempfile.mkstemp(suffix=".tar.gz")
os.close(handle)
try:
    with tarfile.open(archive, "w:gz") as tar:
        for p in paths:
            source = "Cargo.toml" if p == "Cargo.toml.orig" else p
            if os.path.isfile(source):
                tar.add(source, arcname=p)
    size = os.path.getsize(archive)
finally:
    os.remove(archive)
if size > LIMIT:
    sys.exit(f"crates.io package: archive is {size} bytes, more than {LIMIT}")
print(f"crates.io package: {len(paths)} files, {size} bytes")
EOF
step "crate package: unpacked package tests"
echo "== crates.io package: unpacked package tests with no python3, node or git"
python3 -I - <<'EOF2'
"""Test the crate package as the user gets it: unpack it outside the repository, run cargo test there."""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

PATCH = 'patch.crates-io.ricemath-core.path="vendor/generated/num-core"'
repo = os.getcwd()
env = dict(os.environ)
for old in glob.glob("target/package/ricemath-blackhole-*.crate"):
    os.remove(old)
run = subprocess.run(["cargo", "package", "--no-verify", "--allow-dirty", "--offline", "--config", PATCH],
                     capture_output=True, text=True)
if run.returncode != 0:
    sys.exit("package test: cargo package failed:\n" + run.stderr)
crates = glob.glob("target/package/ricemath-blackhole-*.crate")
if len(crates) != 1:
    sys.exit("package test: expected exactly one .crate file, found " + str(len(crates)))
crate = os.path.abspath(crates[0])
work = tempfile.mkdtemp(prefix="package-test-")
total = 0
try:
    subprocess.run(["tar", "-xzf", crate, "-C", work], check=True)
    unpacked = glob.glob(os.path.join(work, "ricemath-blackhole-*"))
    if len(unpacked) != 1:
        sys.exit("package test: the archive has no single package folder")
    folder = unpacked[0]
    shutil.copytree("vendor/generated/num-core", os.path.join(folder, "vendor/generated/num-core"))
    bin_dir = os.path.join(work, "bin")
    os.makedirs(bin_dir)
    for tool in ("cargo", "rustc", "cc", "gcc", "ld", "as", "ar"):
        found = shutil.which(tool, path=env.get("PATH", ""))
        if found:
            os.symlink(found, os.path.join(bin_dir, tool))
    for tool in ("python3", "node", "git"):
        stub = os.path.join(bin_dir, tool)
        with open(stub, "w") as handle:
            handle.write("#!/bin/sh\necho \"$0: not available in the package test\" >&2\nexit 127\n")
        os.chmod(stub, 0o755)
    env["PATH"] = bin_dir
    env["CARGO_TARGET_DIR"] = os.path.join(repo, "target/package-test")
    env.setdefault("HOME", os.path.expanduser("~"))
    # The test files hold the path of the folder (CARGO_MANIFEST_DIR); a cached build of an older folder is wrong.
    subprocess.run(["cargo", "clean", "--offline", "-p", "ricemath-blackhole", "--config", PATCH], cwd=folder, env=env,
                   capture_output=True, text=True)
    test = subprocess.run(["cargo", "test", "--offline", "--config", PATCH], cwd=folder, env=env,
                          capture_output=True, text=True)
    if test.returncode != 0:
        sys.stdout.write(test.stdout)
        sys.stderr.write(test.stderr)
        sys.exit("package test: cargo test failed in the unpacked package")
    for line in test.stdout.splitlines():
        found = re.match(r"test result: ok\. (\d+) passed", line)
        if found:
            total += int(found.group(1))
finally:
    shutil.rmtree(work, ignore_errors=True)
print(f"package test: {total} tests passed in the unpacked package")
if total == 0:
    sys.exit("package test: no test ran in the unpacked package")
EOF2
step "Made files: lint standard"
echo "== lint standard v1: tables, exceptions, ruff"
python3 -I tools/lint/check_lints.py
if ! command -v ruff >/dev/null 2>&1; then
    echo "gate: missing tool: ruff" >&2
    exit 1
fi
ruff check --no-cache --config tools/lint/ruff-baseline.toml tools tests
step "cargo fmt"
nice -n 10 cargo fmt --all --check
step "cargo clippy and cargo test"
nice -n 10 cargo clippy --offline --locked -j 2 --workspace --all-targets -- -D warnings
nice -n 10 cargo test --offline --locked -j 2 --workspace
nice -n 10 cargo clippy --offline --locked -j 2 -p ricemath-blackhole --all-targets --features simd -- -D warnings
nice -n 10 cargo test --offline --locked -j 2 -p ricemath-blackhole --features simd
step "no_std: build without the standard library"
echo "== microcontroller: the library builds without the standard library"
if ! rustup target list --installed | grep -qx thumbv7em-none-eabihf; then
    echo "gate: missing Rust target: thumbv7em-none-eabihf" >&2
    exit 1
fi
nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole --no-default-features --target thumbv7em-none-eabihf
nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole --no-default-features --features simd --target thumbv7em-none-eabihf
step "ARM64 (NEON) kernels"
echo "== ARM64 (NEON) kernels: tools and target"
QEMU_BIN=""
for candidate in qemu-aarch64 qemu-aarch64-static; do
    if command -v "$candidate" >/dev/null 2>&1; then
        QEMU_BIN="$candidate"
        break
    fi
done
if [ -z "$QEMU_BIN" ]; then
    echo "gate: missing tool: qemu-aarch64 (or qemu-aarch64-static)" >&2
    exit 1
fi
if ! command -v aarch64-linux-gnu-gcc >/dev/null 2>&1; then
    echo "gate: missing tool: aarch64-linux-gnu-gcc (the aarch64 cross compiler)" >&2
    exit 1
fi
if ! rustup target list --installed 2>/dev/null | grep -qx aarch64-unknown-linux-gnu; then
    echo "gate: missing Rust target: aarch64-unknown-linux-gnu" >&2
    exit 1
fi
nice -n 10 cargo clippy --offline --locked -j 2 -p ricemath-blackhole --all-targets --features simd \
    --target aarch64-unknown-linux-gnu -- -D warnings
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=aarch64-linux-gnu-gcc \
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUNNER="$QEMU_BIN -L /usr/aarch64-linux-gnu" \
    nice -n 10 cargo test --offline --locked -j 2 -p ricemath-blackhole --features simd \
    --target aarch64-unknown-linux-gnu --test batch --test batch_simd
step "C library: smoke test and examples"
echo "== C99 smoke test of the C library"
nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole-capi
SMOKE_DIR="$(mktemp -d)"
trap 'rm -rf "$SMOKE_DIR"' EXIT
CC_BIN="${CC:-cc}"
"$CC_BIN" -std=c99 -Wall -Wextra -Werror -pedantic -Icapi/include capi/tests/smoke.c \
    "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.a" -lpthread -ldl -lm -o "$SMOKE_DIR/smoke"
echo "== C example of docs/c-api.md: output compared"
"$CC_BIN" -std=c99 -Wall -Wextra -Werror -pedantic -Icapi/include capi/examples/batch.c \
    "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.a" -lpthread -ldl -lm -o "$SMOKE_DIR/example"
"$SMOKE_DIR/example" > "$SMOKE_DIR/example.out"
python3 -I - "$SMOKE_DIR/example.out" <<'EOF'
import re
import sys
doc = open("docs/c-api.md").read()
block = re.search(r"```text\n(.*?)```", doc, re.DOTALL)
if not block or block.group(1) != open(sys.argv[1]).read():
    sys.exit("docs/c-api.md: the output block differs from the output of capi/examples/batch.c")
src = re.search(r"```c\n(\s*/\* Example.*?)```", doc, re.DOTALL)
if not src or src.group(1) != open("capi/examples/batch.c").read():
    sys.exit("docs/c-api.md: the code block differs from capi/examples/batch.c")
print("c-api example: output and code match docs/c-api.md")
EOF
nice -n 10 cargo test --offline --locked -j 2 -p ricemath-blackhole-capi --features simd --test batch_calls
step "Python: package tests"
echo "== Python package pyrmathblackhole: tests against the debug C library"
if git ls-files python | grep -q '/_lib/.*\.\(so\|dylib\|dll\)$'; then
    echo "gate: a built library is a tracked file in python/" >&2
    exit 1
fi
PYRMATHBLACKHOLE_LIB="${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so" \
    python3 -I -m unittest discover -s python/tests
step "Python: complete types"
echo "== Python package pyrmathblackhole: each public name has a complete type"
if ! command -v pyright >/dev/null 2>&1; then
    echo "gate: missing tool: pyright" >&2
    exit 1
fi
PYTHONPATH=python pyright --verifytypes pyrmathblackhole --ignoreexternal
step "C library: smoke run"
"$SMOKE_DIR/smoke"
step "WebAssembly: build and replay"
echo "== WebAssembly build: the file is built, not tracked; Node replays the reference files"
if ! command -v node >/dev/null 2>&1; then
    echo "gate: missing tool: node" >&2
    exit 1
fi
if [ -n "$(git ls-files '*.wasm')" ]; then
    echo "gate: a .wasm file is tracked in git" >&2
    exit 1
fi
WASM_FILE="$(sh wasm/build.sh | tail -n 1)"
nice -n 10 cargo run -q --offline --locked -j 2 -p ricemath-blackhole-wasm --example dump_bits -- . > "$SMOKE_DIR/bits.txt"
node tools/wasm_replay.mjs "$WASM_FILE" "$SMOKE_DIR/bits.txt" .
step "R: package"
echo "== R package ricemathblackhole: install into a temporary library; testthat replays the reference files"
sh tools/r_test.sh "$SMOKE_DIR/bits.txt"
step "COBOL: package"
echo "== COBOL package cobol/: GnuCOBOL build with -Wall, replay of the reference files, settings cases, example"
sh tools/cobol_test.sh
step "Fortran: package"
echo "== Fortran package ricemath_blackhole: gfortran -std=f2018 -Wall -Wextra -Werror; fpm tests replay the reference files"
for tool in gfortran fpm; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
FORTRAN_LIB_DIR="$(cd "${CARGO_TARGET_DIR:-target}/debug" && pwd)"
(
    cd fortran
    RMB_REPO_ROOT="$(cd .. && pwd)"
    export RMB_REPO_ROOT
    unset RICEMATH_CONFIG
    FPM_FLAGS="-std=f2018 -Wall -Wextra -Werror"
    fpm test --flag "$FPM_FLAGS" --link-flag "-L$FORTRAN_LIB_DIR"
    RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3e8 fpm test test_env --flag "$FPM_FLAGS" --link-flag "-L$FORTRAN_LIB_DIR"
    fpm run --example readme_example --flag "$FPM_FLAGS" --link-flag "-L$FORTRAN_LIB_DIR" 2>&1 \
        | grep -v -e '^\[[ 0-9]*%\]' -e '^Project ' > "$SMOKE_DIR/fortran_example.out"
)
python3 -I - "$SMOKE_DIR/fortran_example.out" <<'EOF'
import re
import sys
doc = open("fortran/README.md").read()
if not doc.startswith("<!-- user-page -->"):
    sys.exit("fortran/README.md: the mark <!-- user-page --> is missing")
src = re.search(r"```fortran\n(program readme_example.*?)```", doc, re.DOTALL)
if not src or src.group(1) != open("fortran/example/readme_example.f90").read():
    sys.exit("fortran/README.md: the code block differs from fortran/example/readme_example.f90")
out = re.search(r"```text\n(.*?)```", doc, re.DOTALL)
if not out or out.group(1) != open(sys.argv[1]).read():
    sys.exit("fortran/README.md: the output block differs from the output of the example")
print("fortran example: output and code match fortran/README.md")
EOF
step "Perl: package"
echo "== Perl package Math::RiceMath::Blackhole: perltidy, perlcritic, build, prove (replay, errors, settings, coverage, page)"
sh tools/perl_test.sh
step "MATLAB: package"
echo "== MATLAB package ricemath.blackhole: MEX build; Octave replays the reference files"
sh tools/matlab_test.sh
step "XLL: add-in"
echo "== Excel add-in excel-xll: host test, README example, Windows build with mingw, exports"
sh tools/excel_xll_test.sh
step "WebAssembly: JavaScript package"
echo "== JavaScript package @ricemath/blackhole: tsc strict, Node tests, README example"
if ! command -v tsc >/dev/null 2>&1; then
    echo "gate: missing tool: tsc" >&2
    exit 1
fi
tsc --noEmit --strict --checkJs --allowJs --target es2022 --module nodenext --moduleResolution nodenext \
    --lib es2022,dom wasm/js/test/api.test.js wasm/js/index.d.ts
node wasm/js/test/run.mjs "$WASM_FILE" .
step "Excel: Office.js package"
echo "== Excel (Office.js) package excel/: tsc strict, Node tests (reference data, settings, coverage of the header, README example)"
if ! node -e 'const [a, b] = process.versions.node.split(".").map(Number); process.exit(a > 22 || (a === 22 && b >= 18) ? 0 : 1)'; then
    echo "gate: node 22.18 or newer is needed for the tests of excel/" >&2
    exit 1
fi
tsc -p excel/tsconfig.json
node excel/test/run.ts "$WASM_FILE" .

step "C#: assembly"
echo "== C# assembly Ricemath.Blackhole: format, build with warnings as errors, tests, README example"
if ! command -v dotnet >/dev/null 2>&1; then
    echo "gate: missing tool: dotnet" >&2
    exit 1
fi
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1
RMB_CAPI_LIBRARY="$(pwd)/${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so"
export RMB_CAPI_LIBRARY
dotnet format csharp/tests/Ricemath.Blackhole.Tests.csproj --verify-no-changes
dotnet format csharp/Ricemath.Blackhole.csproj --verify-no-changes
dotnet format csharp/example/Example.csproj --verify-no-changes
dotnet build csharp/tests/Ricemath.Blackhole.Tests.csproj -c Debug -v q --nologo
dotnet build csharp/example/Example.csproj -c Debug -v q --nologo
RMB_REPO_ROOT="$(pwd)" dotnet run --no-build --project csharp/tests/Ricemath.Blackhole.Tests.csproj
dotnet run --no-build --project csharp/example/Example.csproj > "$SMOKE_DIR/csharp.out"
python3 -I - "$SMOKE_DIR/csharp.out" <<'EOF2'
import re
import sys
page = open("csharp/README.md").read()
block = re.search(r"```text\n(.*?)```", page, re.DOTALL)
if not block or block.group(1) != open(sys.argv[1]).read():
    sys.exit("csharp/README.md: the output block differs from the output of csharp/example/Program.cs")
print("csharp example: output matches csharp/README.md")
EOF2

step "Go: format, vet, build, tests"
echo "== Go port go/: gofmt, go vet, golangci-lint, build, go test -race"
for tool in go gofmt golangci-lint; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
if [ -n "$(gofmt -l go)" ]; then
    echo "gate: gofmt differs in go/" >&2
    exit 1
fi
(
    cd go
    go vet ./...
    golangci-lint run ./...
    go build ./...
    go test -race -count=1 ./...
)
step "Go: coverage and example"
echo "== Go port go/: header coverage, user page, README example"
(
    cd go
    go test -race -count=1 -run 'TestHeaderCoverage|TestUserPageAndNamesOfTheLanguage' ./...
    go run ./example/readme > "$SMOKE_DIR/go_example.out"
)
python3 -I - "$SMOKE_DIR/go_example.out" <<'EOF'
import re
import sys
doc = open("go/README.md").read()
if "<!-- user-page -->" not in doc:
    sys.exit("go/README.md: the mark <!-- user-page --> is missing")
src = re.search(r"```go\n(.*?)```", doc, re.DOTALL)
if not src or src.group(1) != open("go/example/readme/main.go").read():
    sys.exit("go/README.md: the code block differs from go/example/readme/main.go")
out = re.search(r"The program prints:\n\n```text\n(.*?)```\n\n## How", doc, re.DOTALL)
if not out or out.group(1) != open(sys.argv[1]).read():
    sys.exit("go/README.md: the output block differs from the output of the example")
print("go example: output and code match go/README.md")
EOF
step "Java: package"
echo "== Java package com.ricemath.blackhole: javac -Xlint:all -Werror, javadoc doclint, test programs, README example"
nice -n 10 sh tools/java_test.sh
step "Ada: crate"
echo "== Ada crate ricemath_blackhole: build with warnings as errors, AUnit tests"
nice -n 10 sh ada/gate.sh
step "Ada: README example"
echo "== Ada README: build and run the example of ada/README.md, compare with its output block"
nice -n 10 sh ada/gate.sh example
step "cargo doc and build without default features"
nice -n 10 cargo build --offline --locked -j 2 --no-default-features
RUSTDOCFLAGS="-D warnings" nice -n 10 cargo doc --offline --locked -j 2 --no-deps --workspace
step "Kotlin package tests"
if [ -f kotlin/gate.sh ]; then bash kotlin/gate.sh; else echo "Kotlin: no kotlin/gate.sh, the package is in preparation"; fi
step "PHP package tests"
if [ -f php/gate.sh ]; then bash php/gate.sh; else echo "PHP: no php/gate.sh, the package is in preparation"; fi
step "Swift package tests"
if [ -f swift/gate.sh ]; then bash swift/gate.sh; else echo "Swift: no swift/gate.sh, the package is in preparation"; fi
step "Visual Basic package tests"
if [ -f vb/gate.sh ]; then bash vb/gate.sh; else echo "Visual Basic: no vb/gate.sh, the package is in preparation"; fi
# A step of a task is a file of its own: tools/gate.d/NN-WRITER.sh, in the order of the numbers. It runs in a shell of its own.
for part in tools/gate.d/[0-9][0-9]-*.sh; do
    [ -f "$part" ] || continue
    (. "./$part")
done
step "Made files: pages"
python3 -I tools/check_pages.py --self-test
python3 -I tools/check_pages.py
printf '\nGATE GREEN\n'
