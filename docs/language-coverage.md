# Language coverage

Each language folder of this library should offer the same functions as the C header
`capi/include/ricemath_blackhole.h`. A language may use another spelling (for example
`BondiRadius` in Go or `Accretion_Bondi_Radius` in Ada). Some functions are not written
in every language yet. They are in `tools/language_gaps/LANGUAGE.txt`, one function per line,
sorted. Each list only becomes shorter; a language with no gaps has no file.
A function that a language can never have is in the table below with the technical reason.
`tools/check_language_functions.py` checks all of this in the gate.

`tools/language_gaps/LANGUAGE.txt`: change only the file of your language, with
`python3 -I tools/check_language_functions.py --write`.
After a merge conflict in `tools/language_gaps.txt` or in this folder: take the version of the base
(when the base does not have the file, `git rm` it), then run the same command.
Never join both sides: this brings back lines of finished functions.
The command only takes lines away that the sources prove.

| language | function | reason |
| --- | --- | --- |
| ada | batch_gw_frequency_hz_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_horizon_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_isco_efficiency | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_isco_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_orbital_frequency_hz_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_photon_orbit_radius_rg | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | batch_strain_amplitude_face_on_with | a C entry point for arrays and lengths; an Ada program loops over the plain function |
| ada | settings_info | Settings_Describe gives all descriptions in one array, so an index call is not needed |
| ada | settings_info_count | Settings_Describe gives all descriptions in one array, so a count call is not needed |
| ada | settings_set_fraction | Settings_Apply_Yaml accepts a fraction as text (a/b), so Ada needs no second call for it |
