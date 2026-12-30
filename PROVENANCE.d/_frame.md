# Provenance

Every citation needs a source, locator and read value (`direct`, `via` or `none`).
Write `missing` for a locator that was not read. Before a task uses a source, it adds a row here
(title, address, date, sha256 of the fetched file, terms, what is used).

## Which documents are in this repository

Only documents whose licence permits republication are in `docs/sources/` (at present no paper).
The other arXiv papers were read and are cited here with their address and sha256; their files are not in this repository,
because the arXiv non-exclusive licence (or a licence with more limits) does not permit it. Text below that says that a
document "is in `docs/sources/`" tells where the file was when the task read it.

## Constants of the first version (`spec/constants.tsv`)

Used from each source: numbers and the names of quantities, with a citation. No text is copied.
The planner read these documents on 2026-12-24. The first task reads them again and adds the sha256 values.

| Source | Address | What is used |
|---|---|---|
| CODATA 2022 adjustment (Mohr, Newell, Taylor, Tiesinga 2024) | https://arxiv.org/abs/2409.03787 | G, c, h, k, e, Stefan-Boltzmann constant, proton, electron and atomic mass constants, Thomson cross section (Tables XXXII, XXXIII) |
| IAU 2015 Resolution B3 (Prsa et al. 2016) | https://arxiv.org/abs/1605.09788 | nominal solar mass parameter, luminosity and radius (Table 1); parsec (Section 5) |
| IAU 2015 Resolution B3, text (Mamajek et al. 2015) | https://arxiv.org/abs/1510.07674 | astronomical unit (Endnote 4); mass in kilograms from the mass parameter (Recommendations 4 and 5) |
| IAU 2015 Resolution B2 (Mamajek et al. 2015) | https://arxiv.org/abs/1510.06262 | zero point luminosity of the bolometric magnitude scale (Eq. 1) |
| Rots et al. 2015, time coordinates in FITS | https://arxiv.org/abs/1409.7583 | Julian year of 365.25 days of 86400 s |
<!-- parts -->

### Fetch state of the five documents (task BLACKHOLE-SETTINGS-AND-CONFIG-TEXT-RS)

The run of this task was offline. The documents are not yet in `docs/sources/`; the sha256, date and terms
columns stay `missing` until the input service gives them. The constants in the code are the lines of
`spec/constants.tsv` and carry `read: none`.

| Document | Address | Date | sha256 | Terms | Used |
|---|---|---|---|---|---|
| arXiv:2409.03787 | https://arxiv.org/pdf/2409.03787 | missing | missing | missing | Tables XXXII, XXXIII |
| arXiv:1605.09788 | https://arxiv.org/pdf/1605.09788 | missing | missing | missing | Table 1, Section 5 |
| arXiv:1510.06262 | https://arxiv.org/pdf/1510.06262 | missing | missing | missing | Eq. 1 |
| arXiv:1510.07674 | https://arxiv.org/pdf/1510.07674 | missing | missing | missing | Endnote 4 |
| arXiv:1409.7583 | https://arxiv.org/pdf/1409.7583 | missing | missing | missing | list of the time units |

## Planner records (`spec/calibrations/*.md`)

The records name their sources. A record is not a value of the library until a task reads its source again,
see `spec/calibrations/README.md`.

## Documents of task BLACKHOLE-ACCRETION-FLOWS-RS

The run was offline. The documents are not yet in `docs/sources/`; the date, sha256 and terms stay `missing` until
the input service gives them. Each is an arXiv e-print (the arXiv non-exclusive licence or a more open one): it may
be read and cited, not republished. The code uses these documents only through the planner records
(`read: none`, `locator: missing`); the derived functions come from the definitions of the functions.

| Document | Address | Date | sha256 | Terms | Used |
|---|---|---|---|---|---|
| Montesinos Armijo 2012, Review: Accretion disk theory, arXiv:1203.6851 | https://arxiv.org/pdf/1203.6851 | missing | missing | arXiv licence (to check) | record eddington_pure_h: name of the Eddington luminosity form |
| Yuan and Narayan, Hot accretion flows around black holes, Annu. Rev. A&A 51, arXiv:1401.0586 | https://arxiv.org/pdf/1401.0586 | missing | missing | arXiv licence (to check) | records yn14_mdot_edd, eddington_kappa: efficiency in the Eddington rate |
| Edgar 2004, review, arXiv:astro-ph/0406166 | https://arxiv.org/pdf/astro-ph/0406166 | missing | missing | arXiv licence (to check) | records edgar04_bondi_radius, edgar04_bhl_interpolation: forms and factors |

