I will check the repository guidance and the reported MATLAB generator lint finding.
I will preserve the existing task implementation and make the smallest correction needed.
I will run focused lint and generator checks; the launcher owns commits and the whole gate.
Changed the render_validate docstring to imperative mood; generated MATLAB output is unchanged.
Generator consistency and language coverage checks passed. The first mw-test invocation used unsupported generator arguments; the focused Rust test invocation corrects that.
Repository Ruff checks passed with the existing baseline configuration; MATLAB generator check and all-language coverage check passed. Whole gate remains assigned to merge tests.
Finished the lint correction. Focused mw-test could not run: its result service timed out, then its fallback passed unsupported --collect-only to Cargo. No whole-gate run or manual commit was attempted, as required by this run.
