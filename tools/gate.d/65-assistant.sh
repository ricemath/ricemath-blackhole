# Assistant descriptions, executable examples and the MCP word search.
step "Assistant catalog: checker self-test, examples and questions"
PYTHONPATH=python PYRMATHBLACKHOLE_LIB="${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so" \
    python3 tools/check_assistant.py pyrmathblackhole --self-test
PYTHONPATH=python PYRMATHBLACKHOLE_LIB="${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so" \
    python3 tools/check_assistant.py pyrmathblackhole