## Documents of task BLACKHOLE-WINDS-AND-SUBGRID-RS

The run was offline. The documents are not yet in `docs/sources/`; the date, sha256 and terms stay `missing` until
the input service gives them. Each is an arXiv e-print: it may be read and cited, not republished. The code uses
these documents only through the planner records (`read: none`, `locator: missing`).

| Document | Address | Date | sha256 | Terms | Used |
|---|---|---|---|---|---|
| Booth and Schaye 2009 | https://arxiv.org/pdf/0904.2572 | 2026-12-24 | f2766f44f56ec8594b0015664190ad79f26a036ffe083224d71142bedd059f79 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | records bs09_boost, bs09_feedback, bs09_accretion |
| Dubois et al. 2012 | https://arxiv.org/pdf/1108.0110 | 2026-12-24 | 3965f8a9d1f2e5abb0bc695b36960aa674020eedebfb860eaf196b334dc7ec44 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | record dubois12_boost |
| Springel, Di Matteo and Hernquist 2005 | https://arxiv.org/pdf/astro-ph/0411108 | 2026-12-24 | bc1809f335abe2455395a18b3289897ad38e0be44a630df5c15bc462c4402666 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | record sdh05_feedback |
| King and Pounds 2015 | https://arxiv.org/pdf/1503.05206 | 2026-12-24 | 83a82f731132e657d0b523b426aa40cf1ea887d0ac671f24bdf58922568ba2e2 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | records kp15_momentum_shell, kp15_outflow_velocity |
| Zubovas and King 2012 | https://arxiv.org/pdf/1201.0866 | 2026-12-24 | a94fa654024ac38de24016012784007abf6d369df3e519f321f2a8897f12c6e1 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | record zk12_energy_shell_speed |
| Schaye et al. 2015 | https://arxiv.org/pdf/1407.7040 | 2026-12-24 | 034de9072711b90ebf6602fb84fd1fb21dc4fc2d089be2d542b8ce0682121346 | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | records eagle_accretion, eagle_parameters |
| https://arxiv.org/pdf/0904.2572 | 2026-12-25 | f2766f44f56ec8594b0015664190ad79f26a036ffe083224d71142bedd059f79 | not in this repository |
| https://arxiv.org/pdf/1108.0110 | 2026-12-25 | 3965f8a9d1f2e5abb0bc695b36960aa674020eedebfb860eaf196b334dc7ec44 | not in this repository |
| https://arxiv.org/pdf/astro-ph/0411108 | 2026-12-25 | bc1809f335abe2455395a18b3289897ad38e0be44a630df5c15bc462c4402666 | not in this repository |
| https://arxiv.org/pdf/1503.05206 | 2026-12-25 | 83a82f731132e657d0b523b426aa40cf1ea887d0ac671f24bdf58922568ba2e2 | not in this repository |
| https://arxiv.org/pdf/1201.0866 | 2026-12-25 | a94fa654024ac38de24016012784007abf6d369df3e519f321f2a8897f12c6e1 | not in this repository |
| https://arxiv.org/pdf/1407.7040 | 2026-12-25 | 034de9072711b90ebf6602fb84fd1fb21dc4fc2d089be2d542b8ce0682121346 | not in this repository |
| https://arxiv.org/pdf/1410.7772 | 2026-12-25 | 61d3269814f416cb017c4665591c382ee4da3eca2ab59511b4c770b2be35485f | not in this repository |
| https://arxiv.org/pdf/2104.14580 | 2026-12-25 | 0bedf8fb35afb7b53e3f893dc5c49e3865a90a795881e8850320507d19196627 | not in this repository |
| https://arxiv.org/pdf/1210.3374 | 2026-12-25 | 0c61da985f3556561201848509ba7efb26d226213c258290fbe7f3e0487f74c0 | not in this repository |
| https://arxiv.org/pdf/0810.1288 | 2026-12-25 | 26a80cd4e22c408443a35e8444fbf7ebbf8d86d557585b6d839403815303a517 | not in this repository |

