# Methods of the module `config`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## Settings::apply_yaml

What it calculates: Applies the section blackhole of YAML text to the settings.
Equation: (no equation)
Steps in the code: Reads the text line by line; each `key: value` line inside the section is applied in four phases (all, set, value, standard deviation) to a copy; the settings are replaced only when every line passed.
Range and errors: Errors: ConfigError with the kind, the line and the byte range; nothing changes on error. Returns the number of lines applied.
Source or derivation: The behaviour of the code; no source applies.

## Settings::apply_env_text

What it calculates: Applies the text of a .env file.
Equation: (no equation)
Steps in the code: Reads each line; a line for this library goes to the same item function as apply_env_var.
Range and errors: Errors: ConfigError. Returns the number of lines applied.
Source or derivation: The behaviour of the code; no source applies.

## Settings::apply_env_var

What it calculates: Applies one environment variable.
Equation: (no equation)
Steps in the code: Splits the name after the library prefix at `__` into parent and child; makes an item with line 0; applies it to a copy in the four phases; replaces the settings on success. Returns false when the name is not for this library.
Range and errors: Errors: ConfigError with line 0 and the byte range in name or value.
Source or derivation: The behaviour of the code; no source applies.

## Settings::from_yaml

What it calculates: The defaults with the section blackhole of a YAML text applied.
Equation: (no equation)
Steps in the code: Starts from Settings::DEFAULT and calls apply_yaml.
Range and errors: Errors: as apply_yaml.
Source or derivation: The behaviour of the code; no source applies.

## Settings::yaml

What it calculates: The full settings as config text.
Equation: (no equation)
Steps in the code: Returns a value that writes each setting with its citation when displayed; an exact value is written as a fraction.
Range and errors: No error.
Source or derivation: The behaviour of the code; no source applies.

## Settings::fingerprint

What it calculates: A 64-bit name of a set of settings.
Equation: h = FNV-1a 64 bit of the bytes of the written text (offset 0xcbf29ce484222325, prime 0x100000001b3).
Steps in the code: Writes the yaml text into a hasher byte by byte: h = (h xor byte) times the prime, wrapping.
Range and errors: No error. It is not a security hash.
Source or derivation: The behaviour of the code; no source applies.

## ConfigErrorKind::text

What it calculates: The fixed text of an error kind.
Equation: (no equation)
Steps in the code: Returns a static string for each kind with a match.
Range and errors: No error.
Source or derivation: The behaviour of the code; no source applies.
