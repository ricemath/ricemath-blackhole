# Bibliography and methods register

This folder says where the method of each public function comes from and how the function works inside.
A gap stays visible until it is closed. `tools/bibliography.py` reads these files and the public functions of `src/`.

## Files

- `works.toml`: one table for each work, named by first author and year (`[brent1973]`). Keys: `kind` (paper, book, standard, report, dataset, web, code), `authors` (list), `title`, `year`, and when they exist `container`, `volume`, `issue`, `pages`, `publisher`, `edition`, `doi`, `url`; `checked` is where the publication data were checked with the date, or "no". The data check does not show that the work was read.
- `functions.toml`: one table for each public function, `["name"]` or `["Type::method"]`; `["Type::*"]` covers the plain accessors of a type. Keys: `kind`; `method` = `docs/methods/<module>.md#<heading>`; `refs` = list of `{work, locator, read, via, role}`; `note`.
  - `read` is `direct`, `via` (then `via` is the key of the work that was read) or `none`. `role` is formula, algorithm, constants, range or see-also.
  - `kind` is published (a correlation or standard), textbook, derived (this repository derives it), definition (a definition or simple helper), algorithm, constants, or same-as (a bulk, `_u`, `_with`, `_propagate` or typed form; `of` is the plain function; no refs).
- `docs/methods/<module>.md`: a section for each function that is not same-as: what it calculates, the equation with symbols and units, the steps that the code does, the valid range and errors, and the derivation or the source.
- `docs/missing-citations.txt`: `name<TAB>reason`, one line for each function that is not complete.
- `first-gaps.txt`: the names of the gap list at the start. It only gets shorter.

A function is complete when it is `definition` or `derived` with the definition or a full derivation in its section; or another kind with one ref that has a locator and `read` direct or via; or same-as a complete function. Fitted coefficients cannot be derived. A work that nobody read has `read: none` and `locator: "missing"`; its function stays in the gap list unless a full derivation makes it `derived` (the work is then see-also).

A spec citation of a publication (`spec/functions/*.yaml`) ends with `work: <key>`. Its `read:` word may not say more than the register.

## Commands

- `python3 -I tools/bibliography.py --write` writes `works.bib`, `docs/pages/bibliography.md`, the `# References` part of the rustdoc of each registered function, the Sources block of `docs/pages/functions.md` and the README line.
- `python3 -I tools/bibliography.py --check` fails, with the name and what to write, when: a public function has no entry and is not in the gap list; a complete function is in the gap list (or an incomplete one is not); a gap name is not in `first-gaps.txt`; a name does not exist in `src/`; a ref names no work; `via` or a heading is missing; a direct or via ref has no locator; a spec citation says more than the register; a written file differs from what `--write` gives. The tests are in `tests/bibliography.rs`, ; each test builds a small sample tree.
