This attempt addresses the four unused XML callback attributes reported by the author post-check.
I will simplify the Java POM checker without changing its version validation behavior.
I will run the focused Rust and Java checks plus the applicable linters; the full gate remains for merge testing.
The Java distribution is already implemented. Replaced four Expat callback assignments with tree parsing, retaining DTD and dependency rejection; focused checks follow.
Ruff and Vulture pass after simplifying the checker with XMLPullParser. Bundled jar replay, loader, errors, coverage, settings, uncertainty and page checks pass. Default mw-test used an unsupported Cargo option; retrying with --full.
All three focused Rust Java-jar tests pass, including stale POM rejection. Additional POM variants pass: dependencies, DTD, wrong coordinates, and namespace-free metadata. Cargo fmt passes. Ruff format requires the repository config; the default width differed.
Finished the callback cleanup: Ruff check/format, Vulture, Cargo fmt, bundled jar checks, and focused Rust tests pass. No full gate was run, as required; merge tests must establish GATE GREEN.
