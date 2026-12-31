# Assistant descriptions and search words

The Python package now includes `assistant.json`, a byte-for-byte copy of
`docs/assistant/functions.json`. Its 65 entries cover the 62 mathematical functions
in the nine public modules and the three package helpers. Function names are
qualified exactly as users call them, for example `kerr.isco_radius_rg`.
No Rust or Python public signatures were added or changed.

The catalog gives user quantities, alternative names (including the Excel add-in
worksheet names), units, argument meanings, forms, and bibliography keys. Derived
formulas use `derivation`; package helpers use `definition`. Python implements
uncertain calls through the plain function with measured arguments, so no separate
`_u` function is invented. Existing batch names are recorded as forms.
The README has no function notice to repeat.

`tools/oracle/assistant.py` reads literal example inputs from the generated Python
docstrings, which come from the specifications and oracle reference files. It does
not type numerical fixture values. Then, from the repository root, run:

```sh
PYTHONPATH=python python3 tools/oracle/assistant.py
PYTHONPATH=python python3 tools/check_assistant.py pyrmathblackhole --write
```

Both commands use the built C library, found by the package or named with
`PYRMATHBLACKHOLE_LIB`. The checker writes numerical results by executing the
package. The empty `py.typed` file is used as an empty dotenv input for the
`load_env_file` example; that call returns the default settings. Settings results
are objects of the fields returned by `describe(as_dict=True)`. This keeps their
values, units, citations and provenance rather than an object memory address.

All 62 numeric results were compared with the rounded documented examples:
absolute tolerance 1e-12 or relative tolerance 6e-6, matching their printed precision.
The checker replays the stored full precision results with relative tolerance
1e-12. All 49 plain-language questions find their named function among the first
three results. The search algorithm and weights are those supplied in the task.
Metadata and structured outputs are serialized as compact JSON to stay within the
task's added-line limit.

Validation includes the checker's missing-function, wrong-result and failed-search
self-tests; the Rust catalog packaging test; and the existing wheel contract test,
which opens the installed resource with `importlib.resources.files` and compares
its bytes with the documentation catalog. The gate runs the checker in self-test
and ordinary modes with the same C library as the Python package tests.

This task adds descriptions and search coverage. It does not add numerical
methods, new calibration coefficients, fuzzy semantic search or an MCP server.
