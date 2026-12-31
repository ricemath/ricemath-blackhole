step "Language functions against the C header"
python3 -I tools/check_language_functions.py --self-test
python3 -I tools/check_language_functions.py
python3 -I tools/check_language_functions.py --exports "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so"
