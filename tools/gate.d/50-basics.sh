# Basics of the repository, the parts list and the pkg-config file of the C archive.
step "Basics: files, versions, links, workflows"
python3 -I tools/check_basics.py --self-test
python3 -I tools/check_basics.py
step "Parts list and pkg-config file of the C library"
nice -n 10 cargo build --offline --locked -j 2 -p ricemath-blackhole-capi
BASICS_DIR="$(mktemp -d)"
trap 'rm -rf "$BASICS_DIR"' EXIT
python3 -I tools/make_sbom.py ricemath-blackhole-capi "$BASICS_DIR/capi.cdx.json"
python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); assert d["bomFormat"]=="CycloneDX" and d["metadata"]["component"]["name"]=="ricemath-blackhole-capi"' "$BASICS_DIR/capi.cdx.json"
mkdir -p "$BASICS_DIR/pkg/include" "$BASICS_DIR/pkg/lib"
cp capi/include/*.h "$BASICS_DIR/pkg/include/"
cp "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so" "$BASICS_DIR/pkg/lib/"
python3 -I tools/c_pkg_config.py "$BASICS_DIR/pkg" ricemath_blackhole_capi
export PKG_CONFIG_PATH="$BASICS_DIR/pkg/lib/pkgconfig"
"${CC_BIN:-cc}" -std=c99 -Wall -Wextra -Werror -pedantic capi/examples/batch.c \
    $(pkg-config --cflags --libs ricemath_blackhole_capi) -Wl,-rpath,"$BASICS_DIR/pkg/lib" -o "$BASICS_DIR/example"
"$BASICS_DIR/example" >/dev/null
