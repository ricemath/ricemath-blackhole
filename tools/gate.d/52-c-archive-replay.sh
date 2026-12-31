# Replay the same fixture inputs through the C shared library before release packaging.
step "C archive: shared-library fixture replay"
python3 -I tools/c_archive_replay.py "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so" "${CARGO_TARGET_DIR:-target}/debug/libricemath_blackhole_capi.so"
