# Planner records: kerr accretion winds

The rules for this file are in `spec/calibrations/README.md`. A record gives what the planner read.
It is not yet a value of the library: a task reads the source again before it uses a record.

### bpt72_horizon_radius
- quantity: event horizon radius
- form: r_+ = M + (M^2 - a^2)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.6
- planner_read: page image (one reading; needs the reading of the task)

### bpt72_static_limit
- quantity: ergosphere (static limit) radius
- form: r_0 = M + (M^2 - a^2 cos^2 theta)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.7
- planner_read: page image (one reading; needs the reading of the task)

### bpt72_orbit_energy
- quantity: specific energy of circular equatorial orbit
- form: E/mu = (r^(3/2) - 2M r^(1/2) +- a M^(1/2)) / [r^(3/4) (r^(3/2) - 3M r^(1/2) +- 2a M^(1/2))^(1/2)]
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.12
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K5.

### bpt72_orbit_angular_momentum
- quantity: specific angular momentum of circular equatorial orbit
- form: L/mu = +- M^(1/2) (r^2 -+ 2a M^(1/2) r^(1/2) + a^2) / [r^(3/4) (r^(3/2) - 3M r^(1/2) +- 2a M^(1/2))^(1/2)]
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.13
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K5.

### bpt72_orbital_frequency
- quantity: coordinate angular velocity of circular equatorial orbit
- form: Omega = dphi/dt = +- M^(1/2)/(r^(3/2) +- a M^(1/2))
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.16
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K7.

### bpt72_photon_orbit
- quantity: circular photon orbit radius
- form: r_ph = 2M {1 + cos[(2/3) arccos(-+ a/M)]}
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.18
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K4.

### bpt72_marginally_bound
- quantity: marginally bound orbit radius
- form: r_mb = 2M -+ a + 2 M^(1/2) (M -+ a)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.19
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K4.

### bpt72_isco
- quantity: marginally stable orbit radius
- form: r_ms = M {3 + Z2 -+ [(3 - Z1)(3 + Z1 + 2 Z2)]^(1/2)}; Z1 = 1 + (1 - a^2/M^2)^(1/3) [(1 + a/M)^(1/3) + (1 - a/M)^(1/3)]; Z2 = (3 a^2/M^2 + Z1^2)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1; M mass, a = J/M
- scatter: none given
- valid: 0 <= a <= M
- source: Bardeen, Press & Teukolsky 1972, ApJ 178, 347, arXiv:none (ADS 1972ApJ...178..347B)
- locator: Eq. 2.21
- planner_read: page image (one reading; needs the reading of the task)
- notes: upper sign = direct (corotating), lower = retrograde; K3.

### pt74_flux_closed_form
- quantity: time-averaged flux from one face of a relativistic thin disc
- form: F = (3 Mdot/(8 pi M^2)) * B(x) / [x^4 (x^3 - 3x + 2a)], B = x - x0 - (3/2) a ln(x/x0) - sum over i of 3 (x_i - a)^2/(x_i (x_i - x_j)(x_i - x_k)) ln[(x - x_i)/(x0 - x_i)]; x = (r/M)^(1/2), a = spin a* in [-1,1] (negative = retrograde), x0 = x at r_ms; x1 = 2 cos((arccos a - pi)/3), x2 = 2 cos((arccos a + pi)/3), x3 = -2 cos((arccos a)/3), roots of x^3 - 3x + 2a = 0
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: zero torque at r_ms; r >= r_ms
- source: Page & Thorne 1974, ApJ 191, 499, arXiv:none (ADS 1974ApJ...191..499P)
- locator: Eqs. 11b, 15d, 15k, 15n
- planner_read: page image (one reading; needs the reading of the task)
- notes: (15n) is f = (3/(2M)) B/[x^2 (x^3-3x+2a)] and F = (Mdot/4 pi) f/r in the equatorial plane; Checked numerically here: integral of 4 pi r F E(r) dr from r_ms (E = BPT specific energy) = 1 - E_ms to 3e-7 relative at a = 0, 0.9, 0.998. Without the factor E the integral is 0.05829 against 0.05719 at a = 0. a = 0 needs the x2 term handled as a limit (x2 = 0).

### th74_spin_ode
- quantity: spin change of a hole fed by a thin disc
- form: d a/d ln M = (1/M) L_ms/E_ms - 2a (a = J/M^2); d M/d M0 = E_ms (M0 = accreted rest mass)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Thorne 1974, ApJ 191, 507, arXiv:none (ADS 1974ApJ...191..507T)
- locator: Eqs. 1a, 1b
- planner_read: page image (one reading; needs the reading of the task)
- notes: L_ms, E_ms are specific values of BPT at r_ms; photon capture not included in this form.

### bardeen70_spin_up_law
- quantity: spin against mass for disc accretion from a = 0, and mass to reach a = 1
- form: a = (2/3)^(1/2) (M_i/M) [4 - (18 M_i^2/M^2 - 2)^(1/2)] for 1 <= M/M_i <= 6^(1/2), a = 1 above; accreted rest mass to reach a = 1: 1.8464 M_i; mass-energy added: (6^(1/2) - 1) M_i = 1.4495 M_i
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: initial a = 0; no photon capture
- source: as stated by Thorne 1974, ApJ 191, 507, which cites Bardeen 1970, arXiv:none (ADS 1974ApJ...191..507T)
- locator: Eqs. 2a, 2b, 3a, 3b
- planner_read: page image (one reading; needs the reading of the task)
- notes: Rest mass: M0 - M0i = 3 M_i [asin(M/(3 M_i)) - asin(1/3)].

### th74_spin_limit
- quantity: limiting spin with photon capture
- form: a_lim = 0.998 (0.9978 isotropic emission, 0.9982 electron-scattering emission law); limiting efficiency about 0.30
- constants: a_lim = 0.998
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Thorne 1974, ApJ 191, 507, arXiv:none (ADS 1974ApJ...191..507T)
- locator: abstract; Eq. 5a and text
- planner_read: page image (one reading; needs the reading of the task)

### af13_radial_epicyclic
- quantity: radial epicyclic frequency, Kerr
- form: omega_r^2 = Omega_K^2 (1 - 6/x + 8a x^(-3/2) - 3a^2/x^2), x = r/M
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: Eq. 39
- planner_read: text
- notes: Signed a gives retrograde.

### af13_vertical_epicyclic
- quantity: vertical epicyclic frequency, Kerr
- form: omega_theta^2 = Omega_K^2 (1 - 4a x^(-3/2) + 3a^2/x^2), x = r/M
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: Eq. 40
- planner_read: text

### af13_nt_outer
- quantity: Novikov-Thorne disc, outer region (gas pressure, free-free)
- form: Sigma = 4e5 alpha^(-4/5) m^(2/10) mdot^(7/10) r^(-3/4) A^(1/10) B^(-4/5) C^(1/2) D^(-17/20) E^(-1/20) Q^(7/10); H = 4e2 cm alpha^(-1/10) m^(18/20) mdot^(3/20) r^(9/8) A^(19/20) B^(-11/10) C^(1/2) D^(-23/40) E^(-19/40) Q^(3/20); T = 2e8 K alpha^(-1/5) m^(-1/5) mdot^(3/10) r^(-3/4) A^(-1/10) B^(-1/5) D^(-3/20) E^(1/20) Q^(3/10)
- constants: none (exact rationals in form)
- units: cgs; m = M/Msun, mdot = Mdot c^2/L_Edd, r = r c^2/GM
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: Eq. 97
- planner_read: text
- notes: A..E, Q: see af13_nt_correction_factors. Only Sigma, H, T copied; rho0, beta, tau ratios are in the same equation.

### af13_nt_middle
- quantity: Novikov-Thorne disc, middle region (gas pressure, electron scattering)
- form: Sigma = 9e4 alpha^(-4/5) m^(1/5) mdot^(3/5) r^(-3/5) B^(-4/5) C^(1/2) D^(-4/5) Q^(3/5); H = 1e3 cm alpha^(-1/10) m^(9/10) mdot^(1/5) r^(21/20) A B^(-6/5) C^(1/2) D^(-3/5) E^(-1/2) Q^(1/5); T = 7e8 K alpha^(-1/5) m^(-1/5) mdot^(2/5) r^(-9/10) B^(-2/5) D^(-1/5) Q^(2/5)
- constants: none (exact rationals in form)
- units: as af13_nt_outer
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: Eq. 98
- planner_read: text

### af13_nt_inner
- quantity: Novikov-Thorne disc, inner region (radiation pressure, electron scattering)
- form: Sigma = 5 alpha^(-1) mdot^(-1) r^(3/2) A^(-2) B^3 C^(1/2) E Q^(-1); H = 1e5 cm mdot A^2 B^(-3) C^(1/2) D^(-1) E^(-1) Q; T = 5e7 K alpha^(-1/4) m^(-1/4) r^(-3/8) A^(-1/2) B^(1/2) E^(1/4)
- constants: none (exact rationals in form)
- units: as af13_nt_outer
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: Eq. 99
- planner_read: text

### af13_nt_correction_factors
- quantity: relativistic factors of the Novikov-Thorne solution
- form: A = 1 + a^2 y^-4 + 2a^2 y^-6; B = 1 + a y^-3; C = 1 - 3y^-2 + 2a y^-3; D = 1 - 2y^-2 + a^2 y^-4; E = 1 + 4a^2 y^-4 - 4a^2 y^-6 + 3a^4 y^-8; Q0 = (1 + a y^-3)/[y (1 - 3y^-2 + 2a y^-3)^(1/2)]; y = (r/M)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Abramowicz & Fragile 2013 (review), arXiv:1104.5499
- locator: text after Eq. 99
- planner_read: text
- notes: use pt74_flux_closed_form.

