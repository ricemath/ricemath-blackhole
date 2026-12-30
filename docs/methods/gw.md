# Methods of the module `gw`

Each section tells what the function calculates, the equation, the steps the code takes, the range and errors, and the source or derivation. Functions with the forms `_with`, `_u`, `_propagate` or `_batch` give the same value as the plain function and have no section of their own. Generated register: `docs/bibliography/functions.toml`.

## gw_frequency_hz

What it calculates: The observed frequency of the second harmonic of a circular orbit.
Equation: f = 2 / (P (1 + z)).
Steps in the code: Checks that the period is above 0 and the redshift is 0 or larger; evaluates the quotient; converts years to seconds.
Range and errors: period above 0, z at least 0. Errors: OutOfRange; NotFinite.
Source or derivation: The factor 2 is the second harmonic of the quadrupole radiation; the factor 1 / (1 + z) is the cosmological redshift of a frequency. Both are used as definitions here.

## strain_amplitude_face_on

What it calculates: The strain amplitude of a face-on circular binary.
Equation: h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D).
Steps in the code: Checks the three arguments; evaluates the powers; converts megaparsec to metres.
Range and errors: each argument above 0. Errors: OutOfRange; NotFinite.
Source or derivation: Derivation. Starting equation: the quadrupole formula h_ij = (2 G / (c^4 D)) d^2 I_ij / dt^2, I_ij the mass quadrupole of the orbit (trace part has no effect on the transverse traceless wave). Circular orbit of reduced mass mu, separation a and orbital angular frequency W in the plane x-y: the relative position is a (cos W t, sin W t), so I_xx = mu a^2 cos^2(W t) = (mu a^2/2)(1 + cos 2 W t), I_yy = (mu a^2/2)(1 - cos 2 W t), I_xy = (mu a^2/2) sin 2 W t. Two derivatives in time give d^2 I_xx/dt^2 = -2 mu a^2 W^2 cos 2 W t, d^2 I_yy/dt^2 = +2 mu a^2 W^2 cos 2 W t and d^2 I_xy/dt^2 = -2 mu a^2 W^2 sin 2 W t. Seen along the axis z (face-on), h_+ = (h_xx - h_yy)/2 and h_x = h_xy, so both polarisations have the amplitude h0 = (2 G / (c^4 D)) 2 mu a^2 W^2 = 4 G mu a^2 W^2 / (c^4 D). Kepler: W^2 a^3 = G M, so a^2 W^2 = (G M)^(2/3) W^(2/3). With mu M^(2/3) = Mc^(5/3) (the definition of the chirp mass Mc = (m1 m2)^(3/5)/M^(1/5)) the product G mu (G M)^(2/3) = (G Mc)^(5/3). The wave has twice the orbit frequency, so W = pi f for the wave frequency f. Thus h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D), the form of the code (D in metres from megaparsec). The test strain_face_on_follows_from_the_quadrupole in tests/citation_values.rs forms the second time derivative by central differences for two equal masses and compares with the function.

## background_characteristic_strain

What it calculates: The characteristic strain of a background as a power law.
Equation: h_c = A (f / f_ref)^alpha.
Steps in the code: Checks the arguments; evaluates the power with libm.
Range and errors: frequency, amplitude and reference frequency above 0; alpha any finite number. Errors: OutOfRange; NotFinite.
Source or derivation: This is the definition of the power-law form; the value alpha = -2/3 is not used by the code.

## hellings_downs

What it calculates: The Hellings-Downs correlation of two different pulsars.
Equation: Gamma = 1/2 - x/4 + (3/2) x ln x, x = sin^2(angle/2).
Steps in the code: Checks 0 <= angle <= pi; computes x from the sine; the term x ln x is 0 at x = 0.
Range and errors: angle from 0 to pi. Errors: OutOfRange; NotFinite.
Source or derivation: romano2024, Eq. (48), p. 18 of the arXiv PDF: mu(g) = 1/3 - (1/6) (1 - cos g)/2 + ((1 - cos g)/2) ln((1 - cos g)/2). The code is 3/2 times this curve, so that the value is 1/2 at zero angle for two different pulsars: 3/2 mu = 1/2 - x/4 + (3/2) x ln x with x = (1 - cos g)/2 = sin^2(g/2). The factor 3/2 is a choice of normalisation. The test hellings_downs_is_three_halves_of_the_printed_curve in tests/citation_values.rs compares the two forms.
