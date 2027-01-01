I will inspect the repository rules and the existing Python number forms implementation.
I will fix the reported lint findings in the generator and shared dispatch code, then regenerate outputs.
I will run focused Python checks and the required available lint checks without running the whole gate.
Fixed generator import ordering and redundant numeric type unions; merged the shared ratio dispatch condition. Focused lint and Python checks are next.
Number forms: 7 tests passed, including indexed coverage and integer rejection; generator, Ruff reported-rule checks, lint standard, language parity and fmt passed. Running plain fixtures, assistant checks, type verification and clippy.
Ruff baseline on tools/tests passed; Python reported rules SIM102, I001 and PYI041 all pass. The initial mw-test Python selection collected zero tests, so Python unittest discovery ran the focused file directly and passed.