### ss73_thin_disc_temperature
- quantity: Newtonian thin-disc dissipation, temperature and its maximum
- form: Q = (3 G M Mdot/(8 pi r^3)) (1 - (r_in/r)^(1/2)) per face; T_eff = (Q/sigma_SB)^(1/4) = T* (r/r_in)^(-3/4) (1 - (r_in/r)^(1/2))^(1/4), T*^4 = 3 G M Mdot/(8 pi sigma_SB r_in^3); maximum at r = (49/36) r_in, T_max = (6^6/7^7)^(1/4) T*
- constants: none
- units: any consistent
- scatter: none given
- valid: not stated
- source: as in Shakura & Sunyaev 1973 Eq. 2.6, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: Set x = r/r_in, maximise x^-3 (1 - x^-1/2): -3 + (7/2) x^-1/2 = 0, so x = 49/36; value (6/7)^6 (1/7) = 6^6/7^7. Q itself is SS73 Eq. also max at 1.36 R0 printed there).

### goodman03_teff
- quantity: thin-disc effective temperature with coefficient
- form: T_eff = 2.9e3 K (M8 Mdot_sun)^(1/4) (r/0.01 pc)^(-3/4) = 6.2e5 K (l_E/(eps_0.1 M8))^(1/4) (r/R_S)^(-3/4)
- constants: none (exact rationals in form)
- units: M8 = M/1e8 Msun; Mdot_sun in Msun/yr; l_E = L/L_E; R_S = 2GM/c^2
- scatter: none given
- valid: r >> inner radius
- source: Goodman 2003, arXiv:astro-ph/0201001
- locator: Eq. 2
- planner_read: text

### goodman03_mdot
- quantity: accretion rate at a given Eddington ratio
- form: Mdot = (4 pi G M/(kappa_es c)) l_E/eps = 2.2 eps_0.1^(-1) l_E M8 Msun/yr
- constants: kappa_es about 0.4 cm^2/g
- units: as goodman03_teff
- scatter: none given
- valid: not stated
- source: Goodman 2003, arXiv:astro-ph/0201001
- locator: Eq. 3
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.4

### goodman03_selfgravity_radius
- quantity: self-gravity radius of an alpha disc
- form: r_sg = 2.1e3 (alpha_0.3 beta^b l_E^2 khat^3/(eps_0.1^2 M8))^(2/9) R_S
- constants: none (exact rationals in form)
- units: khat = kappa/kappa_es; beta = gas/total pressure; b = 0 or 1 (viscosity on total or gas pressure)
- scatter: none given
- valid: beta << 1; Q = 1
- source: Goodman 2003, arXiv:astro-ph/0201001
- locator: Eq. 9
- planner_read: text

### kp07_selfgravity_radius
- quantity: self-gravity radius of an AGN disc
- form: R_sg/R_s = 1.13e3 (alpha/0.03)^(14/27) (eps/0.1)^(8/27) (L/0.1 L_E)^(-8/27) M8^(-26/27); R_sg = 0.01 (same alpha, eps, L factors) M8^(1/27) pc
- constants: none (exact rationals in form)
- units: M8 = M/1e8 Msun
- scatter: none given
- valid: not stated
- source: King & Pringle 2007, arXiv:astro-ph/0701679
- locator: Eqs. 9, 10
- planner_read: text

### kp07_selfgravity_timescale
- quantity: evolution time of the disc inside R_sg
- form: tau_sg = 1.12e6 yr (alpha/0.03)^(-2/27) (eps/0.1)^(22/27) (L/0.1 L_E)^(-22/27) M8^(-4/27)
- constants: none (exact rationals in form)
- units: yr
- scatter: none given
- valid: not stated
- source: King & Pringle 2007, arXiv:astro-ph/0701679
- locator: equation after Eq. 13
- planner_read: text

### toomre_q_gas
- quantity: Toomre parameter of a Keplerian gas disc
- form: Q = c_s Omega/(pi G Sigma); with Sigma = 2 rho H and H = c_s/Omega, Q = Omega^2/(2 pi G rho)
- constants: none
- units: any consistent
- scatter: none given
- valid: not stated
- source: Goodman 2003, arXiv:astro-ph/0201001
- locator: Eq. 5
- planner_read: derived (no source text; from the definition)
- notes: Substitute Sigma = 2 rho c_s/Omega into c_s Omega/(pi G Sigma). Goodman 2003 Eq. 5 prints Q = c_s Omega/(pi G Sigma) ~ Omega^2/(2 pi G rho) (kappa = Omega for Kepler). The threshold value is a physical criterion, not part of this identity.

### mkmf10_disc_size
- quantity: thin-disc radius where k T = h c/lambda_rest
- form: R = [45 G lambda^4 M Mdot/(16 pi^6 h_p c^2)]^(1/3) = 9.7e15 cm (lambda_rest/um)^(4/3) (M/1e9 Msun)^(2/3) (L/(eta L_E))^(1/3)
- constants: 9.7e15 cm
- units: cgs; eta = L/(Mdot c^2)
- scatter: none given
- valid: r far from inner edge, no irradiation
- source: Morgan, Kochanek, Morgan & Falco 2010, arXiv:1002.4160
- locator: Eq. 2
- planner_read: text
- notes: L/(eta L_E) = Mdot c^2/L_E.

### mkmf10_half_light
- quantity: half-light radius of the thin disc
- form: R_1/2 = 2.44 R_lambda
- constants: 2.44
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Morgan et al. 2010, arXiv:1002.4160
- locator: section on size comparison
- planner_read: text

### mkmf10_microlensing_fit
- quantity: observed microlensing size against mass
- form: log10(R_2500/cm) = (15.78 +- 0.12) + (0.80 +- 0.17) log10(M_BH/1e9 Msun)
- constants: 15.78 (0.12); 0.80 (0.17)
- units: cm; 2500 Angstrom rest
- scatter: none given
- valid: not stated
- source: Morgan et al. 2010, arXiv:1002.4160
- locator: Eq. 4
- planner_read: text
- notes: Flux-based sizes are 0.6 +- 0.3 dex smaller.

### fausnaugh16_lag_wavelength
- quantity: continuum lag against wavelength
- form: tau = alpha [(lambda/lambda0)^beta - 1], lambda0 = 1367 Angstrom; NGC 5548 with beta = 4/3 fixed: alpha = 0.43 +- 0.02 day (table)
- constants: alpha = 0.43 (0.02) day; also 0.42 (0.02) in the text
- units: days
- scatter: none given
- valid: not stated
- source: Fausnaugh et al. 2016, arXiv:1510.05648
- locator: Eq. 4; fit table
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.42

### fausnaugh16_thin_disc_lag
- quantity: thin-disc lag with irradiation
- form: c tau = (X k lambda/(h c))^(4/3) [3 G M Mdot/(8 pi sigma) + (1 - A) L_X H/(4 pi sigma)]^(1/3); X = 2.49 (flux-weighted radius), X = 3.37 (variable-irradiation weighting)
- constants: X = 2.49 or 3.37
- units: cgs
- scatter: none given
- valid: not stated
- source: Fausnaugh et al. 2016, arXiv:1510.05648
- locator: Eqs. 9, 10
- planner_read: text
- notes: A albedo, L_X central source luminosity, H its height.

### fausnaugh16_alpha_prediction
- quantity: predicted normalisation of the lag law
- form: alpha = (1/c) (X k lambda0/(h c))^(4/3) [(G M/(8 pi sigma)) (L_Edd/(eta c^2)) (3 + kappa) mdot_E]^(1/3); 0.14 day for M = 5.2e7 Msun, mdot_E = 0.1, eta = 0.1, kappa = 1
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Fausnaugh et al. 2016, arXiv:1510.05648
- locator: Eq. 12 and following text
- planner_read: text
- notes: mdot_E = L_bol/L_Edd; kappa = external/internal heating.

### bondi52_rate
- quantity: maximum spherical accretion rate and its eigenvalue
- form: Mdot = 4 pi lambda_c (G M)^2 c_inf^(-3) rho_inf; lambda_c = (1/2)^((gamma+1)/(2(gamma-1))) ((5 - 3 gamma)/4)^(-(5-3 gamma)/(2(gamma-1)))
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: 1 <= gamma <= 5/3 (limits at the ends)
- source: Bondi 1952, MNRAS 112, 195, arXiv:none (ADS 1952MNRAS.112..195B)
- locator: Eqs. 18, 19
- planner_read: page image (one reading; needs the reading of the task)
- notes: Eqs.

### bondi52_lambda_table
- quantity: eigenvalue at chosen gamma
- form: gamma: lambda_c = 1: e^(3/2)/4 = 1.12; 1.2: 0.872; 1.4: 0.625; 1.5: 0.500; 5/3: 0.250
- constants: 1.12, 0.872, 0.625, 0.500, 0.250
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Bondi 1952, MNRAS 112, 195, arXiv:none (ADS 1952MNRAS.112..195B)
- locator: Table I
- planner_read: page image (one reading; needs the reading of the task)

