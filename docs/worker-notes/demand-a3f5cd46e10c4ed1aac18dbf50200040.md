I will inspect the Go wrapper generators and existing coverage before changing the 36 requested names.
I will preserve the C and Rust APIs and use the repository replay data for verification.
I will regenerate owned outputs, shorten only the proven Go gap list, and run focused tests.
The full gate is reserved for merge testing by the run instructions.
- 2026-12-31T21:31:26Z launcher: no commit for 66 s; 97 s elapsed. Files changed so far: docs/worker-notes/demand-a3f5cd46e10c4ed1aac18dbf50200040.md.
Inspection found all 29 scalar/settings/mode forms and seven batch reasons already in Go; adding shared mappings and a failing Rust regression before updating coverage.
The Rust regression failed on the absent shared mapping as expected. Added 29 verified mappings, copied seven existing README batch reasons, and extended the existing QNM replay to exercise its measured form.
The shared checker and mapping regression pass. The generated Go wrappers remain current; checking existing Go replay and coverage through the focused Rust integration test.
Focused mapping, scalar/mode replay, and Go header coverage tests passed (2 Rust tests; 15 seconds including Go compilation). Confirmed exactly 36 Go gaps removed and no new gap lines; checker self-test, generator freshness, lint-policy and parts checks pass. Comparing warning values structurally avoids pointer identity in the QNM replay.
Finished: the final focused run passes both Rust tests including Go replay and header coverage. All 36 requested entries are resolved; no Rust/C API or generated wrapper changes. The whole gate remains for merge testing as instructed.
