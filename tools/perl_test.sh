#!/bin/sh
# Checks and tests the Perl package perl/: perltidy, perlcritic, a build with Makefile.PL, and `prove`.
# The debug C library must be built (cargo build -p ricemath-blackhole-capi). A missing tool is an error.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
PATH="$HOME/perl5/bin:$PATH"
PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}"
export PATH PERL5LIB
for tool in perl prove perlcritic perltidy make; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "gate: missing tool: $tool" >&2
        exit 1
    fi
done
if ! perl -MFFI::Platypus -e 'exit(FFI::Platypus->VERSION >= 2.00 ? 0 : 1)' 2>/dev/null; then
    echo "gate: missing Perl module: FFI::Platypus 2.00 or later" >&2
    exit 1
fi
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cp -R perl "$WORK/perl"
# perltidy: each hand-written file must equal its tidy form (the generated file is not tidied).
for f in $(cd perl && ls lib/Math/RiceMath/Blackhole.pm lib/Math/RiceMath/Blackhole/*.pm t/*.t t/lib/*.pm Makefile.PL \
    | grep -v '/Functions.pm$'); do
    perltidy -pro=perl/.perltidyrc "perl/$f" -st | cmp -s - "perl/$f" || {
        echo "gate: perltidy would change perl/$f" >&2
        exit 1
    }
done
(cd perl && perlcritic --profile .perlcriticrc --quiet lib t Makefile.PL)
export PERLRMATHBLACKHOLE_LIB="${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.so"
export RMB_REPO_ROOT="$ROOT"
unset RICEMATH_CONFIG
(cd "$WORK/perl" && perl Makefile.PL >/dev/null && make >/dev/null && make test)
echo "perl package: build and prove passed"