### bondi52_interpolation
- quantity: interpolation between Hoyle-Lyttleton and Bondi
- form: Mdot of order 2 pi (G M)^2 (V^2 + c^2)^(-3/2) rho_inf
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Bondi 1952, MNRAS 112, 195, arXiv:none (ADS 1952MNRAS.112..195B)
- locator: closing section
- planner_read: page image (one reading; needs the reading of the task)
- notes: Stated as an order-of-magnitude interpolation.

### edgar04_bondi_radius
- quantity: Bondi radius
- form: r_B = G M/c_s^2(r_B)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Edgar 2004 (review), arXiv:astro-ph/0406166
- locator: Eq. 30
- planner_read: text
- notes: Some papers use 2GM/c^2 forms; not recorded here.

### edgar04_bhl_interpolation
- quantity: Bondi-Hoyle-Lyttleton interpolation
- form: Mdot = 4 pi G^2 M^2 rho_inf/(c_inf^2 + v_inf^2)^(3/2)
- constants: none (exact rationals in form)
- units: any consistent
- scatter: none given
- valid: not stated
- source: Edgar 2004 (review), arXiv:astro-ph/0406166
- locator: Eqs. 31, 32
- planner_read: text
- notes: Eq. 31 has 2 pi (Bondi 1952); Eq. 32 has 4 pi (Shimura et al. / Shima et al. correction by a factor 2).

### shankar09_eddington_per_msun
- quantity: Eddington luminosity per solar mass
- form: l = L_Edd/M = 1.26e38 erg s^-1 Msun^-1
- constants: 1.26e38
- units: cgs
- scatter: none given
- valid: not stated
- source: Shankar, Weinberg & Miralda-Escude 2009, arXiv:0710.4488
- locator: Eq. 8
- planner_read: text

### shankar09_growth_time
- quantity: black-hole e-folding time
- form: t = M/Mdot = t_s/mdot = 4.5e7 mdot^-1 yr
- constants: 4.5e7 yr
- units: yr
- scatter: none given
- valid: f = eps/(1-eps) = 0.1
- source: Shankar, Weinberg & Miralda-Escude 2009, arXiv:0710.4488
- locator: Section 4.1
- planner_read: text

### mhd14_accretion_time
- quantity: e-folding time with mu_e = 1.15
- form: t_acc = (eps/(1-eps)) (L_E/L) t_E = 4.3e7 yr (L_E/L)
- constants: 4.3e7 yr
- units: yr
- scatter: none given
- valid: eps = 0.1, mu_e = 1.15
- source: Madau, Haardt & Dotti 2014, arXiv:1402.6995
- locator: Eq. 2
- planner_read: text

### mhd14_slim_luminosity
- quantity: super-critical luminosity fit
- form: L/L_E = A [0.985/(mdot_E/mdot + B) + 0.015/(mdot_E/mdot + C)]; mdot_E = 16 L_E/c^2
- constants: 0.985, 0.015; A, B, C in mhd14_slim_coefficients
- units: dimensionless
- scatter: none given
- valid: range printed in the text line after Eqs. 4-6 (ar5iv text cut there); survey reads 0.001 < mdot/mdot_E < 500, 0 < a < 0.998
- source: Madau, Haardt & Dotti 2014, arXiv:1402.6995
- locator: Eq. 3
- planner_read: text

### mhd14_slim_coefficients
- quantity: spin coefficients of the fit
- form: A = (0.9663 - 0.9292a)^-0.5639; B = (4.627 - 4.445a)^-0.5524; C = (827.3 - 718.1a)^-0.7060
- constants: as in form
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Madau, Haardt & Dotti 2014, arXiv:1402.6995
- locator: Eqs. 4-6
- planner_read: text

### mhd14_slim_growth_time
- quantity: growth time on a slim disc
- form: t_acc = t_E/(16(1-eps)) (mdot_E/mdot) <~ 8.4e6 yr (3 mdot_E/mdot)
- constants: 8.4e6 yr
- units: yr
- scatter: none given
- valid: not stated
- source: Madau, Haardt & Dotti 2014, arXiv:1402.6995
- locator: Eq. 7
- planner_read: text

### salpeter64_efficiency
- quantity: Schwarzschild accretion efficiency quoted by Salpeter
- form: 0.057 of the rest-mass energy
- constants: 0.057
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Salpeter 1964, ApJ 140, 796, arXiv:none (ADS 1964ApJ...140..796S)
- locator: text
- planner_read: page image (one reading; needs the reading of the task)

### salpeter64_growth_time
- quantity: time of the growth phase in Salpeter notation
- form: tau = (l_opt/0.03) (1e3 M/L_opt) * 4e8 yr
- constants: none (exact rationals in form)
- units: yr; M and L in solar units
- scatter: none given
- valid: not stated
- source: Salpeter 1964, ApJ 140, 796, arXiv:none (ADS 1964ApJ...140..796S)
- locator: Eq. 6
- planner_read: page image (one reading; needs the reading of the task)
- notes: Original normalisation, not the modern Salpeter time.

### salpeter_growth_law
- quantity: exponential mass growth at fixed Eddington ratio
- form: M(t) = M0 exp(t/t_S), t_S = eps sigma_T c/(4 pi G m_p (1-eps) lambda); with duty cycle D the mean e-folding time is t_S/D
- constants: none
- units: SI or cgs
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: dM/dt = (1-eps) lambda L_Edd/(eps c^2), L_Edd = 4 pi G M m_p c/sigma_T, so dM/dt = M/t_S. Constants are CODATA values to be taken from the units crate. Printed e-folding values: shankar09_growth_time 4.5e7 (/mdot), mhd14_accretion_time 4.3e7, kp15_salpeter_time.

### kp15_salpeter_time
- quantity: Salpeter time as quoted by a review
- form: about 4e7 yr
- constants: 4e7 yr
- units: yr
- scatter: none given
- valid: not stated
- source: King & Pounds 2015, arXiv:1503.05206
- locator: text
- planner_read: text

### poutanen07_slim_luminosity
- quantity: luminosity of a supercritical disc, with and without advection
- form: L ~ L_Edd (1 + 0.6 ln mdot) (advection) and L_bol ~ L_Edd (1 + ln mdot0)
- constants: 0.6 or 1
- units: mdot in Eddington units of that paper
- scatter: none given
- valid: mdot > 1
- source: Poutanen et al. 2007, arXiv:astro-ph/0609274
- locator: abstract; Eq. 6
- planner_read: text

### king08_slim_luminosity
- quantity: apparent luminosity of a beamed supercritical disc
- form: L_sph = (L_E/b) (1 + ln mdot), b = 73/mdot^2
- constants: 73
- units: mdot = Mdot/Mdot_E
- scatter: none given
- valid: b form for large mdot (text)
- source: King 2008, arXiv:0811.1473
- locator: Eq. 9 and text
- planner_read: text

### ohsuga02_trapping_radius
- quantity: photon trapping radius
- form: r_trap = (3/2) mdot r_g h
- constants: 3/2
- units: mdot = Mdot c^2/L_E; r_g = Schwarzschild radius; h = H/r
- scatter: none given
- valid: not stated
- source: Ohsuga et al. 2002, arXiv:astro-ph/0203425
- locator: Eq. 1
- planner_read: text

### ny95_adaf_self_similar
- quantity: self-similar advection-dominated flow
- form: v = -((5+2e)/(3 alpha^2)) g alpha v_ff; Omega = [2e(5+2e) g/(9 alpha^2)]^(1/2) v_ff/R; c_s^2 = (2(5+2e) g/(9 alpha^2)) v_ff^2; e = (1/f)(5/3 - gamma)/(gamma - 1); g = [1 + 18 alpha^2/(5+2e)^2]^(1/2) - 1
- constants: none (exact rationals in form)
- units: v_ff^2 = GM/R; f = advected fraction
- scatter: none given
- valid: self-similar region
- source: Narayan & Yi 1995, arXiv:astro-ph/9411059
- locator: Eqs. of section 2
- planner_read: text

### ny95_critical_rate
- quantity: critical accretion rate for an ADAF
- form: Mdot_crit ~ alpha^2 Mdot_Edd (black holes), ~0.1 alpha^2 Mdot_Edd (neutron stars)
- constants: 1; 0.1
- units: Mdot_Edd as defined in that paper
- scatter: none given
- valid: not stated
- source: Narayan & Yi 1995, arXiv:astro-ph/9411059
- locator: abstract
- planner_read: text

### yn14_mdot_edd
- quantity: Eddington accretion rate convention of the review
- form: Mdot_Edd = 10 L_Edd/c^2 = 1.39e18 (M/Msun) g/s
- constants: 10; 1.39e18
- units: g/s
- scatter: none given
- valid: not stated
- source: Yuan & Narayan 2014 (review), arXiv:1401.0586
- locator: introduction
- planner_read: text

### yn14_critical_rates
- quantity: critical rates for ADAF and luminous hot flow, small delta
- form: Mdot_crit,ADAF = 0.4 alpha^2 Mdot_Edd; Mdot_crit,LHAF = alpha^2 Mdot_Edd
- constants: 0.4; 1
- units: Mdot_Edd = 10 L_Edd/c^2
- scatter: none given
- valid: delta ~ 0-0.01
- source: Yuan & Narayan 2014 (review), arXiv:1401.0586
- locator: text of the critical-rate section
- planner_read: text

