I will inspect the MATLAB generator and existing coverage for the eight named C exports.
I will add missing generated wrappers and language-local replay tests, preserving the C API and Rust code.
I will regenerate only the MATLAB gap list and run focused checks; the full gate is reserved for merge tests.
Confirmed seven batch exports already have array-call equivalents; settings_validate needs a new gateway command. Added the failing Rust gap regression before implementation.