## Tidal disruption scalings (BLACKHOLE-TIDAL-DISRUPTION-RS)

The four documents are in `docs/sources/`. Each is an arXiv e-print (the first page carries the arXiv identifier and
date; no licence text is printed on it, so the terms are those of the task text). The code uses them only through the
planner records of `spec/calibrations/orbits_tde_binaries.md` (`read: none`, `locator: missing`).

| Document | Address | Date | sha256 | Terms | Used |
|---|---|---|---|---|---|
| Stone and Metzger 2016, MNRAS | https://arxiv.org/pdf/1410.7772 | 2026-12-25 | 61d3269814f416cb017c4665591c382ee4da3eca2ab59511b4c770b2be35485f | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | records stone_metzger16_tidal_radius, _hills_mass, _energy_spread, _fallback_time, _eddington_duration, _peak_fallback_eddington |
| Gezari 2021, ARA&A | https://arxiv.org/pdf/2104.14580 | 2026-12-25 | 0bedf8fb35afb7b53e3f893dc5c49e3865a90a795881e8850320507d19196627 | same | record gezari21_tidal_radius_eta |
| Stone, Sari and Loeb 2013, MNRAS | https://arxiv.org/pdf/1210.3374 | 2026-12-25 | 0c61da985f3556561201848509ba7efb26d226213c258290fbe7f3e0487f74c0 | same | record stone13_energy_spread_frozen_tidal |
| Lodato, King and Pringle 2009, MNRAS | https://arxiv.org/pdf/0810.1288 | 2026-12-25 | 26a80cd4e22c408443a35e8444fbf7ebbf8d86d557585b6d839403815303a517 | same | record lodato09_fallback_rate |

## Merger remnants and ringdown (BLACKHOLE-MERGER-REMNANTS-AND-RINGDOWN-RS)

ArXiv e-prints, read and cite only; files kept out of the package. Barausse and Rezzolla 2009, Barausse, Morozova and Rezzolla 2012, Gerosa and Kesden 2016, Berti, Cardoso and Will 2006.

| Address | Date | sha256 | File |
|---|---|---|---|
| https://arxiv.org/pdf/0904.2577 | 2026-12-25 | 21c392510d805cdf093d98d173494a87e9db9fee4c267d09d5f7078f8ac84b95 | not in this repository |
| https://arxiv.org/pdf/1206.3803 | 2026-12-25 | f4bc0155658529f791dccdbb2225dc574703d5aa03270c5df0af7fea9d15cc14 | not in this repository |
| https://arxiv.org/pdf/1605.01067 | 2026-12-25 | 059483e2cff111de42877863b8fc898ff8d700325ef284a9ad2312f6932f05ed | not in this repository |
| https://arxiv.org/pdf/gr-qc/0512160 | 2026-12-25 | 5fe24e98616fee024a1e4e577129ff655480f733f451a7c06cc9c1213352e525 | not in this repository |

## Binaries and gravitational waves (BLACKHOLE-BINARIES-AND-GRAVITATIONAL-WAVES-RS)

The document is in `docs/sources/`. It is an arXiv e-print (the first page carries the arXiv identifier and date; no
licence text is printed on it, so the terms are those of the task text). Eq. 5 was read again in the document and
equals the planner record `mandel21_merger_time_fit`. Eq. 1 is used only by the test generator `tools/oracle/binary.py`
to compare the fit. The functions a, b, d to h are derived from their definitions (`read: none`, `locator: missing`).

| Document | Address | Date | sha256 | Terms | Used |
|---|---|---|---|---|---|
| Mandel 2021, RNAAS (v3) | https://arxiv.org/pdf/2110.09254 | 2026-12-25 | b343192dc6c2e9db6247994ed02194097c7d55be1a5758e08ab40ce20520106e | arXiv e-print, arXiv non-exclusive licence or more open (task text); read and cite only, no republication; file kept out of the package | record mandel21_merger_time_fit (Eq. 5, read: direct); Eqs. 1 and 2 for tests |