### yn14_critical_rates_large_delta
- quantity: critical rates for delta 0.1-0.5
- form: Mdot_crit,ADAF = (0.1-0.3) alpha^2 Mdot_Edd; Mdot_crit,LHAF = (0.06-0.08) alpha Mdot_Edd; eADAF bound 0.001 alpha^2 Mdot_Edd
- constants: as in form
- units: Mdot_Edd = 10 L_Edd/c^2
- scatter: none given
- valid: Eq. 25 for eADAF; 26, 27 for delta 0.1-0.5
- source: Yuan & Narayan 2014 (review), arXiv:1401.0586
- locator: Eqs. 25-27
- planner_read: text
- notes: The (0.1-0.3) line was read in the same block of the file.

### yn14_temperature
- quantity: virial-like temperature of a hot flow
- form: T = G M m_p/(6 k R) ~ (1e12/r) K
- constants: 1e12 K
- units: K; r = dimensionless radius as defined in the review
- scatter: none given
- valid: not stated
- source: Yuan & Narayan 2014 (review), arXiv:1401.0586
- locator: Eq. 16
- planner_read: text

### xy12_efficiency_fit
- quantity: radiative efficiency of a hot flow
- form: eps = eps0 (Mdot_net/Mdot_c)^a, Mdot_c = 1e-2 Mdot_Edd (= 0.1 L_Edd/c^2); Mdot_Edd = 10 L_Edd/c^2; rows of Table 1 (range of Mdot_net/Mdot_Edd: eps0, a): delta=0.5: <2.9e-5: 1.58, 0.65; 2.9e-5-3.3e-3: 0.055, 0.076; 3.3e-3-5.3e-3: 0.17, 1.12. delta=0.1: <9.4e-5: 0.12, 0.59; 9.4e-5-5.0e-3: 0.026, 0.27; 5.0e-3-6.6e-3: 0.50, 4.53. delta=1e-2: <1.6e-5: 0.069, 0.69; 1.6e-5-5.3e-3: 0.027, 0.54; 5.3e-3-7.1e-3: 0.42, 4.85. delta=1e-3: <7.6e-5: 0.065, 0.71; 7.6e-5-4.5e-3: 0.020, 0.47; 4.5e-3-7.1e-3: 0.26, 3.67
- constants: Table 1 values in form; alpha = 0.1
- units: dimensionless
- scatter: none given
- valid: Mdot below about 7e-3 Mdot_Edd; alpha = 0.1; outer radius as in paper
- source: Xie & Yuan 2012, arXiv:1207.3113
- locator: Eq. 11, Table 1
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1
- notes: the whole table was read.

### xy12_alpha_scaling
- quantity: efficiency at other alpha
- form: eps = eps0 (alpha/0.1)^0.5 (Mdot/Mdot_c)^a, Mdot_c = 0.1 alpha Mdot_Edd
- constants: none (exact rationals in form)
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Xie & Yuan 2012, arXiv:1207.3113
- locator: Eq. 12
- planner_read: text

### tnm10_horizon_frequency
- quantity: horizon angular frequency
- form: Omega_H = a/(2 r_H), r_H = M [1 + (1 - a^2)^(1/2)]
- constants: none (exact rationals in form)
- units: G=c=1
- scatter: none given
- valid: not stated
- source: Tchekhovskoy, Narayan & McKinney 2010, arXiv:0911.2228
- locator: Eq. 5
- planner_read: text
- notes: a = J/M^2.

### tnm10_bz_low_spin
- quantity: Blandford-Znajek power, low spin
- form: P = k Phi_tot^2 a^2/(16 M^2); k = 1/(6 pi) ~ 0.054 (split monopole), ~0.044 (paraboloidal)
- constants: k = 0.054 or 0.044
- units: Heaviside-Lorentz G=c=1
- scatter: none given
- valid: a << 1
- source: Tchekhovskoy, Narayan & McKinney 2010, arXiv:0911.2228
- locator: Eq. 4
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.054
- notes: As stated by TNM, citing Blandford & Znajek 1977.

### tnm10_bz_high_order
- quantity: jet power to higher order in Omega_H
- form: P = k Phi^2 Omega_H^2 (accurate to a ~ 0.95); P = k Phi^2 (Omega_H^2 + alpha Omega_H^4 + beta Omega_H^6), alpha ~ 1.38, beta ~ -9.2
- constants: alpha = 8(67 - 6 pi^2)/45 ~ 1.38; beta ~ -9.2
- units: Heaviside-Lorentz G=c=1; M = 1
- scatter: none given
- valid: 0.1 <= a <= 0.9999
- source: Tchekhovskoy, Narayan & McKinney 2010, arXiv:0911.2228
- locator: Eqs. 7, 9
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 9.2

### tnm11_jet_power
- quantity: jet power in Gaussian units
- form: P = (kappa/(4 pi c)) Omega_H^2 Phi_BH^2 f; f = 1 + 1.38 (Omega_H r_g/c)^2 - 9.2 (Omega_H r_g/c)^4; kappa = 0.053 (split monopole), 0.044 (parabolic)
- constants: kappa = 0.053 / 0.044
- units: Gaussian cgs; Phi_BH = (1/2) integral |B^r| dA
- scatter: none given
- valid: not stated
- source: Tchekhovskoy, Narayan & McKinney 2011, arXiv:1108.0412
- locator: Eq. 1
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.044
- notes: r_g = GM/c^2, Omega_H = a c/(2 r_H).

### tnm11_efficiency_mad
- quantity: jet efficiency and MAD values
- form: eta = (kappa/(4 pi c)) (Omega_H r_g/c)^2 <phi_BH^2> f * 100%, phi_BH = Phi_BH/(<Mdot> r_g^2 c)^(1/2); MAD runs reach eta ~ 140% at a = 0.99
- constants: phi_BH about 47-50 in the quoted runs
- units: Gaussian cgs
- scatter: none given
- valid: not stated
- source: Tchekhovskoy, Narayan & McKinney 2011, arXiv:1108.0412
- locator: Eq. 2 and results
- planner_read: text

### bp82_launch_angle
- quantity: centrifugal wind condition
- form: poloidal field at less than 60 degrees to the disc surface (outward radial direction)
- constants: 60 deg
- units: degrees
- scatter: none given
- valid: not stated
- source: Blandford & Payne 1982, MNRAS 199, 883, arXiv:none (ADS 1982MNRAS.199..883B)
- locator: abstract
- planner_read: page image (one reading; needs the reading of the task)
- notes: Cold gas, Keplerian disc.

### ghw19_shadow_radius
- quantity: Schwarzschild critical impact parameter
- form: b_c = 3 sqrt(3) M ~ 5.1962 M
- constants: 3 sqrt(3)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Gralla, Holz & Wald 2019, arXiv:1906.00873
- locator: text
- planner_read: text

### pt22_shadow_static_observer
- quantity: angular shadow radius for a static observer
- form: sin^2 alpha_sh = 27 m^2 (1 - 2m/r_O)/r_O^2; b_cr = 3 sqrt(3) m, photon sphere r = 3m
- constants: none (exact rationals in form)
- units: m = GM/c^2
- scatter: none given
- valid: not stated
- source: Perlick & Tsupko 2022 (review), arXiv:2105.07101
- locator: Schwarzschild section
- planner_read: text
- notes: Synge form.

### gl20_critical_curve
- quantity: Kerr critical curve, parametric
- form: lambda = a + (r/a)[r - 2 Delta/(r - M)]; eta = (r^3/a^2)[4 M Delta/(r - M)^2 - r]; r in [r_-, r_+] with r_+- = 2M [1 + cos((2/3) arccos(+-a/M))]; Delta = r^2 - 2Mr + a^2; alpha = -lambda/sin theta_o, beta = +-(eta + a^2 cos^2 theta_o - lambda^2 cot^2 theta_o)^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1
- scatter: none given
- valid: not stated
- source: Gralla & Lupsasca 2020, arXiv:1910.12873
- locator: Eqs. 38-40, 55, 57
- planner_read: text
- notes: As stated there; goes back to Bardeen 1973. The sign of alpha = -lambda/sin theta_o is the convention of Eq. 55; check before use.

### johnson20_photon_shell
- quantity: radii of the photon shell and bound-orbit angular momentum and polar range
- form: l = [M (r^2 - a^2) - r Delta]/(a (r - M)); u_+- = r/(a^2 (r-M)^2) [-r^3 + 3M^2 r - 2a^2 M +- 2 (M Delta (2r^3 - 3M r^2 + a^2 M))^(1/2)]; theta_+- = arccos(-+ u_+^(1/2))
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Johnson et al. 2020, arXiv:1907.04329
- locator: Eqs. 2-4, 6
- planner_read: text

### johnson20_lyapunov
- quantity: Lyapunov exponent per half orbit
- form: gamma = (4/a) (r^2 - M r Delta/(r-M)^2)^(1/2) integral_0^1 dt/[(1 - t^2)(u_+ t^2 - u_-)]^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Johnson et al. 2020, arXiv:1907.04329
- locator: Eqs. 7, 8
- planner_read: text
- notes: u_+- from johnson20_photon_shell; delta r_n = e^(gamma n) delta r_0.

### johnson20_flux_ratio
- quantity: successive photon-ring flux ratio
- form: F_(n+1)/F_n ~ e^(-gamma); Schwarzschild gamma = pi (e^-pi ~ 4%)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: large n
- source: Johnson et al. 2020, arXiv:1907.04329
- locator: Eq. 14 and text
- planner_read: text

### gl20_schwarzschild_critical
- quantity: Schwarzschild critical parameters
- form: gamma = delta = pi; tau = 3 sqrt(3) pi M
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Gralla & Lupsasca 2020, arXiv:1910.12873
- locator: Eq. 72
- planner_read: text

