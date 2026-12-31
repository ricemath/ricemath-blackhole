# Language gap lists

No public numerical signature or numerical accuracy changed. Language functions are outside this task.
The migration compared the complete sets of (language, function) pairs before deleting the old file:
1,025 pairs were equal, distributed over 12 language files.

`tests/language_parity.rs` runs the checker in temporary trees. It covers separate lists, removal of
implemented functions, unchanged bytes and modification times for other languages, no additions,
invalid filenames, legacy-file rejection, and a real Git merge of independent language completions.
The existing checker self-test and repository coverage check also run from this Rust target.

The full project gate is reserved for the merge tests by the run instructions.
