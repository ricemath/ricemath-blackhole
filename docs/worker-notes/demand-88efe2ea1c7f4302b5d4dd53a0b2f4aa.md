I will inspect the existing JavaScript package, WebAssembly build and workflow checks.
I will add an installable archive with default loading and a trusted-publishing workflow.
I will verify the installed archive offline and run focused Rust and lint checks.
The full gate remains for merge testing, as required by the task.
Inspection found init(bytes), an existing explicit package file list and a build script that only returns the target artifact; default loading and npm workflow are absent. Added the initial failing Rust workflow test.
The Rust test failed because npm.yml does not exist, as expected. Implemented package metadata, optional bundled loading, generated types and the npm build script; preserving explicit init(bytes).
Added the pinned tag-only OIDC workflow and a gate part that builds, replays Rust results, packs, installs offline outside the checkout and checks default loading plus explicit byte/module/Response inputs. Focused checks are now running.
WebAssembly builds successfully. mw-test cannot drive Rust here (it adds --collect-only to cargo), so named cargo tests run directly. The format check identified formatting to apply; baseline checks also require generating the existing bibliography page before link validation.
Rust workflow checks and existing JavaScript API/name/README tests pass. The archive test exposed that dump_bits has no ISCO row, so the test now selects an existing generated Eddington luminosity result. Fixed the new Rust test's core error import without adding a lint exception.
The new npm gate step passes: 906 replay rows/cases match Rust bits and the offline installed archive passes explicit inputs, no-argument loading and its README example (about 2 seconds). Rust workflow tests and focused clippy pass with no new exceptions. Added browser fetch/HTTP-error coverage and the required expansion note.
Browser fetch and HTTP-failure tests pass; basics, pages, generated-file checks and ruff pass. Strengthened the workflow to require a push event as well as an npm tag: the model's tag condition alone permits manual dispatch on a tag. A failing Rust assertion proved the edge case before the guard was added.
