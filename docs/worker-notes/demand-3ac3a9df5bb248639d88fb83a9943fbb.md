I will describe the Python public functions from the repository documentation and specifications.
I will add the supplied assistant checker, generated example results, search questions, and package-resource coverage.
I will keep changes within the assistant documentation, Python packaging, tests, and task-owned gate/changelog parts.
I will run focused checks and the configured project gate, recording any concrete blocker.
Added the installed-wheel resource assertion first; next I will verify its expected failure and generate the catalog from documented function signatures.
The wheel resource test failed as expected because assistant.json is absent. Added Rust packaging coverage and 49 natural-language questions across all groups.
