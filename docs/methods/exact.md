# Methods of the module `exact`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## fraction

What it calculates: The f64 nearest to num/den.
Equation: num / den.
Steps in the code: Returns None when den is below 1 or when num or den is above 2^53 in size; else converts both to f64 (exact) and divides once (correctly rounded).
Range and errors: None for a refused fraction.
Source or derivation: The two conversions are exact below 2^53 and one division is correctly rounded (IEEE 754 rule).
