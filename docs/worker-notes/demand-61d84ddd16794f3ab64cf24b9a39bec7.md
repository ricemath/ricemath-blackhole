This attempt addresses the two reported Python number-form test bloat findings.
Read the repository rules and number-form test before making a scoped refactor.
Keep existing coverage and dispatch assertions while reducing test complexity.
Run focused Python tests and relevant lint checks; the session prohibits the whole gate.
Split indexed-example dispatch, result assertions and C-export assertions into small helpers; added a direct unittest runner referencing NumberForms. mw-test routed the Python file to Cargo and collected zero tests, so the actual Python test is now running directly. Fixed the one new Ruff annotation finding.
