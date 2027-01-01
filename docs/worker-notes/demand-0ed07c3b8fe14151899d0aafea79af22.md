I will inspect the MATLAB generator and existing coverage for the eight named C exports.
I will add missing generated wrappers and language-local replay tests, preserving the C API and Rust code.
I will regenerate only the MATLAB gap list and run focused checks; the full gate is reserved for merge tests.
Confirmed seven batch exports already have array-call equivalents; settings_validate needs a new gateway command. Added the failing Rust gap regression before implementation.
The Rust regression failed on the original gap list as expected. Added seven explicit name mappings, generated settings_validate, gateway validation, and array replay/edge-case checks; the language checker now reports success with no MATLAB gaps.
Focused Octave replay caught two test assumptions: NaN errors vary by scalar function, and the binary oracle file contains GW-module functions. Correcting the explicit GW name mapping before rerunning; generator and checker self-tests pass.
All seven array replays and their shape, broadcasting, settings and element-error checks pass. The settings error test needs the C validator's documented status for an invalid opaque block; checking that status before completing validation.
The validator correctly returns OutOfRange for an all-zero settings block and BadArgument for malformed MATLAB objects. Updated those assertions; Rust gap/mapping regression, generator check, language checker, lint standard and formatting checks pass.
