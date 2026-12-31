This attempt addresses the four unused XML callback attributes reported by the author post-check.
I will simplify the Java POM checker without changing its version validation behavior.
I will run the focused Rust and Java checks plus the applicable linters; the full gate remains for merge testing.
The Java distribution is already implemented. Replaced four Expat callback assignments with tree parsing, retaining DTD and dependency rejection; focused checks follow.
Ruff and Vulture pass after simplifying the checker with XMLPullParser. Bundled jar replay, loader, errors, coverage, settings, uncertainty and page checks pass. Default mw-test used an unsupported Cargo option; retrying with --full.
