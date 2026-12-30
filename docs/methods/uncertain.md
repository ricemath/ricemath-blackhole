# Methods of the module `uncertain`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u` or `_propagate` give the same value as the plain function and have no section of their own. Register: `docs/bibliography/functions.toml`.

## linear_from_log10

What it calculates: A number given in dex as a linear value with its one-standard-deviation limits.
Equation: v_lin = 10^v; low = 10^(v - s); high = 10^(v + s); v and s in dex.
Steps in the code: Evaluates 10^v, 10^(v - s) and 10^(v + s) with libm::pow.
Range and errors: No error; the result can be infinite for a large v.
Source or derivation: The definition of the dex scale: a value in dex is the decimal logarithm of the linear value.

## log10_from_linear

What it calculates: A linear measured number as log10 with the standard deviation in dex (first order).
Equation: d = log10(x); sd_d = sd_x / (x ln 10).
Steps in the code: Checks that the value is finite and above 0; returns libm::log10 of the value and sd / (v LN_10).
Range and errors: Errors: UncertainError Plain(OutOfRange) for a value that is not finite and above 0.
Source or derivation: Derivation: log10(x) = ln(x) / ln(10). The derivative with respect to x is 1 / (x ln 10). The first-order propagation of one input is sd_d = |d log10(x)/dx| sd_x = sd_x / (x ln 10). For x above 0 the absolute value is the value itself. This is the whole step of the code.