### beloborodov02_bending
- quantity: light-bending approximation
- form: 1 - cos alpha = (1 - cos psi)(1 - r_g/R), r_g = 2GM/c^2
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: R >= 2 r_g; abstract: error 1% at R = 3 r_g; body: maximum fractional error of the bending angle 3% at alpha = 90 deg
- source: Beloborodov 2002, arXiv:astro-ph/0201117
- locator: Eq. 1
- planner_read: text

### beloborodov02_flux_redshift
- quantity: observed flux of a spot
- form: flux carries the redshift factor (1 - r_g/R)^2
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Beloborodov 2002, arXiv:astro-ph/0201117
- locator: Eq. 4
- planner_read: text

### poutanen20_bending
- quantity: improved bending approximation
- form: x = (1-u) y {1 + u^2 y^2/112 - (e/100) u y [ln(1 - y/2) + y/2]}; x = 1 - cos alpha, y = 1 - cos psi, u = R_S/R
- constants: 1/112, e/100 (e = base of natural log)
- units: dimensionless
- scatter: none given
- valid: R > 1.5 R_S; turn below about 160 deg; accuracy 0.2%
- source: Poutanen 2020, arXiv:1909.05732
- locator: Eq. 2
- planner_read: text

### poutanen20_lensing
- quantity: lensing factor approximation
- form: D = 1 + 3 u^2 y^2/112 - (e/100) u y [2 ln(1 - y/2) + y (1 - 3y/4)/(1 - y/2)]
- constants: 3/112, e/100
- units: dimensionless
- scatter: none given
- valid: as above; accuracy 3%
- source: Poutanen 2020, arXiv:1909.05732
- locator: Eq. 17
- planner_read: text

### gk16_isco_energy
- quantity: ISCO specific energy from ISCO radius
- form: E_ISCO = (1 - 2/(3 r_ISCO))^(1/2), r_ISCO in units of M
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Gerosa & Kesden 2016, arXiv:1605.01067
- locator: Eqs. 38, 39
- planner_read: text
- notes: Checked numerically against BPT E at a = 0, 0.9, 0.998.

### isco_angular_momentum
- quantity: ISCO specific angular momentum from ISCO radius
- form: L_ISCO = M (2/(3 sqrt 3)) (1 + 2 (3 r_ISCO/M - 2)^(1/2))
- constants: none
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: BPT L(r) evaluated on the marginal-stability condition r^2 - 6Mr + 8 a r^(1/2) M^(1/2) - 3a^2 = 0 reduces to this; here checked numerically (not proved symbolically) against BPT Eq. 2.13 at a = 0, 0.9, 0.998 to 1e-12.

### radiative_efficiency
- quantity: thin-disc radiative efficiency
- form: eta(a) = 1 - E_ms(a); a = 0: 1 - (8/9)^(1/2); a = 1 prograde: 1 - 3^(-1/2); a = 1 retrograde: 1 - (25/27)^(1/2)
- constants: none
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: E from bpt72_orbit_energy at bpt72_isco; r_ms = 6, 1, 9 at the three spins. Thorne 1974 Eq. 1b gives dM/dM0 = E_ms, so 1 - E_ms is the radiated fraction.

### lense_thirring_nodal
- quantity: nodal and periastron precession frequencies
- form: nu_LT = nu_phi - nu_theta; nu_per = nu_phi - nu_r; nu_phi = (c^3/(2 pi G M))/(x^(3/2) + a), x = r c^2/(G M)
- constants: none
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: Beat frequencies by definition, from bpt72_orbital_frequency and af13 epicyclic forms.

### gravitational_units
- quantity: gravitational radius, time, angle
- form: r_g = GM/c^2; r_S = 2 r_g; t_g = GM/c^3; theta_g = GM/(c^2 D)
- constants: none
- units: SI
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: Definitions; constants from the units crate.

### circular_orbit_g_factor
- quantity: redshift factor of a Keplerian equatorial emitter
- form: g = r^(3/4) (r^(3/2) - 3 r^(1/2) + 2a)^(1/2) / [(r^(3/2) + a)(1 - Omega lambda)], Omega = 1/(r^(3/2)+a), lambda = photon L_z/E; face-on Schwarzschild g = (1 - 3/r)^(1/2)
- constants: none
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: exact mathematics, arXiv:none
- locator: derivation in notes
- planner_read: derived (no source text; from the definition)
- notes: g = 1/[u^t (1 - Omega lambda)] with u^t from the Kerr metric normalisation for circular orbits, M = 1.

### mtw_irreducible_mass
- quantity: irreducible mass
- form: M_irr = M (1 + (1 - a^2)^(1/2))^(1/2)/2^(1/2)
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: as stated by a QSO growth paper (astro-ph/0203082), which cites Misner, Thorne & Wheeler 1973, arXiv:astro-ph/0203082
- locator: footnote 1
- planner_read: text
- notes: a dimensionless.

### horizon_area
- quantity: horizon area
- form: A = 16 pi G^2 M_irr^2/c^4
- constants: none (exact rationals in form)
- units: SI or cgs
- scatter: none given
- valid: not stated
- source: as stated by astro-ph/0203082, arXiv:astro-ph/0203082
- locator: text before Eq. 41
- planner_read: text
- notes: Equivalently 8 pi M r_+ (G=c=1).

### king_pringle06_chaotic
- quantity: chaotic accretion (name and locator only)
- form: small randomly oriented accretion episodes keep spin low
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: King & Pringle 2006, arXiv:astro-ph/0609598
- locator: abstract
- planner_read: text

### kph08_disc_fraction
- quantity: chaotic accretion: fraction of retrograde events
- form: f = (1/2)(1 - J_d/(2 J_h))
- constants: none (exact rationals in form)
- units: J_d disc, J_h hole angular momentum
- scatter: none given
- valid: isotropic disc orientations
- source: King, Pringle & Hofmann 2008, arXiv:0801.1564
- locator: section on spin evolution
- planner_read: text

### kp15_wind_velocity
- quantity: Eddington wind momentum, speed, power
- form: Mdot_w v ~ L_Edd/c; v ~ (eta/mdot) c ~ 0.1c; L_wind = Mdot_w v^2/2 ~ (eta/2) L_Edd ~ 0.05 L_Edd
- constants: 0.1, 0.05
- units: cgs
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eqs. 21-23
- planner_read: text
- notes: mdot = Mdot_w/Mdot_Edd.

### kp15_cooling_radius
- quantity: Compton cooling radius
- form: R_C ~ 500 M8^(1/2) sigma200 pc
- constants: 500 pc
- units: M8 = M/1e8 Msun; sigma200 = sigma/200 km/s
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 33
- planner_read: text

### kp15_momentum_shell
- quantity: momentum-driven shell equation
- form: d(R Rdot)/dt + G M/R = -2 sigma^2 (1 - M/M_sigma); M_sigma = f_g kappa sigma^4/(pi G^2)
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eqs. 37-39
- planner_read: text
- notes: isothermal sphere.

### kp15_msigma
- quantity: critical M-sigma mass
- form: M_sigma = f_g kappa sigma^4/(pi G^2) ~ 3.2e8 Msun sigma200^4
- constants: 3.2e8 Msun; f_g = 0.16
- units: Msun
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 42 region
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.16

### kp15_energy_shell_speed
- quantity: energy-driven shell speed
- form: v_e ~ [2 eta l sigma^2 c/3]^(1/3) ~ 925 l^(1/3) sigma200^(2/3) km/s
- constants: 925 km/s
- units: km/s; l = L/L_Edd
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 48
- planner_read: text

### kp15_outflow_velocity
- quantity: outer shock (outflow) speed
- form: v_out = ((gamma+1)/2) Rdot ~ 1230 sigma200^(2/3) (l f_c/f_g)^(1/3) km/s
- constants: 1230 km/s
- units: km/s
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eqs. 49-50 region
- planner_read: text

### kp15_mass_loading
- quantity: mass-loading factor
- form: f_L = (2 eta c/(3 sigma))^(4/3) (f_g/f_c)^(2/3) l^(1/3)/mdot ~ 460 sigma200^(-2/3) l^(1/3)/mdot
- constants: 460; exponent -2/3 as printed
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 56
- planner_read: text

### kp15_outflow_rate
- quantity: mass outflow rate
- form: Mdot_out ~ 4060 sigma200^(10/3) l^(1/3) Msun/yr
- constants: 4060; exponent 10/3 as printed
- units: Msun/yr
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 57
- planner_read: text

### kp15_momentum_boost
- quantity: outflow momentum rate
- form: Pdot_out = Pdot_w f_L^(1/2) = (L_Edd/c) f_L^(1/2) ~ 20 (L_Edd/c) sigma200^(-1/3) l^(1/6)
- constants: 20; exponent -1/3 as printed
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: Eq. 60
- planner_read: text

### kp15_energy_msigma
- quantity: mass needed if wind stayed energy-driven
- form: M_energy = 3 f_g kappa sigma^5/(pi G^2 eta c) = (3 sigma/(eta c)) M_sigma = 0.02 M_sigma = 6e6 Msun sigma200^5
- constants: 0.02; 6e6
- units: Msun
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: text
- planner_read: text

### kp15_final_mass
- quantity: final mass after accretion past M_sigma
- form: M_final ~ e^2 M_sigma ~ 7.5 M_sigma
- constants: 7.5
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: King & Pounds 2015 (review), arXiv:1503.05206
- locator: text
- planner_read: text

