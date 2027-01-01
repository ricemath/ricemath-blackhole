Continue C number forms implementation; preserve existing APIs and task scope.
Inspect retained Java, PHP and Swift coverage failures before changing code.
Run focused checks through mw-test; full gate reserved for merge tests.
Confirmed Swift regression test counts deferred forms while its positive coverage test filters them; PHP and Java fixes already appear present.
Updated Swift coverage helper and added orphan-form regression; Java coverage test and PHP name coverage pass.
C coverage, boundary tests and 225 generated examples pass; PHP page example passes after building the C library.
Swift CoverageTests passes all four tests; all 17 selected generators, formatting, Clippy, lint-table check and Ruff pass.
