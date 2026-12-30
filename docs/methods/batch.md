# Methods of the module `batch`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## batch_kernel

What it calculates: The name of the kernel of the batch calls.
Equation: (no equation)
Steps in the code: Returns scalar, avx2 or neon according to the build and the processor.
Range and errors: No error.
Source or derivation: The behaviour of the code; no source applies.

## force_scalar_kernel

What it calculates: Forces the scalar kernel for tests (feature simd).
Equation: (no equation)
Steps in the code: Sets or releases a flag in the simd module; both kernels give the same bits.
Range and errors: No error.
Source or derivation: The behaviour of the code; no source applies.