### zk12_wind_power
- quantity: wind momentum, speed, power
- form: Mdot_w v ~ L/c; v/c ~ eta/mdot ~ 0.1; Edot_w = Mdot_w v^2/2 ~ (eta/(2 mdot)) L_Edd ~ 0.05 L_Edd
- constants: 0.1, 0.05
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eqs. 1-4
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1

### zk12_msigma
- quantity: critical M-sigma mass
- form: M_sigma = f_c kappa sigma^4/(pi G^2) ~ 4e8 Msun sigma200^4
- constants: 4e8 Msun; f_c = 0.16
- units: Msun
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 5
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.16

### zk12_energy_shell_speed
- quantity: energy-driven shell speed with gas fraction
- form: v_e ~ [2 eta l f_c sigma^2 c/(3 f_g)]^(1/3) ~ 925 sigma200^(2/3) (l f_c/f_g)^(1/3) km/s
- constants: 925 km/s
- units: km/s
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 6
- planner_read: text

### zk12_coasting
- quantity: shell speed after the quasar switches off
- form: Rdot^2 = 3 (v_e^2 + (10/3) sigma^2)(1/x^2 - 2/(3 x^3)) - (10/3) sigma^2, x = R/R0
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 7
- planner_read: text

### zk12_outflow_velocity
- quantity: outflow speed
- form: v_out ~ 1230 sigma200^(2/3) (l f_c/f_g)^(1/3) km/s
- constants: 1230 km/s
- units: km/s
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 8
- planner_read: text

### zk12_mass_loading
- quantity: mass-loading factor
- form: f_L = (2 eta c/(3 sigma))^(4/3) (f_g/f_c)^(2/3) l^(1/3)/mdot ~ 460 sigma200^(-4/3) l^(1/3)/mdot
- constants: 460; exponent -4/3 as printed
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 14
- planner_read: text

### zk12_outflow_rate
- quantity: mass outflow rate
- form: Mdot_out = (gamma+1) f_g sigma^2 Rdot/G ~ 3700 sigma200^(8/3) l^(1/3) Msun/yr
- constants: 3700; exponent 8/3 as printed; gamma = 5/3
- units: Msun/yr
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eqs. 10, 15
- planner_read: text
- notes: Mdot_w = 4 f_c mdot sigma^4/(eta c G) (Eq. 11).

### zk12_momentum_boost
- quantity: outflow momentum rate
- form: Pdot_out ~ 20 sigma200^(-2/3) l^(1/6) L_Edd/c
- constants: 20; exponent -2/3 as printed
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Zubovas & King 2012, arXiv:1201.0866
- locator: Eq. 18
- planner_read: text

### king03_msigma
- quantity: momentum-driven M-sigma, 2003 form
- form: M_BH = (f_g kappa/(2 pi G^2)) sigma^4 ~ 1.5e8 sigma200^4 Msun
- constants: 1.5e8 Msun; 1/(2 pi)
- units: Msun
- scatter: none given
- valid: not stated
- source: King 2003, arXiv:astro-ph/0308342
- locator: abstract and main equation
- planner_read: text

### king05_msigma
- quantity: momentum-driven M-sigma, 2005 form
- form: M_sigma = f_g kappa sigma^4/(pi G^2)
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: King 2005, arXiv:astro-ph/0511034
- locator: momentum-shell section
- planner_read: text

### silk_rees98_msigma
- quantity: energy-driven sigma^5 limit
- form: M_bh > alpha sigma^5 kappa/(G^2 c) = 8e8 gamma (sigma/500 km/s)^5 Msun
- constants: 8e8 Msun; gamma^-1 = 32 pi^3 f_w/f_gas ~ 1
- units: Msun
- scatter: none given
- valid: not stated
- source: Silk & Rees 1998, arXiv:astro-ph/9801013
- locator: text
- planner_read: text
- notes: The second form is M = sigma^5 kappa/(4 pi G^2 c). Symbol alpha in the printed line is not the same as a fitted slope; the line is recorded as printed.

### mqt05_momentum_luminosity
- quantity: Eddington-like luminosity for momentum-driven winds
- form: L_M = 4 f_g c sigma^4/G
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Murray, Quataert & Thompson 2005, arXiv:astro-ph/0406070
- locator: main equation
- planner_read: text

### mqt05_msigma
- quantity: M-sigma from dust-driven momentum limit
- form: M_BH ~ f_g kappa sigma^4/(pi G^2 Gamma) ~ 2e8 f_g0.1 Gamma^-1 sigma200^4 Msun
- constants: 2e8 Msun
- units: Msun
- scatter: none given
- valid: not stated
- source: Murray et al. 2005, arXiv:astro-ph/0406070
- locator: Eq. 43
- planner_read: text

### fabian12_msigma_energy
- quantity: review forms of the force-balance masses
- form: M ~ f sigma^5 sigma_T/(4 pi G^2 m_p c); momentum form M = f sigma^4 sigma_T/(pi G^2 m_p)
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Fabian 2012 (review), arXiv:1204.4114
- locator: feedback section
- planner_read: text
- notes: f = gas fraction.

### costa14_critical_masses
- quantity: momentum and energy critical masses
- form: M_momentum = f kappa sigma^4/(pi G^2); eps L_Edd = 44 f sigma^5/G (energy-driven), M_energy = 11 f kappa sigma^5/(eps pi G^2 c)
- constants: 44, 11
- units: cgs
- scatter: none given
- valid: not stated
- source: Costa, Sijacki & Haehnelt 2014, arXiv:1406.2691
- locator: Eqs. near 17, 18
- planner_read: text

### costa14_cooling_radius
- quantity: inverse-Compton cooling radius
- form: R_cool ~ (v_sh/1000 km/s)^-1 (M_BH/1e8 Msun)(L/L_Edd) kpc
- constants: none (exact rationals in form)
- units: kpc
- scatter: none given
- valid: not stated
- source: Costa et al. 2014, arXiv:1406.2691
- locator: Eq. 30
- planner_read: text

### fgq12_shock_temperature
- quantity: wind shock temperature
- form: T_sh = 3 mu m_p v^2/(16 k) ~ 1.2e10 K (v/30000 km/s)^2
- constants: 3/16; 1.2e10 K
- units: cgs
- scatter: none given
- valid: not stated
- source: Faucher-Giguere & Quataert 2012, arXiv:1204.2547
- locator: Eq. 4
- planner_read: text

### fgq12_compton_time_relativistic
- quantity: Compton time, relativistic electrons
- form: t_Comp ~ 2e7 yr (R/kpc)^2 (L/1e46 erg/s)^-1 (v_in/30000 km/s)^-2
- constants: 2e7 yr
- units: yr
- scatter: none given
- valid: not stated
- source: Faucher-Giguere & Quataert 2012, arXiv:1204.2547
- locator: Eq. 15
- planner_read: text

### fgq12_compton_time_nonrelativistic
- quantity: Compton time, non-relativistic
- form: t_Comp = (3 pi/2) m_e c^2 R^2/(sigma_T L) ~ 2e8 yr (R/kpc)^2 (L/1e46)^-1
- constants: none (exact rationals in form)
- units: yr
- scatter: none given
- valid: not stated
- source: Faucher-Giguere & Quataert 2012, arXiv:1204.2547
- locator: Eq. 22
- planner_read: text

### fgq12_momentum_boost
- quantity: energy-conserving momentum boost
- form: Mdot_s v_s^2 ~ (1/2) Mdot_in v_in^2; Pdot_s/Pdot_in ~ (1/2) v_in/v_s
- constants: 1/2
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Faucher-Giguere & Quataert 2012, arXiv:1204.2547
- locator: Eqs. 37, 38
- planner_read: text
- notes: Energy conservation when cooling time is long against flow time; two-temperature effect for v_in >~ 1e4 km/s.

### sdh05_accretion
- quantity: Bondi-Hoyle rate with constant multiplier, Eddington cap
- form: Mdot_B = 4 pi alpha G^2 M^2 rho/(c_s^2+v^2)^(3/2); Mdot_Edd = 4 pi G M m_p/(eps_r sigma_T c); Mdot = min(Mdot_Edd, Mdot_B)
- constants: alpha not printed as a number here; eps_r = 0.1
- units: cgs
- scatter: none given
- valid: not stated
- source: Springel, Di Matteo & Hernquist 2005, arXiv:astro-ph/0411108
- locator: Eqs. 30, 31, 33
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1
- notes: alpha = 100 is stated by EAGLE, Booth & Schaye and Dubois 2012 (see sdh05_alpha).

### sdh05_alpha
- quantity: value of the Springel multiplier as stated later
- form: alpha = 100
- constants: 100
- units: dimensionless
- scatter: none given
- valid: not stated
- source: as stated by Schaye et al. 2015, which cites Springel et al. 2005, arXiv:1407.7040
- locator: section 4.6.2
- planner_read: text

### sdh05_feedback
- quantity: thermal feedback efficiency and seed
- form: E = eps_f eps_r Mdot c^2, eps_r = 0.1, eps_f ~ 0.05 (0.5% of accreted rest mass); seed ~1e5 Msun
- constants: 0.05; 1e5 Msun
- units: Msun
- scatter: none given
- valid: not stated
- source: Springel, Di Matteo & Hernquist 2005, arXiv:astro-ph/0411108
- locator: Eq. 34, text
- planner_read: text

### dsh05_parameters
- quantity: merger-simulation parameters
- form: f = 0.05 of radiated energy, eta = 0.1, about 0.5% of accreted rest mass
- constants: 0.05, 0.1
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Di Matteo, Springel & Hernquist 2005, arXiv:astro-ph/0502199
- locator: methods
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1

