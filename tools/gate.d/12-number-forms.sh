step "Number forms: f64, f32, uncertain, ratio and integer"
python3 -I tools/gen_number_forms.py --check --complete
python3 -I tools/gen_capi.py --check
python3 -I tools/gen_pywrap.py --check
python3 -I tools/oracle/wasm_number_forms.py --check
