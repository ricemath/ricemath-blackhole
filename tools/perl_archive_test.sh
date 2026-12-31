#!/bin/sh
# Build the generated distribution, then test the archive outside the repository.
set -eu
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
WORK="$(mktemp -d)"
# Remove only this temporary distribution workspace on exit.
trap 'perl -MFile::Path=remove_tree -e '\''remove_tree($ARGV[0])'\'' "$WORK"' EXIT
python3 -I tools/gen_perl.py
cp -R perl "$WORK/perl"
LIBRARY="${PERLRMATHBLACKHOLE_LIB:-${CARGO_TARGET_DIR:-$ROOT/target}/debug/libricemath_blackhole_capi.so}"
case "$LIBRARY" in
    /*) ;;
    *) LIBRARY="$ROOT/$LIBRARY" ;;
esac
export PERLRMATHBLACKHOLE_LIB="$LIBRARY"
export PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}"
unset RMB_REPO_ROOT RICEMATH_CONFIG
(
    cd "$WORK/perl"
    perl Makefile.PL
    make distcheck
    make dist
)
mkdir "$WORK/unpacked"
tar -xzf "$WORK"/perl/Math-RiceMath-Blackhole-*.tar.gz -C "$WORK/unpacked"
(
    cd "$WORK"/unpacked/Math-RiceMath-Blackhole-*
    perl Makefile.PL
    make test
)
echo 'CPAN archive: unpacked distribution tests passed outside the repository'