### bs09_accretion
- quantity: Bondi-Hoyle rate
- form: mdot_accr = alpha 4 pi G^2 m^2 rho/(c_s^2+v^2)^(3/2); mdot_BH = mdot_accr (1 - eps_r)
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Booth & Schaye 2009, arXiv:0904.2572
- locator: Eq. 1 and growth rule
- planner_read: text

### bs09_boost
- quantity: density-dependent boost
- form: alpha = 1 for n_H < n* = 0.1 cm^-3, else (n_H/n*)^beta, beta = 2
- constants: n* = 0.1 cm^-3; beta = 2 (fiducial, per text and Table)
- units: cm^-3
- scatter: none given
- valid: not stated
- source: Booth & Schaye 2009, arXiv:0904.2572
- locator: Eq. 4; appendix text
- planner_read: text

### bs09_feedback
- quantity: feedback energy, efficiencies
- form: E_feed = eps_f eps_r mdot_BH c^2 dt; eps_r = 0.1, eps_f = 0.15
- constants: 0.15, 0.1
- units: cgs
- scatter: none given
- valid: not stated
- source: Booth & Schaye 2009, arXiv:0904.2572
- locator: Eq. 6
- planner_read: text

### bs09_heating_threshold
- quantity: see the source
- form: E_crit = n_heat m_g k_B dT_min/((gamma-1) mu m_H); dT_min = 1e8 K, n_heat = 1, mu = 0.58
- constants: 1e8 K, 1, 0.58
- units: cgs
- scatter: none given
- valid: not stated
- source: Booth & Schaye 2009, arXiv:0904.2572
- locator: Eq. 7
- planner_read: text

### bs09_seed
- quantity: seed and halo threshold
- form: m_seed = 1e-3 m_g in halos of at least 100 dark-matter particle masses
- constants: 1e-3, 100
- units: gas and DM particle masses
- scatter: none given
- valid: not stated
- source: Booth & Schaye 2009, arXiv:0904.2572
- locator: seeding section
- planner_read: text

### sijacki07_mode_switch
- quantity: quasar/radio mode threshold
- form: radio (bubble) mode for Mdot_BH/Mdot_Edd < 1e-2; quasar thermal mode above with eps_f = 5%
- constants: 1e-2; 0.05
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Sijacki et al. 2007, arXiv:0705.2238
- locator: section 2
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.05

### sijacki07_bubble
- quantity: radio bubble radius and normalisations
- form: R_bub = R0 ((E_bub/E0)/(rho/rho0))^(1/5); eps_m = 1, R0 = 30 h^-1 kpc, E0 = 5e60 erg, rho0 = 1e6 h^2 Msun kpc^-3
- constants: as in form
- units: as in form
- scatter: none given
- valid: not stated
- source: Sijacki et al. 2007, arXiv:0705.2238
- locator: Eq. 5 and parameter text
- planner_read: text
- notes: E_bub = eps_m eps_r c^2 dM_BH (Eq. 4).

### sijacki07_seed
- quantity: seed rule
- form: seed 1e5 h^-1 Msun in halos above 5e10 h^-1 Msun
- constants: 1e5; 5e10
- units: h^-1 Msun
- scatter: none given
- valid: not stated
- source: Sijacki et al. 2007, arXiv:0705.2238
- locator: section 2
- planner_read: text

### tng_mode_threshold
- quantity: thermal/kinetic mode threshold
- form: thermal if Mdot_Bondi/Mdot_Edd >= chi, chi = min[chi0 (M_BH/1e8 Msun)^beta, 0.1]
- constants: cap 0.1; chi0 = 0.002, beta = 2.0 (fiducial table)
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Weinberger et al. 2017, arXiv:1607.03486
- locator: Eqs. 1, 5
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.002, 2.0
- notes: chi0 and beta read from the fiducial-parameter table.

### tng_seed
- quantity: seeding
- form: seed 8e5 h^-1 Msun in FoF halos above 5e10 h^-1 Msun
- constants: 8e5; 5e10
- units: h^-1 Msun
- scatter: none given
- valid: not stated
- source: Weinberger et al. 2017, arXiv:1607.03486
- locator: parameter table
- planner_read: text

### tng_kinetic_energy_threshold
- quantity: minimum energy for a kinetic injection
- form: E_inj,min = f_re (1/2) sigma_DM^2 m_enc, f_re = 20
- constants: f_re = 20 (fiducial table)
- units: cgs
- scatter: none given
- valid: not stated
- source: Weinberger et al. 2017, arXiv:1607.03486
- locator: Eq. 13
- planner_read: text

### tng_fiducial_efficiencies
- quantity: efficiencies
- form: eps_f,high = 0.1 with eps_r = 0.2; eps_f,kin = min(rho/(f_thresh rho_SF), 0.2), f_thresh = 0.05
- constants: 0.1, 0.2, 0.2, 0.05
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Weinberger et al. 2017, arXiv:1607.03486
- locator: Eqs. 7-9
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1

### eagle_accretion
- quantity: viscosity-limited accretion
- form: mdot_accr = mdot_Bondi min(C_visc^-1 (c_s/V_phi)^3, 1), capped at Eddington
- constants: none (exact rationals in form)
- units: G=c=1 unless stated
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: Eq. 9
- planner_read: text
- notes: No density boost.

### eagle_parameters
- quantity: calibration parameters
- form: (C_visc, dT_AGN): Ref (2 pi, 10^8.5 K); Recal (2 pi 1e3, 1e9 K); AGNdT9 (2 pi 1e2, 1e9 K)
- constants: as in form
- units: K
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: Table 3
- planner_read: text

### eagle_efficiencies
- quantity: feedback efficiency
- form: energy rate eps_f eps_r mdot_accr c^2 with eps_f = 0.15, eps_r = 0.1 (product 0.015)
- constants: 0.15, 0.1
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: section 4.6.4
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.15

### eagle_seed
- quantity: seeding
- form: BH of subgrid mass 1e5 Msun/h in halos above 1e10 Msun/h
- constants: 1e5; 1e10
- units: Msun/h
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: section 4.6.1
- planner_read: text

### eagle_merge
- quantity: merger rule
- form: merge if separation < h_BH and < 3 softening lengths and v_rel < (G m_BH/h_BH)^(1/2) of the more massive
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: section 4.6.3
- planner_read: text

### eagle_reposition
- quantity: repositioning rule
- form: BHs with mass < 100 m_g move to the neighbour with lowest potential if its relative speed is below 0.25 c_s and distance below 3 softening lengths
- constants: 100, 0.25, 3
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Schaye et al. 2015 (EAGLE), arXiv:1407.7040
- locator: section 4.6.1
- planner_read: text

### rg15_viscous_time
- quantity: viscous time of the circularised gas
- form: t_visc = C_visc r_circ/v_circ = C_visc G M_BH V_phi^3/c_s^6
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Rosas-Guevara et al. 2015, arXiv:1312.0598
- locator: viscous-time equations
- planner_read: text

### rg15_vphi
- quantity: gas rotation speed around the sink
- form: V_phi = |sum_i (r_i x v_i) m_i W(r_i,h)/(rho h)|
- constants: none (exact rationals in form)
- units: as printed
- scatter: none given
- valid: not stated
- source: Rosas-Guevara et al. 2015, arXiv:1312.0598
- locator: Eq. 16
- planner_read: text

### simba_torque
- quantity: torque-limited rate
- form: Mdot_T = eps_T f_d^(5/2) (M_BH/1e8)^(1/6) (M_enc(R0)/1e9) (R0/100 pc)^(-3/2) (1 + f0/f_gas)^-1 Msun/yr; f0 = 0.31 f_d^2 (M_d/1e9)^(-1/3); eps_T = eps_m alpha_T, alpha_T = 5, eps_m = 0.1
- constants: 0.31, 5, 0.1; R0 encloses 256 gas elements, <= 2 h^-1 kpc
- units: Msun, pc
- scatter: none given
- valid: cold gas T < 1e5 K
- source: Dave et al. 2019 (SIMBA), arXiv:1901.10203
- locator: Eqs. 4 and text
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1

### simba_bondi
- quantity: hot-gas Bondi rate and total
- form: Mdot_B = eps_m 4 pi G^2 M^2 rho/(v^2+c_s^2)^(3/2), v = 0; Mdot_BH = (1-eta)(Mdot_T + Mdot_B), eta = 0.1; caps 3 x Eddington (torque), 1 x Eddington (Bondi)
- constants: 0.1, 0.1, 3
- units: cgs
- scatter: none given
- valid: hot gas T > 1e5 K
- source: Dave et al. 2019 (SIMBA), arXiv:1901.10203
- locator: Eqs. 5, 6
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1, 0.1

### simba_wind_velocity
- quantity: radiative and jet wind speeds
- form: v_EL = 500 + 500 (log M_BH - 6)/3 km/s; v_jet = v_EL + 7000 log(0.2/f_Edd) km/s, increase capped at 7000; jet needs M_BH > 10^7.5 Msun and low f_Edd
- constants: 500, 7000, 0.2, 10^7.5
- units: km/s; M in Msun
- scatter: none given
- valid: jet full speed for f_Edd <~ 0.02
- source: Dave et al. 2019 (SIMBA), arXiv:1901.10203
- locator: Eqs. 7, 8
- planner_read: text

