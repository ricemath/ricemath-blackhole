Fix the reported POM checker type errors without changing the task scope.
Inspect repository rules and the checker, then make the smallest typed fix.
Run focused Java packaging tests and relevant Python linters; leave the full gate to merge tests.
Reproduced all eight Pyright errors. Replaced pull-event unpacking with XMLParser.close() to obtain the typed root directly; validation rules stay unchanged.
