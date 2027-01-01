# Plain words for function pages, part 1

The first page adds the requested explanations for 48 functions and groups. A companion page
adds explanations for 171 public number forms required by the coverage check. Each text has
at most 45 words. There are no new library signatures or numerical calculations, so measured
numerical accuracy does not apply.

The supplied checker is unchanged apart from enabling coverage of every public function.
It checks 298 function pages, tests its own missing, empty, copied and repeated text cases,
and leaves the 48 names of the second part in its deferred list. A gate part runs the check.
The existing function index is unchanged.

Rust tests in `tests/plain_words.rs` check the requested headings, sentence and word limits,
distinct explanations, checker results, deferred names and the gate part. The full project
gate is left to merge validation.