### simba_momentum_and_seed
- quantity: momentum input and seeding
- form: Pdot_out = 20 L/c, L = 0.1 Mdot c^2; seed 1e4 Msun/h when M* > 3e5 M_seed; merge within R0 if v_rel < 3 x mutual escape speed
- constants: 20, 1e4, 3e5, 3
- units: as in form
- scatter: none given
- valid: not stated
- source: Dave et al. 2019 (SIMBA), arXiv:1901.10203
- locator: Eq. 10 and text
- planner_read: text

### simba_xray_gas_fraction
- quantity: gas-fraction threshold for X-ray heating
- form: X-ray heating only if f_gas < 0.2 (and jet mode)
- constants: 0.2
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Dave et al. 2019 (SIMBA), arXiv:1901.10203
- locator: section 2.3.2
- planner_read: text

### aa17_torque
- quantity: torque-limited accretion
- form: Mdot_T = eps_T f_d^(5/2) (M_BH/1e8)^(1/6) (M_d(R0)/1e9) (R0/100 pc)^(-3/2) (1 + f0/f_gas)^-1 Msun/yr; f0 = 0.31 f_d^2 (M_d/1e9)^(-1/3)
- constants: 0.31; fiducial eps_T = 0.5 (aa17_parameters)
- units: Msun, pc
- scatter: none given
- valid: not stated
- source: Angles-Alcazar et al. 2017, arXiv:1603.08007
- locator: Eqs. 2, 5
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.5

### aa17_parameters
- quantity: fiducial normalisation and aperture
- form: eps_T = 0.5; R0 encloses 256 gas particles, at most 2 h^-1 kpc
- constants: 0.5, 256, 2
- units: h^-1 kpc comoving
- scatter: none given
- valid: not stated
- source: Angles-Alcazar et al. 2017, arXiv:1603.08007
- locator: section 2
- planner_read: text

### aa17_wind_loading
- quantity: wind momentum and energy loading
- form: p_b = (v_out/(eta c))(1-f_m)/f_m; eps_k = (1/(2 eta))(v_out/c)^2 (1-f_m)/f_m
- constants: none (exact rationals in form)
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Angles-Alcazar et al. 2017, arXiv:1603.08007
- locator: Eqs. 7, 8
- planner_read: text

### hq11_torque_alpha
- quantity: gravitational-torque rate, original form
- form: Mdot = alpha(eta_K) f_d^(5/2) M8^(1/6) M_d9 R100^(-3/2) (1 + f0/f_gas)^-1 Msun/yr
- constants: normalisation 5 as stated by Dave et al. 2019
- units: as aa17_torque
- scatter: none given
- valid: not stated
- source: Hopkins & Quataert 2011, arXiv:1007.2647
- locator: summary equation
- planner_read: text

### dubois12_boost
- quantity: boosted Bondi with Eddington cap
- form: alpha = (rho/rho0)^2 for rho > rho0 = 0.1 H cm^-3, else 1; eps_r = 0.1
- constants: 0.1 H cm^-3, 2, 0.1
- units: H cm^-3
- scatter: none given
- valid: not stated
- source: Dubois et al. 2012, arXiv:1108.0110
- locator: section 2.1.2
- planner_read: text

### dubois12_modes
- quantity: mode switch and efficiencies
- form: quasar (thermal) mode for chi = Mdot/Mdot_Edd > 0.01 with eps_f = 0.15; radio (jet) mode below with eps_f = 1
- constants: 0.01, 0.15, 1
- units: dimensionless
- scatter: none given
- valid: not stated
- source: Dubois et al. 2012, arXiv:1108.0110
- locator: section 2.1.3
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.01

### dubois12_jet
- quantity: jet speed and seed
- form: u_J = (2 eps_f eps_r/eta_load)^(1/2) c (~9487 km/s for eps_f = 1, eta_load = 100); seed 1e5 Msun
- constants: 100, 1e5
- units: km/s; Msun
- scatter: none given
- valid: not stated
- source: Dubois et al. 2012, arXiv:1108.0110
- locator: Eq. near 11; section 2.1.1
- planner_read: text
- notes: eta_load is the printed mass-loading factor.

### dubois14_horizon_agn
- quantity: Horizon-AGN values
- form: seed 1e5 Msun; BHs not formed within 50 kpc of another; eps_r = 0.1; quasar eps_f = 0.15; radio jet speed 1e4 km/s with eps_f = 1
- constants: as in form
- units: as in form
- scatter: none given
- valid: not stated
- source: Dubois et al. 2014, arXiv:1402.1165
- locator: section 2.1.3
- planner_read: text

### romulus_accretion
- quantity: accretion with rotation support
- form: Mdot = alpha pi (GM)^2 rho/(v_bulk^2+c_s^2)^(3/2) if v_bulk > v_theta, else alpha pi (GM)^2 rho c_s/(v_theta^2+c_s^2)^2
- constants: alpha = density-dependent boost
- units: cgs
- scatter: none given
- valid: not stated
- source: Tremmel et al. 2017 (ROMULUS), arXiv:1607.02151
- locator: Eqs. 6, 7
- planner_read: text
- notes: Prefactor pi, not 4 pi, as printed.

### romulus_parameters
- quantity: calibrated parameters and seed
- form: boost slope beta = 2.0, eps_f = 0.02; seed 1e6 Msun
- constants: 2.0, 0.02, 1e6
- units: Msun
- scatter: none given
- valid: not stated
- source: Tremmel et al. 2017 (ROMULUS), arXiv:1607.02151
- locator: parameter search; seeding section
- planner_read: text

### romulus_dynamical_friction
- quantity: unresolved dynamical friction on a sink
- form: a_DF = -4 pi G^2 M m_a ln(Lambda) (v_BH/v_BH^3) integral_0^v_BH dv v^2 f(v)
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Tremmel et al. 2017 (ROMULUS), arXiv:1607.02151
- locator: Eq. 2
- planner_read: text
- notes: Chandrasekhar form;

### ostriker99_force
- quantity: gaseous dynamical friction
- form: F_df = -(4 pi (G M_p)^2 rho0/V^2) I
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Ostriker 1999, arXiv:astro-ph/9810324
- locator: Eq. 12 region
- planner_read: text
- notes: Mach = V/c_s.

### ostriker99_subsonic
- quantity: subsonic factor
- form: I = (1/2) ln((1+M)/(1-M)) - M
- constants: none (exact rationals in form)
- units: M = Mach number
- scatter: none given
- valid: M < 1, (c_s - V) t > r_min, (c_s + V) t < r_max
- source: Ostriker 1999, arXiv:astro-ph/9810324
- locator: Eq. 14
- planner_read: text

### ostriker99_supersonic
- quantity: supersonic factor
- form: I = (1/2) ln(1 - 1/M^2) + ln(V t/r_min)
- constants: none (exact rationals in form)
- units: M = Mach number
- scatter: none given
- valid: M > 1, V t - c_s t > r_min, medium larger than V t + c_s t
- source: Ostriker 1999, arXiv:astro-ph/9810324
- locator: Eq. 15
- planner_read: text

### vhm03_seed
- quantity: Pop III seeds (name and locator)
- form: seed mass 150 Msun in rare peaks at z = 20
- constants: 150 Msun
- units: Msun
- scatter: none given
- valid: not stated
- source: Volonteri, Haardt & Madau 2003, arXiv:astro-ph/0207276
- locator: section 3.1
- planner_read: text
- notes: Names-only item.

### ln06_seed
- quantity: direct-collapse seeds (name and locator)
- form: seed mass about 1e5 Msun
- constants: 1e5 Msun
- units: Msun
- scatter: none given
- valid: not stated
- source: Lodato & Natarajan 2006, arXiv:astro-ph/0606159
- locator: abstract
- planner_read: text
- notes: Names-only item.

### eddington_rate
- quantity: Eddington accretion rate with radiative efficiency
- form: Mdot_Edd = 4 pi G M m_p/(eps_r sigma_T c); eps_r = 0.1
- constants: eps_r = 0.1
- units: cgs
- scatter: none given
- valid: not stated
- source: Dubois et al. 2012, arXiv:1108.0110
- locator: Eq. 7
- planner_read: text
- notes: Other conventions: yn14_mdot_edd (10 L/c^2), mhd14 (16 L_E/c^2), ohsuga02 (L_E/c^2).

### tng_bondi
- quantity: Bondi rate without relative velocity or boost
- form: Mdot_Bondi = 4 pi G^2 M^2 rho/c_s^3
- constants: none (exact rationals in form)
- units: cgs
- scatter: none given
- valid: not stated
- source: Weinberger et al. 2017, arXiv:1607.03486
- locator: Eq. 2
- planner_read: text

### johnson20_ring_visibility
- quantity: visibility of a thin ring
- form: V(u) = J0(pi d u)
- constants: none (exact rationals in form)
- units: d angular diameter in rad, u baseline in wavelengths
- scatter: none given
- valid: not stated
- source: Johnson et al. 2020, arXiv:1907.04329
- locator: Eq. 16
- planner_read: text

### poutanen20_exact_bending
- quantity: exact bending integral
- form: psi = integral_R^inf (dr/r^2) [1/b^2 - (1/r^2)(1 - R_S/r)]^(-1/2)
- constants: none (exact rationals in form)
- units: any length
- scatter: none given
- valid: not stated
- source: Poutanen 2020, arXiv:1909.05732
- locator: Eq. 6 region
- planner_read: text
- notes: b = R sin alpha/(1 - R_S/R)^(1/2).
