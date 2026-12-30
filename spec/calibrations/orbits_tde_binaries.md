# Planner records: orbits tde binaries

The rules for this file are in `spec/calibrations/README.md`. A record gives what the planner read.
It is not yet a value of the library: a task reads the source again before it uses a record.

### gravity20_schwarzschild_precession
- quantity: Schwarzschild (1PN) pericentre advance per orbit, with test parameter f_SP
- form: dphi = f_SP * 3*pi*R_S/(a*(1-e^2)) = f_SP * 6*pi*G*M/(c^2*a*(1-e^2)); R_S=2GM/c^2, a semi-major axis, e eccentricity
- constants: f_SP(GR)=1; S2 value f_SP*12.1 arcmin; measured f_SP=1.10 (sd 0.19)
- units: radians per orbit
- scatter: none given
- valid: test-particle 1PN orbit; S2
- source: GRAVITY Collaboration 2020, A&A, arXiv:2004.07187
- locator: Eq. 1; Eq. C.3; Table E.1
- planner_read: text
- notes: Table E.1 also lists an MCMC error 0.21 for f_SP. 2018 paper Eq. 2 prints the same advance and says about 12 arcmin for S2.

### gravity18_schwarzschild_precession
- quantity: Pericentre advance per orbit (second source)
- form: dphi = 3*pi*R_S/(a*(1-e^2))
- constants: 3*pi; S2 about 12 arcmin
- units: radians per orbit
- scatter: none given
- valid: 1PN
- source: GRAVITY Collaboration 2018, A&A, arXiv:1807.09409
- locator: Eq. 2
- planner_read: text

### gravity20_1pn_acceleration
- quantity: 1PN test-particle acceleration used in the S2 orbit fit
- form: a_vec = -G*M*r_vec/r^3 + f_SP*(G*M/(c^2*r^2))*[(4*G*M/r - v^2)*r_vec/r + 4*rdot*v_vec]; rdot = dr/dt, v=|v_vec|
- constants: 4, 1, 4; f_SP=1 in GR
- units: SI
- scatter: none given
- valid: spin and quadrupole terms omitted (O[J], O[Q2])
- source: GRAVITY Collaboration 2020, A&A, arXiv:2004.07187
- locator: Eq. C.1
- planner_read: text
- notes: PDF coordinates gauge not stated on this line.

### gravity20_ppn_acceleration
- quantity: 1PN acceleration in PPN form
- form: 1PN part = (G*M/(c^2*r^2))*[(2*(gamma+beta)*G*M/r - gamma*v^2)*r_vec/r + 2*(1+gamma)*rdot*v_vec]; gamma, beta PPN parameters
- constants: GR: gamma=1, beta=1; (2+2*gamma-beta)/3 = 1.10 (sd 0.19) measured
- units: SI
- scatter: none given
- valid: test particle
- source: GRAVITY Collaboration 2020, A&A, arXiv:2004.07187
- locator: Eq. C.2, C.4
- planner_read: text

### will14_1pn_two_body
- quantity: 1PN relative two-body acceleration (post-Newtonian equation of motion)
- form: a_vec(rel) = -m*n/r^2 + (m/r^2)*[ {(4+2*eta)*m/r - (1+3*eta)*v^2 + (3/2)*eta*rdot^2}*n + (4-2*eta)*rdot*v_vec ]; m=m1+m2, eta=m1*m2/m^2, n=unit separation vector
- constants: (4+2 eta), (1+3 eta), 3/2, (4-2 eta)
- units: G=c=1
- scatter: none given
- valid: general relativity; 1PN only (2.5PN radiation term is Eq. 80)
- source: Will 2014, Living Reviews in Relativity, arXiv:1403.7377
- locator: Eq. 79 (with Eq. 78)
- planner_read: text
- notes: the overall factor m/r^2 comes from Eq. 78 (A_1PN is relative to the Newtonian term; take the factor from Eq. 78 of the paper). eta->0 reduces to GRAVITY Eq. C.1 with G=c=1.

### mamw10_in_plane_precession
- quantity: Per-orbit advance of pericentre from Schwarzschild, frame-dragging and quadrupole terms
- form: d_varpi = A_S - 2*A_J*cos(i) - (1/2)*A_Q*(1-3*cos(i)^2); i = inclination of orbit to the SBH equator
- constants: coefficients 1, -2, -1/2
- units: radians per orbit
- scatter: none given
- valid: orbit-averaged, lowest order
- source: Merritt, Alexander, Mikkola & Will 2010, arXiv:0911.4718
- locator: Eq. 5
- planner_read: text
- notes: A_S, A_J, A_Q are the next blocks.

### mamw10_amplitude_schwarzschild
- quantity: Schwarzschild precession amplitude A_S
- form: A_S = (6*pi/c^2)*G*M/((1-e^2)*a)
- constants: 6*pi; numeric 12.4 arcmin*(1-e^2)^-1*atilde^-1 as printed
- units: radians per orbit; atilde is the paper scaled semi-major axis
- scatter: none given
- valid: 1PN
- source: Merritt, Alexander, Mikkola & Will 2010, arXiv:0911.4718
- locator: Eq. 6a
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 12.4
- notes: Take the definition of atilde from the paper before using the numeric form.

### mamw10_amplitude_lense_thirring
- quantity: Frame-dragging (Lense-Thirring) amplitude A_J
- form: A_J = (4*pi*chi/c^3)*[G*M/((1-e^2)*a)]^(3/2); chi = c*J/(G*M^2)
- constants: 4*pi; numeric 0.115 arcmin*(1-e^2)^(-3/2)*chi*atilde^(-3/2)
- units: radians per orbit
- scatter: none given
- valid: lowest order in spin
- source: Merritt, Alexander, Mikkola & Will 2010, arXiv:0911.4718
- locator: Eq. 6b; nodal advance d_Omega = A_J - A_Q*cos(i), Eq. 8
- planner_read: text
- notes: Nodal precession per orbit about the spin axis is Eq. 8.

### mamw10_amplitude_quadrupole
- quantity: Quadrupole amplitude A_Q for a Kerr hole (no-hair relation)
- form: A_Q = (3*pi*chi^2/c^4)*[G*M/((1-e^2)*a)]^2; Q = -J^2/(c*M)
- constants: 3*pi; numeric 1.19e-3 arcmin*(1-e^2)^-2*chi^2*atilde^-2
- units: radians per orbit
- scatter: none given
- valid: Q from the no-hair relation
- source: Merritt, Alexander, Mikkola & Will 2010, arXiv:0911.4718
- locator: Eq. 6c; Q relation
- planner_read: text

### gravity18_redshift_terms
- quantity: Total redshift expansion: Roemer, special-relativistic (transverse Doppler) and gravitational terms
- form: z = dlambda/lambda = B0 + B0.5*beta + B1*beta^2 + O(beta^3); beta=v/c; B1 = B1_tD + B1_gr with equal parts 1/2 and 1/2
- constants: B1=1 = 0.5+0.5; S2 pericentre beta=2.55e-2 (7650 km/s)
- units: dimensionless
- scatter: none given
- valid: see the source
- source: GRAVITY Collaboration 2018, A&A, arXiv:1807.09409
- locator: Eq. 1 and following text
- planner_read: text
- notes: Text: the beta^2 term is about 200 km/s at pericentre and 6 km/s at apocentre. Test form z_tot = z_K + f*(z_GR - z_K), measured f=0.90 with stat. 0.09 (and a systematic error given in the paper).

### transverse_doppler_redshift_weak_field
- quantity: Transverse Doppler plus gravitational redshift to order beta^2
- form: z = v^2/(2*c^2) + G*M/(r*c^2)
- constants: 1/2, 1
- units: dimensionless
- scatter: none given
- valid: weak field
- source: GRAVITY Collaboration 2018, A&A, arXiv:1807.09409
- locator: Section 2 (definition of B1 terms)
- planner_read: derived (no source text; from the definition)
- notes: Derivation: special relativity gives gamma-1 = v^2/(2c^2) for the transverse part; Schwarzschild static clock gives (1-2GM/rc^2)^(-1/2)-1 = GM/(rc^2).

### gravity18_roemer_delay
- quantity: Roemer (light travel) delay and its first-order inversion
- form: t_obs = t_em + x(t_em)/c ; x(t_em)/c ~ (x(t_obs)/c)*(1 - v_x(t_obs)/c); x = line-of-sight coordinate, v_x = dx/dt
- constants: none
- units: time
- scatter: none given
- valid: delay varies by about 8 days over the orbit
- source: GRAVITY Collaboration 2018, A&A, arXiv:1807.09409
- locator: Appendix A.7, Eqs. A.1, A.2
- planner_read: text
- notes: Sign convention of x is the paper coordinate (positive delays the signal).

### stone_metzger16_tidal_radius
- quantity: Tidal disruption radius
- form: r_t = R_star*(M/M_star)^(1/3); beta = r_t/r_p (penetration factor)
- constants: 1/3
- units: any consistent length
- scatter: none given
- valid: order-of-magnitude
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Eq. 7
- planner_read: text

### gezari21_tidal_radius_eta
- quantity: Tidal radius with a structure factor eta
- form: R_T = R_star*(eta^2*M/M_star)^(1/3)
- constants: eta ~ 1 (structure factor)
- units: length
- scatter: none given
- valid: review
- source: Gezari 2021, ARA&A, arXiv:2104.14580
- locator: Eq. 2
- planner_read: text

### stone_metzger16_hills_mass
- quantity: Newtonian (Schwarzschild radius) Hills mass
- form: M_H^(2/3) = R_star*c^2/(2*G*M_star^(1/3))
- constants: 2/3, 1/2
- units: SI
- scatter: none given
- valid: r_t = r_S criterion; non-spinning
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772 (Hills 1975)
- locator: text after Eq. 7
- planner_read: text

### kesden12_spin_hills_mass
- quantity: Effect of black hole spin on the Hills mass (name with locator only)
- form: no closed formula recorded
- constants: 7e8 Msun: maximum disrupting mass for solar-like stars quoted for high spin
- units: Msun
- scatter: none given
- valid: solar-like stars
- source: Kesden 2012, Phys. Rev. D, arXiv:1109.6329
- locator: Abstract
- planner_read: text

### stone13_energy_spread_frozen_tidal
- quantity: Specific energy spread frozen at the tidal radius
- form: d_eps = k*G*M*R_star/R_t^2 ; R_t = R_star*(M/M_star)^(1/3)
- constants: k = order-unity constant depending on structure and spin
- units: J/kg
- scatter: none given
- valid: parabolic disruption
- source: Stone, Sari & Loeb 2013, MNRAS, arXiv:1210.3374
- locator: Eqs. 1, 3
- planner_read: text
- notes: Eq. 2 is the older form with R_p in place of R_t (beta^2 dependence); Eq. 3 is the paper result (no strong beta dependence).

### stone_metzger16_energy_spread
- quantity: Energy spread used for rate work
- form: d_eps = G*M*R_star/r_t^2
- constants: 1
- units: J/kg
- scatter: none given
- valid: order of magnitude
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Eq. 22
- planner_read: text

### gezari21_fallback_time
- quantity: Fallback time of the most bound debris, 0.11 yr form
- form: t_fb = 2*pi*G*M*(2E)^(-3/2) = (pi/M_star)*(M*R_star^3/(2G))^(1/2) = 0.11 yr * r_star^(3/2)*M6^(1/2)*m_star^-1
- constants: 0.11 yr
- units: yr; M6=M/1e6 Msun; r_star, m_star solar
- scatter: none given
- valid: E = G M R/R_t^2
- source: Gezari 2021, ARA&A, arXiv:2104.14580
- locator: Eq. 4
- planner_read: text
- notes: 0.11 yr is 40 d; the "41 days" figure is the exact evaluation (see derived block).

### fallback_time_exact
- quantity: Fallback time, exact from the energy spread
- form: t_fb = 2*pi*G*M/(2*d_eps)^(3/2) with d_eps = G*M*R/r_t^2, i.e. t_fb = (pi/M_star)*sqrt(M*R^3/(2G))
- constants: pi/sqrt(2)
- units: s
- scatter: none given
- valid: parabolic disruption, k=1
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Kepler third law
- planner_read: derived (no source text; from the definition)
- notes: Kepler period of orbit with binding energy d_eps. For M=1e6 Msun, solar star (IAU nominal GM and R): 3.5384e6 s = 40.95 d (computed).

### stone_metzger16_fallback_time
- quantity: Fallback time, 3.5e6 s form
- form: t_fall = 3.5e6 s * M6^(1/2)*m_star^-1*r_star^(3/2)
- constants: 3.5e6 s
- units: s
- scatter: none given
- valid: most bound debris
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Eq. 23
- planner_read: text
- notes: Stated prefactor accuracy about a factor of 2.

### stone_metzger16_peak_fallback_eddington
- quantity: Peak fallback rate in Eddington units
- form: Mdot_peak/Mdot_Edd = 133*eta_{-1}*M6^(-3/2)*m_star^2*r_star^(-3/2); eta_{-1}=eta/0.1
- constants: 133
- units: dimensionless
- scatter: none given
- valid: analytic estimate
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Eq. 24
- planner_read: text

### gezari21_peak_fallback_eddington
- quantity: Peak fallback rate in Eddington units with m-r relation folded in
- form: Mdot_peak/Mdot_Edd = 133*(eta/0.1)*M6^(-3/2)*m_star^(4/5)*(1-f_out)
- constants: 133, 4/5
- units: dimensionless
- scatter: none given
- valid: r_star ~ m_star^0.8 implied; f_out = outflow fraction
- source: Gezari 2021, ARA&A, arXiv:2104.14580
- locator: Eq. 6
- planner_read: text

### stone_metzger16_eddington_duration
- quantity: Duration of super-Eddington fallback
- form: t_edd = 6.6e7 s * eta_{-1}^(3/5)*M6^(-2/5)*m_star^(1/5)*r_star^(3/5)
- constants: 6.6e7, 3/5, -2/5, 1/5, 3/5
- units: s
- scatter: none given
- valid: t^(-5/3) decay from the peak
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: Eq. 25
- planner_read: text

### lodato09_fallback_rate
- quantity: Fallback rate from the energy distribution and the t^(-5/3) law (Rees 1988; Phinney 1989)
- form: dM/dT = ((2*pi*G*M)^(2/3)/3)*(dM/dE)*T^(-5/3); flat dM/dE gives t^(-5/3)
- constants: 2/3, 1/3, -5/3
- units: SI
- scatter: none given
- valid: late time / uniform dM/dE
- source: Lodato, King & Pringle 2009, MNRAS, arXiv:0810.1288
- locator: Eq. 2
- planner_read: text
- notes: This paper defines beta = R_p/R_t (inverse of the Stone/GRR convention). Text: Rees 1988 printed t^(-5/2), corrected by Phinney 1989.

### mass_radius_lower_main_sequence
- quantity: Main-sequence mass-radius relation used for TDE scalings
- form: R_star ~ M_star^0.8 (lower main sequence)
- constants: 0.8
- units: solar units
- scatter: none given
- valid: lower main sequence (M <~ Msun)
- source: Stone & Metzger 2016, MNRAS, arXiv:1410.7772
- locator: text near Eq. 23
- planner_read: text
- notes: No break exponent was found printed with this relation.

### tdemass_radius_relation
- quantity: Mass-radius relation of TDEmass
- form: R_star = 0.93*(M_star/Msun)^(8/9) Rsun
- constants: 0.93, 8/9
- units: Rsun, Msun
- scatter: none given
- valid: main sequence used in the model
- source: Ryu, Krolik & Piran 2020 (TDEmass), ApJ, arXiv:2007.13765
- locator: Eq. 3
- planner_read: text

### grr13_peak_rate
- quantity: Peak fallback rate scaling
- form: Mdot_peak = A_gamma*(M_h/1e6 Msun)^(-1/2)*(M_star/Msun)^2*(R_star/Rsun)^(-3/2) Msun/yr
- constants: exponents -1/2, 2, -3/2
- units: Msun/yr
- scatter: none given
- valid: polytropes gamma=4/3, 5/3
- source: see the source
- locator: Eq. A1
- planner_read: text

### grr13_peak_time_mass_slope
- quantity: Time of peak, mass lost and decay index scalings
- form: t_peak = B_gamma*(M_h/1e6)^(1/2)*(M_star)^(-1)*(R_star)^(3/2) yr; dM = C_gamma*M_star; n_inf = D_gamma
- constants: exponents 1/2, -1, 3/2
- units: yr, Msun
- scatter: none given
- valid: polytropes
- source: see the source
- locator: Eqs. A2-A4
- planner_read: text

### grr13_fit_a53
- quantity: Fitted function A_{5/3} of penetration factor beta
- form: A_{5/3}(b) = exp[(10.253-17.380*b+5.9988*b^2)/(1-0.46573*b-4.5066*b^2)], b = beta = r_t/r_p
- constants: 10.253, -17.380, 5.9988; 1, -0.46573, -4.5066
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.5<=beta<=2.5 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A5
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_a43
- quantity: Fitted function A_{4/3} of penetration factor beta
- form: A_{4/3}(b) = exp[(27.261-27.516*b+3.8716*b^2)/(1-3.2605*b-1.3865*b^2)], b = beta = r_t/r_p
- constants: 27.261, -27.516, 3.8716; 1, -3.2605, -1.3865
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.6<=beta<=4.0 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A6
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_b53
- quantity: Fitted function B_{5/3} of penetration factor beta
- form: B_{5/3}(b) = (-0.30908+1.1804*sqrt(b)-1.1764*b)/(1+1.3089*sqrt(b)-4.1940*b), b = beta = r_t/r_p
- constants: -0.30908, 1.1804, -1.1764; 1, 1.3089, -4.1940
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.5<=beta<=2.5 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A7
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_b43
- quantity: Fitted function B_{4/3} of penetration factor beta
- form: B_{4/3}(b) = (-0.38670+0.57291*sqrt(b)-0.31231*b)/(1-1.2744*sqrt(b)-0.90053*b), b = beta = r_t/r_p
- constants: -0.38670, 0.57291, -0.31231; 1, -1.2744, -0.90053
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.6<=beta<=4.0 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A8
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_c53
- quantity: Fitted function C_{5/3} of penetration factor beta
- form: C_{5/3}(b) = exp[(3.1647-6.3777*b+3.1797*b^2)/(1-3.4137*b+2.4616*b^2)], b = beta = r_t/r_p
- constants: 3.1647, -6.3777, 3.1797; 1, -3.4137, 2.4616
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.5<=beta<=0.9 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A9
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_c43
- quantity: Fitted function C_{4/3} of penetration factor beta
- form: C_{4/3}(b) = exp[(12.996-31.149*b+12.865*b^2)/(1-5.3232*b+6.4262*b^2)], b = beta = r_t/r_p
- constants: 12.996, -31.149, 12.865; 1, -5.3232, 6.4262
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.6<=beta<=1.85 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A10
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_d53
- quantity: Fitted function D_{5/3} of penetration factor beta
- form: D_{5/3}(b) = (-0.93653+11.109*b-38.161*b^2+50.418*b^3-22.965*b^4)/(1-8.6394*b+26.012*b^2-32.383*b^3+14.350*b^4), b = beta = r_t/r_p
- constants: -0.93653, 11.109, -38.161, 50.418, -22.965; 1, -8.6394, 26.012, -32.383, 14.350
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.5<=beta<=2.5 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A11
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### grr13_fit_d43
- quantity: Fitted function D_{4/3} of penetration factor beta
- form: D_{4/3}(b) = (-2.7332+6.9465*b-3.2743*b^2-0.84659*b^3+0.56254*b^4)/(1-2.3585*b+0.47593*b^2+0.96280*b^3-0.37996*b^4), b = beta = r_t/r_p
- constants: -2.7332, 6.9465, -3.2743, -0.84659, 0.56254; 1, -2.3585, 0.47593, 0.96280, -0.37996
- units: A: Msun/yr; B: yr; C, D: dimensionless
- scatter: none given
- valid: 0.6<=beta<=4.0 (disruption full beyond beta_d=1.85 for 4/3, 0.9 for 5/3)
- source: see the source
- locator: Appendix A, Eq. A12
- planner_read: text
- notes: gamma=5/3 polytrope for low-mass stars, 4/3 for higher-mass.

### ryu20_psi_bh
- quantity: Relativistic correction to the physical tidal radius, black hole part
- form: R_t = r_t*Psi_BH(M)*Psi_star(M_star); Psi_BH = 0.80 + 0.26*(M/1e6 Msun)^0.5
- constants: 0.80, 0.26, 0.5
- units: dimensionless
- scatter: none given
- valid: 1e5 <= M <= 5e7 Msun
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eqs. 3, 4
- planner_read: text

### ryu20_psi_star
- quantity: Stellar-structure correction to the tidal radius
- form: Psi_star = (1.47+exp[(M_star-0.669)/0.137])/(1+2.34*exp[(M_star-0.669)/0.137])
- constants: 1.47, 0.669, 0.137, 2.34
- units: M_star in Msun
- scatter: none given
- valid: main sequence, 0.15-3 Msun as simulated
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eq. 5
- planner_read: text

### ryu20_xi
- quantity: Energy-width correction Xi = dE/d_eps
- form: Xi ~ (1/Psi_BH)*2/(1+Psi_star^2)
- constants: 2, 1
- units: dimensionless
- scatter: none given
- valid: as above
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eq. 9
- planner_read: text

### ryu20_xi_bh
- quantity: Black hole part of Xi (Paper I)
- form: Xi_BH = 1.27 - 0.300*(M/1e6 Msun)^0.242
- constants: 1.27, 0.300, 0.242
- units: dimensionless
- scatter: none given
- valid: as above
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eq. 10
- planner_read: text

### ryu20_xi_star
- quantity: Stellar part of Xi (Paper I, three decimals)
- form: Xi_star = (0.620+exp[(M_star-0.674)/0.212])/(1+0.553*exp[(M_star-0.674)/0.212])
- constants: 0.620, 0.674, 0.212, 0.553
- units: Msun
- scatter: none given
- valid: as above
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eq. 11
- planner_read: text
- notes: TDEmass Eq. 1 prints rounded values;

### tdemass_xi
- quantity: Xi_star and Xi_BH as used in TDEmass
- form: Xi_star=(0.62+exp[(M-0.67)/0.21])/(1+0.55*exp[(M-0.67)/0.21]); Xi_BH=1.27-0.3*M6^0.242; Xi=Xi_star*Xi_BH
- constants: 0.62, 0.67, 0.21, 0.55, 1.27, 0.3, 0.242
- units: Msun; M6
- scatter: none given
- valid: TDEmass model
- source: Ryu, Krolik & Piran 2020 (TDEmass), ApJ, arXiv:2007.13765
- locator: Eqs. 1, 2
- planner_read: text

### tdemass_apocentre_time
- quantity: Apocentre size and characteristic return time
- form: a0 = G*M/dE = 6.5e14 cm*M6^(2/3)*M_star^(2/9)/Xi; t0 = (pi/sqrt(2))*a0^(3/2)/sqrt(G*M) = 3.2e6 s*M6^(1/2)*M_star^(1/3)*Xi^(-3/2)
- constants: 6.5e14 cm, 3.2e6 s
- units: cm, s
- scatter: none given
- valid: as above
- source: Ryu, Krolik & Piran 2020 (TDEmass), ApJ, arXiv:2007.13765
- locator: Eqs. 4, 5
- planner_read: text

### tdemass_peak_luminosity_temperature
- quantity: Peak luminosity and temperature of the TDEmass model
- form: L_max = 4.3e43*c1^-1*M_star^(4/9)*M6^(-1/6)*Xi^(5/2) erg/s; T_max = 2.3e4*(dOmega/2pi)^(-1/4)*c1^(-3/4)*M6^(-3/8)*Xi^(9/8) K
- constants: 4.3e43, 2.3e4; fiducial c1=1, dOmega=2pi
- units: erg/s, K
- scatter: none given
- valid: as above
- source: Ryu, Krolik & Piran 2020 (TDEmass), ApJ, arXiv:2007.13765
- locator: Eqs. 6, 9
- planner_read: text

### tdemass_inversion_mstar
- quantity: Stellar mass from observed peak L and T
- form: M_star = 5*L44^(9/4)*T4.5^-1*(dOmega/2pi)^(-1/4)*c1^(3/2)*Xi^(-9/2); L44=L/1e44 erg/s, T4.5=T/30000 K
- constants: 5, 9/4, -1, -1/4, 3/2, -9/2
- units: Msun
- scatter: none given
- valid: solve with Xi(M_star, M) by iteration
- source: Ryu, Krolik & Piran 2020 (TDEmass), ApJ, arXiv:2007.13765
- locator: Eq. 12
- planner_read: text
- notes: The companion black hole mass relation (Eq. 11) was not copied;

### ryu20_fallback_peak
- quantity: Fallback peak time and rate with the Xi correction
- form: t_peak ~ 0.11 yr*Xi^(-3/2)*M_star^-1*R_star^(3/2)*M6^(1/2); Mdot_peak ~ 1.49 Msun/yr*(f/0.5)*Xi^(3/2)*M_star^2*R_star^(-3/2)*M6^(-1/2)
- constants: 0.11 yr, 1.49; f=1 for M_star<=0.5, 0.5 above
- units: yr, Msun/yr; solar units
- scatter: none given
- valid: main-sequence simulations of the paper
- source: Ryu, Krolik, Piran & Piran 2020, ApJ, arXiv:2001.03501
- locator: Eqs. 15, 16
- planner_read: text

### mockler19_scalings
- quantity: MOSFiT TDE peak rate and time scalings
- form: Mdot_peak ~ M_h^(-1/2)*M_star^2*R_star^(-3/2); t_peak ~ M_h^(1/2)*M_star^-1*R_star^(3/2)
- constants: exponents only
- units: scalings
- scatter: none given
- valid: from GRR13 simulation tables
- source: Mockler, Guillochon & Ramirez-Ruiz 2019, ApJ, arXiv:1801.08221
- locator: Eqs. 4, 5
- planner_read: text

### mockler19_viscous_delay
- quantity: Viscous delay convolution
- form: dM_d/dt = Mdot_fb - M_d/T_v ; Mdot_d(t) = (1/T_v)*exp(-t/T_v)*integral_0^t exp(t'/T_v)*Mdot_fb dt'
- constants: T_viscous free (prior 1e-3 to 1e5 d)
- units: time, mass rate
- scatter: none given
- valid: MOSFiT TDE module
- source: Mockler, Guillochon & Ramirez-Ruiz 2019, ApJ, arXiv:1801.08221
- locator: Eqs. 6, 7
- planner_read: text

### mockler19_photosphere_efficiency
- quantity: Luminosity and photosphere power law
- form: L = eps*Mdot*c^2 (soft-limited near L_Edd); R_phot = R_ph0*a_p*(L/L_Edd)^l
- constants: eps prior 0.005-0.4; R_ph0, l free
- units: cm, erg/s
- scatter: none given
- valid: MOSFiT TDE module
- source: Mockler, Guillochon & Ramirez-Ruiz 2019, ApJ, arXiv:1801.08221
- locator: Eq. 10
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.4
- notes: a_p is the semimajor axis of the material at peak.

### vanvelzen20_gaussian_exponential
- quantity: Gaussian rise and exponential decay light curve
- form: L = L_peak*[B_nu(T0)/B_nu0(T0)]*( exp(-(t-t_p)^2/(2 sigma^2)) for t<=t_p ; exp(-(t-t_p)/tau) for t>t_p )
- constants: none fitted
- units: time
- scatter: none given
- valid: ZTF TDE sample
- source: van Velzen et al. 2021, ApJ, arXiv:2001.01409
- locator: Eq. 2
- planner_read: text

### vanvelzen20_power_law_decay
- quantity: Gaussian rise and power-law decay
- form: decay branch [(t-t_peak)/t0]^p for t>t_peak, AS PRINTED; temperature T(t) = T0 + dT/dt*(t-t_peak); sample median p = -1.6
- constants: p median -1.6
- units: time
- scatter: none given
- valid: ZTF sample
- source: van Velzen et al. 2021, arXiv:2001.01409
- locator: Eqs. 3, 4
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 1.6
- notes: As printed the decay branch does not tend to 1 at t_peak; check the offset convention in the paper before coding.

### burke_spolaor19_peters_dadt
- quantity: Peters 1964 orbit-averaged semi-major axis decay
- form: da/dt = -(64/5)*m1*m2*(m1+m2)/a^3 * (1+(73/24)e^2+(37/96)e^4)/(1-e^2)^(7/2)
- constants: 64/5, 73/24, 37/96, 7/2
- units: G=c=1; SI: multiply by G^3/c^5
- scatter: none given
- valid: 0PN radiation reaction
- source: Burke-Spolaor et al. 2019, A&A Review, arXiv:1811.08826 (Peters 1964)
- locator: Eq. 3
- planner_read: text
- notes: Same as LISA white paper Eq. 14 and Kelley Eq. 12.

### burke_spolaor19_peters_dedt
- quantity: Peters eccentricity decay
- form: de/dt = -(304/15)*e*m1*m2*(m1+m2)/(a^4*(1-e^2)^(5/2)) * (1+(121/304)e^2)
- constants: 304/15, 121/304, 5/2
- units: G=c=1
- scatter: none given
- valid: 0PN
- source: Burke-Spolaor et al. 2019, A&A Review, arXiv:1811.08826 (Peters 1964)
- locator: Eq. 3
- planner_read: text

### burke_spolaor19_a_of_e
- quantity: a(e) relation along a Peters inspiral
- form: a proportional to sigma(e) = e^(12/19)/(1-e^2) * [1+(121/304)e^2]^(870/2299); (f/f0) = (sigma(e0)/sigma(e))^(3/2)
- constants: 12/19, 121/304, 870/2299, 3/2
- units: dimensionless
- scatter: none given
- valid: 0PN
- source: Burke-Spolaor et al. 2019, A&A Review, arXiv:1811.08826 (Peters 1964)
- locator: Eqs. 6, 7
- planner_read: text

### burke_spolaor19_peak_frequency
- quantity: Approximate peak gravitational-wave frequency of an eccentric binary
- form: f_peak ~ (1+e)^(1/2)/(1-e)^(3/2) * f_K,r/(1+z)
- constants: 1/2, 3/2
- units: Hz; f_K,r rest orbital frequency
- scatter: none given
- valid: eccentric binaries
- source: Burke-Spolaor et al. 2019, A&A Review, arXiv:1811.08826
- locator: Eq. 4
- planner_read: text

### lisa23_peters_merger_time
- quantity: Circular-formula merger time divided by f(e0)
- form: t_P = (5 c^5 (1+q)^2/(256 G^3 M^3 q))*a0^4/f(e0) ~ 0.32*((1+q)^2/(q f(e0)))*(a0/AU)^4*(M/1e6 Msun)^-3 yr; f(e)=(1+73e^2/24+37e^4/96)(1-e^2)^(-7/2); M total, q mass ratio
- constants: 5/256; 0.32
- units: s; yr in numeric form
- scatter: none given
- valid: approximation; exact only for e0=0
- source: Amaro-Seoane et al. 2023 (LISA astrophysics WG), arXiv:2203.06016
- locator: Eq. 16
- planner_read: text

### mandel21_circular_merger_time
- quantity: Peters circular merger time
- form: T_c = 5 c^5 a0^4/(256 G^3 M1 M2 (M1+M2))
- constants: 5/256
- units: SI
- scatter: none given
- valid: e=0, exact 0PN
- source: Mandel 2021, RNAAS, arXiv:2110.09254 (v3) (Peters 1964)
- locator: Eq. 2
- planner_read: text
- notes: Layout of the PDF text splits the fraction; read with Eq. 2.

### mandel21_high_e_limit
- quantity: High-eccentricity limit of the merger time
- form: T(e0->1) ~ (768/425)*T_c*(1-e0^2)^(7/2)
- constants: 768/425, 7/2
- units: time
- scatter: none given
- valid: e0 -> 1
- source: Mandel 2021, RNAAS, arXiv:2110.09254 (v3) (Peters 1964)
- locator: Eq. 4
- planner_read: text

### mandel21_merger_time_fit
- quantity: Fitted eccentric merger time
- form: T ~ T_c*(1+0.27*e0^10+0.33*e0^20+0.2*e0^1000)*(1-e0^2)^(7/2)
- constants: 0.27, 0.33, 0.2; exponents 10, 20, 1000, 7/2
- units: time
- scatter: none given
- valid: accurate to better than 3% for 0<=e0<=0.99999
- source: Mandel 2021, RNAAS, arXiv:2110.09254 (v3)
- locator: Eq. 5
- planner_read: text
- notes: Recommended closed-form approximation. In the PDF text the exponents are on separate layout lines.

### zwick20_eccentric_correction
- quantity: Zwick et al. eccentricity correction R(e0)
- form: t = t_P*R(e0), R(e0) = 8^(1-sqrt(1-e0))
- constants: 8
- units: dimensionless
- scatter: none given
- valid: 0PN eccentric binaries (fit A=8.023, m=0.502)
- source: Zwick et al. 2020, MNRAS, arXiv:1911.06024
- locator: Eq. for R(e0)
- planner_read: text

### zwick20_1pn_correction
- quantity: Zwick et al. first-order relativistic factor Q_f
- form: Q_f(p0) = exp(2.5*r_S/p0), p0 = a0*(1-e0); r_S=2GM/c^2
- constants: 2.5
- units: dimensionless
- scatter: none given
- valid: PN correction to the merger time
- source: Zwick et al. 2020, MNRAS, arXiv:1911.06024
- locator: Eq. for Q_f
- planner_read: text

### lisa23_pn_spin_merger_time
- quantity: PN and spin corrected merger time as printed in the LISA white paper
- form: t_PN = t_P*R(e0)*exp(2.8 r_S/p0 + s1*0.3 r_S/p0 + |s1|^(3/2)*(1.1 r_S/p0)^(5/2)); s1 = spin of the primary
- constants: 2.8, 0.3, 1.1, 3/2, 5/2
- units: time
- scatter: none given
- valid: as cited (Zwick et al. 2021)
- source: Amaro-Seoane et al. 2023 (LISA astrophysics WG), arXiv:2203.06016
- locator: Eq. 17
- planner_read: text
- notes: The 2020 paper prints 2.5 without spin terms;

### kelley17_gw_time
- quantity: Gravitational-wave hardening time AS PRINTED
- form: t_GW = (5 c^5/(64 G^3))*(a0^4 - R_crit^4)/(M1 M2 M) ~ 1e10 yr*(a0/0.01 pc)^4*(M/2e7 Msun)^-3*((2+mu+1/mu)/4); R_crit=3 R_s; mu mass ratio
- constants: 5/64; 1e10 yr
- units: yr
- scatter: none given
- valid: circular
- source: Kelley, Blecha & Hernquist 2017, arXiv:1606.01900
- locator: Eq. 13
- planner_read: text
- notes: Do not use as a time to merger.

### chirp_mass
- quantity: Chirp mass
- form: Mc = (m1 m2)^(3/5)/(m1+m2)^(1/5); observed Mc*(1+z)
- constants: 3/5, 1/5
- units: mass
- scatter: none given
- valid: definition
- source: Burke-Spolaor et al. 2019, A&A Review, arXiv:1811.08826
- locator: definition in text near Eq. 3
- planner_read: text

### buonanno07_isco_frequency
- quantity: Gravitational-wave frequency at the Schwarzschild ISCO
- form: f_GW_ISCO ~ 4400/(M/Msun) Hz = c^3/(6^(3/2) pi G M)
- constants: 4400 Hz
- units: Hz; M total
- scatter: none given
- valid: test-particle ISCO of a non-spinning hole
- source: Buonanno 2007, Les Houches lectures, arXiv:0709.4682
- locator: text near line with f_GW^ISCO
- planner_read: text

### buonanno07_fdot
- quantity: Chirp: frequency derivative of a circular binary
- form: df_GW/dt = (96/5) pi^(8/3) (G Mc/c^3)^(5/3) f_GW^(11/3); Mc = mu^(3/5) M^(2/5) (see notes)
- constants: 96/5, 8/3, 5/3, 11/3
- units: Hz/s
- scatter: none given
- valid: 0PN circular
- source: Buonanno 2007, arXiv:0709.4682
- locator: Eq. for fdot
- planner_read: text
- notes: The same paper line prints Mc = mu^(3/5) M as printed; the standard chirp mass is mu^(3/5) M^(2/5) (see chirp_mass block).

### time_to_coalescence_circular
- quantity: Time to coalescence from GW frequency f (circular)
- form: tau = (5/256)*(G Mc/c^3)^(-5/3)*(pi f)^(-8/3)
- constants: 5/256
- units: s
- scatter: none given
- valid: 0PN circular
- source: integral of the fdot block
- locator: derivation
- planner_read: derived (no source text; from the definition)
- notes: Integrate df/dt = (96/5) pi^(8/3) (GMc/c^3)^(5/3) f^(11/3) from f to infinity.

### optimal_strain_amplitude_buonanno
- quantity: Strain polarisations of a circular binary; face-on amplitude 4
- form: h+ = (1/r)(4G/c^4) mu R^2 w^2 (1+cos^2 i)/2 cos(2wt); hx = (1/r)(4G/c^4) mu R^2 w^2 cos i sin(2wt); w orbital angular frequency, R separation. Face-on amplitude h0 = 4 (G Mc)^(5/3) (pi f)^(2/3)/(c^4 r)
- constants: 4; (1+cos^2 i)/2; cos i
- units: strain
- scatter: none given
- valid: see the source
- source: Buonanno 2007, arXiv:0709.4682
- locator: Eqs. for h+, hx
- planner_read: text
- notes: The h0 form follows with Kepler: mu R^2 w^2 = mu (GM w)^(2/3), w = pi f.

### optimal_strain_amplitude_sathyaprakash
- quantity: Face-on amplitude written with nu = mu/M (second source)
- form: h+ = (2 nu M/D)[pi M f]^(2/3)(1+cos^2 i) cos 2phi; hx = (4 nu M/D)[pi M f]^(2/3) cos i sin 2phi
- constants: 2, 4
- units: G=c=1
- scatter: none given
- valid: see the source
- source: Sathyaprakash & Schutz 2009, Living Reviews, arXiv:0903.0338
- locator: restricted PN waveform
- planner_read: text

### sesana08_rms_strain
- quantity: Sky and polarisation averaged strain
- form: h = (8 pi^(2/3)/10^(1/2)) (Mc^(5/3)/d_L) f_r^(2/3)
- constants: 8/sqrt(10), 2/3, 5/3
- units: G=c=1; d_L luminosity distance; f_r rest-frame GW frequency, Mc source-frame
- scatter: none given
- valid: circular
- source: Sesana, Vecchio & Colacino 2008, MNRAS, arXiv:0804.4476 (Thorne 1987)
- locator: Eq. 7
- planner_read: text
- notes: 8/sqrt(10) = 4*sqrt(2/5).

### burke_spolaor19_rms_strain
- quantity: Orientation averaged RMS strain
- form: h(f_K) = sqrt(32/5) (G Mc)^(5/3) (2 pi f_K,r)^(2/3)/(c^4 D)
- constants: sqrt(32/5)
- units: D radial comoving distance; f_K rest orbital frequency
- scatter: none given
- valid: circular
- source: Burke-Spolaor et al. 2019, arXiv:1811.08826
- locator: Eq. 8
- planner_read: text
- notes: With f_GW = 2 f_K this is the 8/sqrt(10) form.

### nanograv23_rms_strain_squared
- quantity: Sky and polarisation averaged strain squared from the GW luminosity
- form: h_s^2 = (G/c^3) L_GW/((2 pi f_p)^2 d_c^2) = (32/(5 c^8)) (G Mc)^(10/3) (2 pi f_p)^(4/3)/d_c^2
- constants: 32/5, 10/3, 4/3
- units: d_c comoving; f_p rest orbital frequency; Mc rest-frame
- scatter: none given
- valid: circular
- source: Agazie et al. (NANOGrav 15 yr, SMBHB) 2023, arXiv:2306.16220
- locator: Eq. 6
- planner_read: text

### finn_thorne00_rms_strain
- quantity: RMS strain of the second harmonic with relativistic correction
- form: h_o,2 = sqrt(32/5) (eta M/r_o) Omegatilde^(2/3) H_o,2
- constants: sqrt(32/5)
- units: G=c=1; r_o distance; Omegatilde = M*Omega; H_o,2 = 1 in the Newtonian limit
- scatter: none given
- valid: circular equatorial inspiral, rms over source orientations
- source: Finn & Thorne 2000, Phys. Rev. D, arXiv:gr-qc/0007074
- locator: h_o,2 equation
- planner_read: text

### robson19_galactic_binary_amplitude
- quantity: Effective sky-averaged amplitude of a monochromatic galactic binary
- form: h_GB = 8 T^(1/2) (G Mc/c^3)^(5/3) pi^(2/3) f_in^(2/3)/(5^(1/2) (D_L/c))
- constants: 8/sqrt(5)
- units: Hz^(-1/2); T observation time
- scatter: none given
- valid: T << chirp time
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eq. 27
- planner_read: text

### phinney01_hc_conventions
- quantity: Characteristic strain and one- and two-sided spectral densities
- form: h_c^2 = f S_h,1 = 2 f S_h,2
- constants: 1, 2
- units: S_h one-sided (1) or two-sided (2)
- scatter: none given
- valid: definition
- source: Phinney 2001, arXiv:astro-ph/0108028
- locator: Section 2
- planner_read: text

### phinney01_background_theorem
- quantity: Background from a population: energy density theorem
- form: rho_c c^2 Omega_gw(f) = (pi/4)(c^2/G) f^2 h_c^2(f) = integral N(z) (1/(1+z)) [f_r dE/df_r] at f_r=f(1+z) dz
- constants: pi/4
- units: N(z) comoving number density of events per redshift
- scatter: none given
- valid: isotropic background
- source: Phinney 2001, arXiv:astro-ph/0108028
- locator: Eq. 5
- planner_read: text

### phinney01_hc_circular_binaries
- quantity: Power-law background from circular GW-driven binaries
- form: h_c^2(f) = (4/(3 pi^(1/3) c^2)) ((G Mc)^(5/3)/f^(4/3)) N0 <(1+z)^(-1/3)>
- constants: 4/(3 pi^(1/3))
- units: N0 present comoving number density of merger remnants (m^-3)
- scatter: none given
- valid: all binaries merge by GW emission
- source: Phinney 2001, arXiv:astro-ph/0108028
- locator: Eq. 11
- planner_read: text
- notes: 10.

### phinney01_numeric_background
- quantity: Numeric scaling of the binary background
- form: h_c = 3.0e-24 (Mc/Msun)^(5/6) (f/1e-3 Hz)^(-2/3) (N0/Mpc^-3)^(1/2) (<(1+z)^(-1/3)>/0.74)^(1/2)
- constants: 3.0e-24, 5/6, -2/3, 1/2; 0.74
- units: dimensionless
- scatter: none given
- valid: H0=65, Omega_M=0.33, Omega_L=0.67 as assumed in the paper
- source: Phinney 2001, arXiv:astro-ph/0108028
- locator: Eq. 16
- planner_read: text

### sesana08_hc_integral
- quantity: Characteristic strain integral over a population
- form: (pi/4) f^2 h_c^2 = integral dz (dn/dz) (1/(1+z)) dE_gw/dln f_r ; dE_gw/dln f_r = (pi^(2/3)/3) Mc^(5/3) f_r^(2/3)
- constants: pi/4; pi^(2/3)/3
- units: G=c=1
- scatter: none given
- valid: circular GW-driven
- source: Sesana, Vecchio & Colacino 2008, MNRAS, arXiv:0804.4476
- locator: Eqs. 2, 3, 5
- planner_read: text

### sesana08_hc_power_law
- quantity: f^(-2/3) spectrum and fit with turnover
- form: h_c(f) = h_1yr (f/yr^-1)^(-2/3); broken form h_c(f) = h0 (f/f0)^(-2/3) (1+f/f0)^gamma
- constants: coefficients in sesana08_hc_table1
- units: dimensionless strain
- scatter: none given
- valid: circular GW-driven population
- source: Sesana, Vecchio & Colacino 2008, MNRAS, arXiv:0804.4476
- locator: Eqs. 11, 14
- planner_read: text

### sesana08_hc_table1
- quantity: Parameters of the four population models
- form: h0, f0, gamma for the broken form
- constants: VHM: h0=2.15, f0=1.42, gamma=-1.09; VHMhopk: 0.69, 4.27, -1.08; KBD: 0.67, 5.24, -1.04; BVRhf: 0.89, 3.95, -1.11
- units: h0 in 1e-15; f0 in 1e-8 Hz
- scatter: none given
- valid: the four models of the paper
- source: Sesana, Vecchio & Colacino 2008, MNRAS, arXiv:0804.4476
- locator: Table 1
- planner_read: text

### kelley17_hc_discrete
- quantity: Characteristic strain from a simulated set of binaries
- form: h_c^2(f) = (4 pi/(3 c^2)) (2 pi f)^(-4/3) sum_i (1+z_i)^(-1/3) (G Mc_i)^(5/3)/V_c
- constants: 4 pi/3, -4/3, -1/3, 5/3
- units: SI; V_c comoving simulation volume
- scatter: none given
- valid: circular GW-driven
- source: Kelley et al. 2017, arXiv:1606.01900
- locator: Eq. 1
- planner_read: text

### moore15_conversions
- quantity: Conversions between S_h, h_c, the FT of the strain and Omega_GW
- form: sqrt(S_h) = h_c f^(-1/2) = 2 f^(1/2) |htilde|; H0^2 Omega_GW = (8 pi G/(3 c^2)) f S_E = (2 pi^2/3) f^3 S_h = (2 pi^2/3) f^2 h_c^2 = (8 pi^2/3) f^4 |htilde|^2; S_E = (pi c^2/(4G)) f^2 S_h
- constants: 2, 2 pi^2/3, 8 pi^2/3, pi/4
- units: one-sided S_h
- scatter: none given
- valid: definitions
- source: Moore, Cole & Berry 2015, CQG, arXiv:1408.0740
- locator: Sections 2; Omega_GW equation
- planner_read: text

### chen17_peters_mathews_g
- quantity: Harmonic power function g(n,e) of Peters & Mathews 1963
- form: g_n(e) = (n^4/32){[J_{n-2}-2e J_{n-1}+(2/n)J_n+2e J_{n+1}-J_{n+2}]^2 + (1-e^2)[J_{n-2}-2J_n+J_{n+2}]^2 + (4/(3 n^2)) J_n^2}, all J at argument n e; sum_n g_n = F(e)
- constants: n^4/32, 4/3
- units: dimensionless
- scatter: none given
- valid: Keplerian orbit, 0PN
- source: Chen, Sesana & Del Pozzo 2017, arXiv:1612.00455 (Peters & Mathews 1963)
- locator: Eq. 4
- planner_read: text

### chen17_eccentric_evolution
- quantity: Frequency and eccentricity evolution in orbital frequency (Peters)
- form: df/dt = (96/5)(2 pi)^(8/3)(G^(5/3)/c^5) Mc^(5/3) f^(11/3) F(e); de/dt = -(1/15)(2 pi)^(8/3)(G^(5/3)/c^5) Mc^(5/3) f^(8/3) G(e); G(e) = (304e+121e^3)/(1-e^2)^(5/2)
- constants: 96/5, 1/15, 304, 121
- units: f orbital (Keplerian) frequency
- scatter: none given
- valid: 0PN
- source: Chen, Sesana & Del Pozzo 2017, arXiv:1612.00455
- locator: Eqs. 5-8
- planner_read: text

### chen17_reference_spectrum_fit
- quantity: Fit of the eccentric reference spectrum
- form: hc_fit(f) = a0 fb^a1 exp(-a2 fb) + b0 fb^b1 exp(-b2 fb) + c0 fb^(-c1) exp(-c2/fb), fb = f/1e-8 Hz
- constants: a0=7.27e-14, a1=0.254, a2=0.807, b0=1.853e-12, b1=1.77, b2=3.7, c0=1.12e-13, c1=0.676, c2=0.6; fiducial M0=4.16e8 Msun, z0=0.02, e0=0.9, f0=1e-10 Hz
- units: dimensionless strain
- scatter: none given
- valid: max error 1.5% in log amplitude as stated; shift rule Eq. 14
- source: Chen, Sesana & Del Pozzo 2017, arXiv:1612.00455
- locator: Eq. 15
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 3.7

### hellings_downs_jenet_romano
- quantity: Hellings-Downs correlation, value 1/2 at zero angle
- form: chi(zeta) = 1/2 - (1/4) x + (3/2) x ln x, x=(1-cos zeta)/2
- constants: 1/2, 1/4, 3/2
- units: dimensionless
- scatter: none given
- valid: distinct pulsars; no pulsar term
- source: Jenet & Romano 2015, Am. J. Phys., arXiv:1412.1142 (Hellings & Downs 1983)
- locator: Eq. 1
- planner_read: text

### hellings_downs_taylor
- quantity: Hellings-Downs curve normalised to 1 for the same pulsar
- form: Gamma_ij = (3/2) x ln x - (1/4) x + 1/2 + (1/2) delta_ij, x=(1-cos theta)/2
- constants: 3/2, 1/4, 1/2, 1/2
- units: dimensionless
- scatter: none given
- valid: isotropic unpolarised background
- source: Taylor 2021, arXiv:2105.13270
- locator: Eq. 3.24
- planner_read: text
- notes: 3.23.

### taylor21_pta_residual_circular
- quantity: Pulsar timing residual of a circular binary
- form: s_+ = zeta w^(-1/3) (1+cos^2 i) sin(2 Phi0 + 2 w t); s_x = 2 zeta w^(-1/3) cos i cos(2 Phi0 + 2 w t); zeta = Mz^(5/3)/D_L
- constants: 1, 2, -1/3, 5/3
- units: G=c=1; w orbital angular frequency; Mz redshifted chirp mass
- scatter: none given
- valid: non-evolving (monochromatic) source; Earth term
- source: Taylor 2021, arXiv:2105.13270
- locator: Eq. 4.24
- planner_read: text

### taylor21_omega_sh
- quantity: Energy density of the background from the one-sided strain spectrum
- form: Omega_gw = (2 pi^2/(3 H0^2)) f^3 S_h
- constants: 2 pi^2/3
- units: S_h one-sided
- scatter: none given
- valid: isotropic
- source: Taylor 2021, arXiv:2105.13270
- locator: Section on the background
- planner_read: text

### robson19_lisa_sensitivity
- quantity: LISA sky-averaged noise curve
- form: S_n(f) = (10/(3 L^2)) (P_OMS + 4 P_acc/(2 pi f)^4) (1 + (6/10)(f/f*)^2) + S_c(f); L=2.5 Gm, f*=19.09 mHz
- constants: 10/3, 4, 6/10; L=2.5e9 m; f*=19.09 mHz
- units: Hz^-1
- scatter: none given
- valid: LISA configuration of 2018
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eq. 1
- planner_read: text

### robson19_lisa_noise_terms
- quantity: Optical metrology and acceleration noise (single link)
- form: P_OMS = (1.5e-11 m)^2 (1+(2 mHz/f)^4) Hz^-1; P_acc = (3e-15 m s^-2)^2 (1+(0.4 mHz/f)^2)(1+(f/8 mHz)^4) Hz^-1
- constants: 1.5e-11, 2 mHz, 3e-15, 0.4 mHz, 8 mHz
- units: m^2/Hz; m^2 s^-4/Hz
- scatter: none given
- valid: LISA requirement values
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eqs. 10, 11
- planner_read: text

### robson19_lisa_response
- quantity: Sky and polarisation averaged response
- form: R(f) = (3/10)/(1+0.6 (f/f*)^2)
- constants: 3/10, 0.6
- units: dimensionless
- scatter: none given
- valid: analytic fit
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eq. 9
- planner_read: text

### robson19_confusion_noise
- quantity: Galactic confusion noise fit with its table
- form: S_c = A f^(-7/3) exp(-f^alpha + beta f sin(kappa f)) [1+tanh(gamma (f_k - f))] Hz^-1
- constants: A=9e-45; columns 6 mo, 1 yr, 2 yr, 4 yr: alpha=0.133,0.171,0.165,0.138; beta=243,292,299,-221; kappa=482,1020,611,521; gamma=917,1680,1340,1680; f_k=0.00258,0.00215,0.00173,0.00113
- units: f in Hz
- scatter: none given
- valid: confusion after subtraction for the stated mission time
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eq. 14; Table 1
- planner_read: text
- notes: Column order (6 mo, 1, 2, 4 yr) is the table header.

### robson19_snr_and_hc
- quantity: SNR, averaged SNR and characteristic strain
- form: rho^2 = 4 int |h(f)|^2/P_n df; averaged rho^2 = (16/5) int A^2(f)/S_n(f) df; h_c = 2 f (|h+|^2+|hx|^2)^(1/2)
- constants: 4, 16/5, 2
- units: dimensionless
- scatter: none given
- valid: inspiralling binaries
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eqs. 17, 18, 29
- planner_read: text

### robson19_phenoma_transition
- quantity: PhenomA transition frequencies and Table 2
- form: f_k = (a_k eta^2 + b_k eta + c_k)/(pi G M/c^3); amplitude sqrt(5/24) scaling, Eqs. 20-23
- constants: f0: 2.9740e-1, 4.4810e-2, 9.5560e-2; f1: 5.9411e-1, 8.9794e-2, 1.9111e-1; f2: 5.0801e-1, 7.7515e-2, 2.2369e-2; f3: 8.4845e-1, 1.2848e-1, 2.7299e-1 (a,b,c)
- units: Hz
- scatter: none given
- valid: non-spinning binaries (Ajith et al.)
- source: Robson, Cornish & Liu 2019, CQG, arXiv:1803.01944
- locator: Eq. 21; Table 2
- planner_read: text
- notes: Rows f0..f3; columns a_k, b_k, c_k.

### quinlan96_hardening_rate
- quantity: Hardening rate H1 versus stellar speed and mass ratio
- form: H1 = H0/[1+(v/w)^4]^(1/2); w ~ 0.85 V_bin sqrt(m2/M12); V_bin = sqrt(G M12/a)
- constants: m1/m2=1: H0=17.97, w/Vbin=0.5675; 4: 20.54, 0.4263; 16: 21.87, 0.2228; 64: 22.78, 0.1043; 256: 22.57, 0.0573
- units: dimensionless
- scatter: none given
- valid: circular binary; monoenergetic stars of speed v
- source: Quinlan 1996, New Astronomy, arXiv:astro-ph/9601092
- locator: Eqs. 16, 17; Table 1
- planner_read: text
- notes: take the relation from Section 3 of the paper.

### sesana15_hardening
- quantity: Stellar plus GW hardening
- form: d(1/a)/dt = G rho H/sigma, i.e. da/dt = -A a^2 - B/a^3 with A = G H rho_inf/sigma_inf, B = 64 G^3 M1 M2 M F(e)/(5 c^5)
- constants: H ~ 15-20; 64/5
- units: SI
- scatter: none given
- valid: hard binary, full loss cone
- source: Sesana & Khan 2015, MNRAS, arXiv:1505.02062
- locator: Eqs. 2, 6, 7
- planner_read: text

### sesana06_h_fit
- quantity: Fit of the hardening rate H(a)
- form: H = A (1 + a/a0)^gamma, a0 in units of the hard radius a_h; a_h per Eq. 13 of the paper
- constants: q: A, a0, third column: 1: 14.55,3.48,0.95; 1/3: 15.82,4.18,0.90; 1/9: 17.17,3.59,0.79; 1/27: 18.15,3.32,0.77; 1/81: 18.81,3.87,0.82; 1/243: 19.16,4.16,0.86
- units: dimensionless
- scatter: none given
- valid: circular binaries, Maxwellian background
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Eq. 16; Table 1
- planner_read: text
- notes: Table 1 heads the third column beta while Eq. 16 writes exponent gamma;

### sesana06_k_fit_form
- quantity: Fit form of the eccentricity growth rate K
- form: K = A (1 + a/a0)^gamma + B, K = de/dln(1/a)
- constants: coefficients per (q,e): see Table 3 blocks below
- units: dimensionless
- scatter: none given
- valid: fit
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Eqs. 9, 18
- planner_read: text

### sesana06_k_table_q1
- quantity: Eccentricity growth fit coefficients for mass ratio q=1
- form: K = A (1+a/a0)^gamma + B
- constants: e=0.15: A=0.037, a0=0.339, gamma=-3.335, B=-0.012; e=0.3: A=0.075, a0=0.151, gamma=-1.548, B=-0.008; e=0.45: A=0.105, a0=0.088, gamma=-0.893, B=-0.005; e=0.6: A=0.121, a0=0.090, gamma=-0.895, B=-0.008; e=0.75: A=0.134, a0=0.064, gamma=-0.544, B=-0.006; e=0.9: A=0.082, a0=0.085, gamma=-0.663, B=-0.004
- units: dimensionless; a0 in units of a_h
- scatter: none given
- valid: e = 0.15 to 0.9
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Table 3, q=1
- planner_read: text
- notes: rows in order of e; the file is two-column layout.

### sesana06_k_table_q1_3
- quantity: Eccentricity growth fit coefficients for mass ratio q=1/3
- form: K = A (1+a/a0)^gamma + B
- constants: e=0.15: A=0.082, a0=0.042, gamma=-0.168, B=-0.048; e=0.3: A=0.095, a0=0.213, gamma=-1.152, B=-0.012; e=0.45: A=0.129, a0=0.137, gamma=-0.655, B=-0.006; e=0.6: A=0.166, a0=0.081, gamma=-0.546, B=-0.006; e=0.75: A=0.159, a0=0.079, gamma=-0.497, B=-0.010; e=0.9: A=0.095, a0=0.122, gamma=-0.716, B=-0.008
- units: dimensionless; a0 in units of a_h
- scatter: none given
- valid: e = 0.15 to 0.9
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Table 3, q=1/3
- planner_read: text
- notes: rows in order of e; the file is two-column layout.

### sesana06_k_table_q1_9
- quantity: Eccentricity growth fit coefficients for mass ratio q=1/9
- form: K = A (1+a/a0)^gamma + B
- constants: e=0.15: A=0.051, a0=0.385, gamma=-0.891, B=-0.011; e=0.3: A=0.111, a0=0.307, gamma=-1.107, B=-0.007; e=0.45: A=0.172, a0=0.526, gamma=-1.174, B=-0.016; e=0.6: A=0.181, a0=0.251, gamma=-1.169, B=-0.007; e=0.75: A=0.179, a0=0.195, gamma=-0.846, B=-0.004; e=0.9: A=0.117, a0=0.400, gamma=-1.170, B=-0.001
- units: dimensionless; a0 in units of a_h
- scatter: none given
- valid: e = 0.15 to 0.9
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Table 3, q=1/9
- planner_read: text
- notes: rows in order of e; the file is two-column layout.

### sesana06_k_table_q1_27
- quantity: Eccentricity growth fit coefficients for mass ratio q=1/27
- form: K = A (1+a/a0)^gamma + B
- constants: e=0.15: A=0.064, a0=0.284, gamma=-1.206, B=0.021; e=0.3: A=0.143, a0=1.033, gamma=-1.537, B=-0.021; e=0.45: A=0.212, a0=0.722, gamma=-1.257, B=-0.022; e=0.6: A=0.216, a0=0.430, gamma=-1.163, B=-0.014; e=0.75: A=0.173, a0=0.771, gamma=-1.934, B=-0.014; e=0.9: A=0.129, a0=0.329, gamma=-1.125, B=-0.020
- units: dimensionless; a0 in units of a_h
- scatter: none given
- valid: e = 0.15 to 0.9
- source: Sesana, Haardt & Madau 2006, ApJ, arXiv:astro-ph/0604299
- locator: Table 3, q=1/27
- planner_read: text
- notes: rows in order of e; the file is two-column layout.

### merritt_milos05_hard_radius
- quantity: Hard binary separation
- form: a_h = G mu/(4 sigma^2) ~ 2.7 pc (1+q)^-1 (m2/1e8 Msun) (sigma/200 km/s)^-2; mu reduced mass
- constants: 4; 2.7 pc
- units: pc
- scatter: none given
- valid: definition
- source: Merritt & Milosavljevic 2005, Living Reviews, arXiv:astro-ph/0410364
- locator: text before Eq. 7
- planner_read: text
- notes: Other definitions in use: G m2/(4 sigma^2) (Quinlan/Sesana), G mu/(3 sigma^2) (Colpi 2014 order of magnitude).

### merritt_milos05_gw_time_hard_radius
- quantity: GW coalescence time of a binary at a fraction of the hard radius
- form: t_gr = (5/(16^4 F(e))) (G mu^3 c^5/(sigma^8 m12^2)) (a/a_h)^4 ~ (3.07e8 yr/F(e)) (q^3/(1+q)^6) (m12/1e8 Msun) (sigma/200)^-8 (a/0.01 a_h)^4
- constants: 5/16^4; 3.07e8 yr
- units: yr
- scatter: none given
- valid: 0PN
- source: Merritt & Milosavljevic 2005, arXiv:astro-ph/0410364
- locator: Eq. 8
- planner_read: text
- notes: Check the F(e) definition in Eq. 7 of the paper.

### merritt_milos05_hardening_time
- quantity: Time from hard-binary formation by stellar hardening
- form: t - t_h = sigma/(H G rho a_h) ... ~ 5.2e5 yr q(1+q)^2 (sigma/200)^3 (rho/1e3)^-1 (m12/1e8)^-1, as printed
- constants: 5.2e5 yr
- units: yr; rho in Msun pc^-3
- scatter: none given
- valid: fixed stellar density
- source: Merritt & Milosavljevic 2005, arXiv:astro-ph/0410364
- locator: Eqs. 22, 23
- planner_read: text
- notes: The mass-ratio factor as printed is recorded;

### haiman09_residence_time
- quantity: Residence time of a gas-driven binary (name with locator only)
- form: t_res = -R (dR/dt)^-1; disc-region formulas not recorded
- constants: none
- units: time
- scatter: none given
- valid: circumbinary thin disc
- source: Haiman, Kocsis & Menou 2009, ApJ, arXiv:0904.1383
- locator: Section 1 and the disc sections
- planner_read: text

### kelley17_loss_cone_radius
- quantity: Critical radius of the loss cone used in the binary post-processing
- form: R_lc = (m_star/M)^(1/4) (R_b/R_s)^(9/4) R_s ; f_DF,LC = (m_star/M)^(7/4) N_star (R_b/R_s)^(27/4) (R_lc/r)
- constants: 1/4, 9/4, 7/4, 27/4
- units: length
- scatter: none given
- valid: Begelman, Blandford & Rees 1980 form as used
- source: Kelley, Blecha & Hernquist 2017, arXiv:1606.01900
- locator: Eqs. 9, 10
- planner_read: text

### kelley17_loss_cone_refill
- quantity: Loss-cone refilling interpolation
- form: F_lc = F_lc^eq (F_lc^full/F_lc^eq)^F_refill; fiducial F_refill = 0.6
- constants: 0.6
- units: flux
- scatter: none given
- valid: model choice
- source: Kelley, Blecha & Hernquist 2017, arXiv:1606.01900
- locator: Eq. 11
- planner_read: text

### kelley17_disc_time_scalings
- quantity: Disc-driven hardening time scalings
- form: tau_v,1 proportional to r^(7/2); tau_v,2 proportional to r^(7/5)
- constants: 7/2, 7/5
- units: radius scaling only
- scatter: none given
- valid: Haiman et al. 2009 regions 1, 2
- source: Kelley, Blecha & Hernquist 2017, arXiv:1606.01900
- locator: text of Sections on disc hardening
- planner_read: text
- notes: Full prefactors are not recorded.

### chen17_stellar_turnover_frequency
- quantity: Transition frequency from stellar to GW driven
- form: f_t ~ 0.356 nHz (F^-1 rho_i,100/sigma_200)^(3/10) M9^(-2/5), H=16; analytic form carries (1+q)^0.12/q^0.06
- constants: 0.356 nHz, 3/10, -2/5, 0.12, 0.06
- units: nHz; rho_100 = rho/100 Msun pc^-3; sigma_200
- scatter: none given
- valid: stellar hardening with H=16
- source: Chen, Sesana & Del Pozzo 2017, arXiv:1612.00455
- locator: Eq. 21
- planner_read: text

### nanograv23_phenom_model
- quantity: NANOGrav phenomenological hardening
- form: dt/dln a proportional to a^nu_inner for a << a_c and a^nu_outer for a >> a_c; tau_f = integral from a_init to a_isco (6GM/c^2) of (da/dt)^-1 da; fixed nu_outer=+2.5
- constants: nu_outer=2.5; nu_inner=-1.0 quoted as well motivated
- units: time
- scatter: none given
- valid: phenomenological library of the paper
- source: Agazie et al. 2023, arXiv:2306.16220
- locator: Eqs. 25, 26
- planner_read: text
- notes: The double power law Eq.

### rezzolla08_spin_equal_mass_aligned
- quantity: Final spin, equal mass, aligned spins
- form: a_fin = p0 + p1 (a1+a2) + p2 (a1+a2)^2
- constants: p0=0.6883 (sd 0.0003); p1=0.1530 (sd 0.0004); p2=-0.0088 (sd 0.0005)
- units: dimensionless spins, signed along L
- scatter: none given
- valid: equal mass, aligned
- source: Rezzolla et al. 2008, arXiv:0712.3541
- locator: Eq. 1
- planner_read: text

### rezzolla08_spin_unequal_aligned
- quantity: Final spin, unequal mass, equal aligned spins
- form: a_fin = a + s4 a^2 nu + s5 a nu^2 + t0 a nu + 2 sqrt(3) nu + t2 nu^2 + t3 nu^3; nu = M1 M2/(M1+M2)^2
- constants: s4=-0.129 (sd 0.012); s5=-0.384 (sd 0.261); t0=-2.686 (sd 0.065); t2=-3.454 (sd 0.132); t3=2.353 (sd 0.548)
- units: dimensionless
- scatter: none given
- valid: a1=a2=a aligned
- source: Rezzolla et al. 2008, arXiv:0712.3541
- locator: Eq. 2
- planner_read: text
- notes: Superseded by Barausse & Rezzolla 2009 coefficients.

### rezzolla08_spin_generic
- quantity: Final spin vector magnitude for generic binaries
- form: |a_fin| = (1/(1+q)^2) [|a1|^2+|a2|^2 q^4 + 2|a2||a1| q^2 cos al + 2 (|a1| cos be + |a2| q^2 cos ga)|l| q + |l|^2 q^2]^(1/2); q=M2/M1<=1; cos al = a1hat.a2hat, cos be = a1hat.Lhat, cos ga = a2hat.Lhat; |l| per barausse09_spin_generic with these coefficients
- constants: coefficients of rezzolla08_spin_unequal_aligned
- units: dimensionless
- scatter: none given
- valid: generic, angles at the NR start separation
- source: Rezzolla et al. 2008, arXiv:0712.3541
- locator: Eqs. 7, 8
- planner_read: text

### barausse09_spin_aligned
- quantity: Final spin, aligned spins, unequal mass
- form: a_fin = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2); at = (a1 + a2 q^2)/(1+q^2)
- constants: s4=-0.1229 (sd 0.0075); s5=0.4537 (sd 0.1463); t0=-2.8904 (sd 0.0359); t2=-3.5171 (sd 0.1208); t3=2.5763 (sd 0.4833); constraint sqrt(3)/2+t2/16+t3/64=0.68646 (sd 0.00004)
- units: dimensionless; q=M2/M1<=1
- scatter: none given
- valid: aligned; residual <= 0.0085
- source: Barausse & Rezzolla 2009, ApJL, arXiv:0904.2577
- locator: Eqs. 1-3
- planner_read: text
- notes: at has denominator (1+q^2), not (1+q)^2.

### barausse09_spin_generic
- quantity: Final spin, generic spins (recommended of the Rezzolla-type fits)
- form: a_fin = (a1(r) + a2(r) q^2 + l q)/(1+q)^2 (vector); |l| = 2 sqrt(3) + t2 nu + t3 nu^2 + s4/(1+q^2)^2 (|a1|^2+|a2|^2 q^4+2|a1||a2| q^2 cos al) + ((s5 nu + t0 + 2)/(1+q^2)) (|a1| cos be~(r_in) + |a2| q^2 cos ga~(r_in)); direction of l along L(r_in)
- constants: as barausse09_spin_aligned
- units: dimensionless
- scatter: none given
- valid: angles corrected to the r_ISCO-type radius per Eqs. of the paper
- source: Barausse & Rezzolla 2009, ApJL, arXiv:0904.2577
- locator: Eqs. 4, 10
- planner_read: text
- notes: The tilde angles need the paper relations between angles at separation r and r_in; take them from the paper (not recorded).

### hbr16_final_spin_form
- quantity: Final spin of Hofmann et al.
- form: a_fin = a_tot + nu [L_ISCO(a_eff) - 2 a_tot (E_ISCO(a_eff) - 1)] + sum_{i=0}^{nM} sum_{j=0}^{nJ} k_ij nu^(2+i) a_eff^j; a_tot=(a1+a2 q^2)/(1+q)^2; a_eff=a_tot+xi nu (a1+a2); generic spins: Eqs. 12-15
- constants: k_00 fixed by sqrt(3)/2 + sum_i k_i0/4^(2+i) = 0.68646 (sd 0.00004)
- units: dimensionless; q=M2/M1<=1
- scatter: none given
- valid: calibrated on 246 aligned simulations; generic by Eq. 12-15
- source: Hofmann, Barausse & Rezzolla 2016, ApJL, arXiv:1605.01938 (v2)
- locator: Eqs. 7, 11
- planner_read: text
- notes: Paper says (nM,nJ)=(1,2) is the optimal choice against overfitting. rms residual aligned 0.00198.

### kerr_isco_energy_momentum
- quantity: Kerr ISCO radius, energy and angular momentum as used in the remnant fits
- form: r = 3+Z2 - sign(a) sqrt((3-Z1)(3+Z1+2 Z2)); Z1 = 1+(1-a^2)^(1/3)[(1+a)^(1/3)+(1-a)^(1/3)]; Z2 = sqrt(3 a^2+Z1^2); E = sqrt(1-2/(3r)); L = (2/(3 sqrt 3))[1+2 sqrt(3r-2)]
- constants: exact
- units: G=c=M=1
- scatter: none given
- valid: prograde a>0, retrograde a<0
- source: Hofmann, Barausse & Rezzolla 2016, ApJL, arXiv:1605.01938 (v2) (Bardeen, Press & Teukolsky 1972)
- locator: Eqs. 2-6
- planner_read: text

### hbr16_coefficients_n12
- quantity: Coefficient table (nM,nJ)=(1,2), recommended
- form: used in hbr16_final_spin_form
- constants: k01=-1.2019, k02=-1.20764, k10=3.79245, k11=1.18385, k12=4.90494, xi=0.41616
- units: dimensionless
- scatter: none given
- valid: aligned-spin calibration
- source: Hofmann, Barausse & Rezzolla 2016, ApJL, arXiv:1605.01938 (v2)
- locator: Table 1
- planner_read: text
- notes: No uncertainties printed. Two-column layout: the line also holds text of the other column.

### hbr16_coefficients_n33
- quantity: Coefficient table (nM,nJ)=(3,3)
- form: used in hbr16_final_spin_form
- constants: k01=2.87025, k02=-1.53315, k03=-3.78893, k10=32.9127, k11=-62.9901, k12=10.0068, k13=56.1926, k20=-136.832, k21=329.32, k22=-13.2034, k23=-252.27, k30=210.075, k31=-545.35, k32=-3.97509, k33=368.405, xi=0.463926
- units: dimensionless
- scatter: none given
- valid: aligned-spin calibration
- source: Hofmann, Barausse & Rezzolla 2016, ApJL, arXiv:1605.01938 (v2)
- locator: Table 1
- planner_read: text
- notes: No uncertainties printed. Two-column layout: the line also holds text of the other column.

### hbr16_coefficients_n34
- quantity: Coefficient table (nM,nJ)=(3,4)
- form: used in hbr16_final_spin_form
- constants: k01=3.39221, k02=4.48865, k03=-5.77101, k04=-13.0459, k10=35.1278, k11=-72.9336, k12=-86.0036, k13=93.7371, k14=200.975, k20=-146.822, k21=387.184, k22=447.009, k23=-467.383, k24=-884.339, k30=223.911, k31=-648.502, k32=-697.177, k33=753.738, k34=1166.89, xi=0.474046
- units: dimensionless
- scatter: none given
- valid: aligned-spin calibration
- source: Hofmann, Barausse & Rezzolla 2016, ApJL, arXiv:1605.01938 (v2)
- locator: Table 1
- planner_read: text
- notes: No uncertainties printed. Two-column layout: the line also holds text of the other column.

### tichy08_final_mass
- quantity: Final mass fraction
- form: M_f/(M_a+M_b) = 1 + (m0 - 1) 4 eta + m^a1 16 eta^2 (a_z + b_z); eta = q/(1+q)^2
- constants: m0=0.9515 (sd 0.001); m^a1=m^b1=-0.013 (sd 0.007)
- units: a, b dimensionless initial spins; z along L
- scatter: none given
- valid: calibrated near orbital frequency 0.05/M; quasi-circular
- source: Tichy & Marronetti 2008, Phys. Rev. D, arXiv:0807.2985
- locator: Eq. 8, Table I
- planner_read: text

### tichy08_final_spin_z
- quantity: Final spin component along L, with quadratic-term variant
- form: s_z = s0 (4 w eta + 16 (1-w) eta^2) + s^a1 [g(q,c3) a_z + g(1/q,c3) b_z]; g(q,c)=(c+1)^2/(c+q)^2; c3 = sqrt(s^a1)/(1-sqrt(s^a1)) = 0.632
- constants: s0=0.686 (sd 0.004); s^a1=0.15 (sd 0.03); w=1.26; c3=0.632
- units: dimensionless
- scatter: none given
- valid: as above
- source: Tichy & Marronetti 2008, Phys. Rev. D, arXiv:0807.2985
- locator: Eq. 7, Table I
- planner_read: text
- notes: The paper also adds quadratic terms to s_z alone for spins near 1; those coefficients are not recorded.

### tichy08_final_spin_inplane
- quantity: Final spin components in the orbital plane
- form: (s_x, s_y) obtained by rotating by beta and scaling by alpha the initial in-plane spins, with the q-dependence of Eqs. 4-6; c = sqrt(s_x^a1)/(1-sqrt(s_x^a1)) = 0.762
- constants: beta=0.15, alpha=0.685, c=0.762; s_x^a1=0.187 (sd 0.002), s_y^a1=0.028 (sd 0.002)
- units: radians; dimensionless
- scatter: none given
- valid: as above
- source: Tichy & Marronetti 2008, Phys. Rev. D, arXiv:0807.2985
- locator: Eqs. 2-6, Table I
- planner_read: text
- notes: Eqs.

### bmr12_radiated_energy_equal_mass
- quantity: Radiated energy, equal mass aligned spins
- form: E_rad/M = p0 + p1 (a1+a2) + (p1/4)(a1+a2)^2; M_f = M - E_rad
- constants: p0=0.04827 (sd 0.00039); p1=0.01707 (sd 0.00032)
- units: M = m1+m2 at infinite separation
- scatter: none given
- valid: equal mass, aligned
- source: Barausse, Morozova & Rezzolla 2012, ApJ, arXiv:1206.3803
- locator: Eqs. 11, 12
- planner_read: text
- notes: The older three-parameter fit quoted there (Reisswig et al.) has p0=0.04826, p1=0.01559, p2=0.00485.

### bmr12_radiated_energy_general
- quantity: Radiated energy, general mass ratio
- form: E_rad/M = [1 - E_ISCO(at)] nu + 4 nu^2 [4 p0 + 16 p1 at (at+1) + E_ISCO(at) - 1]; at = (|a1| cos be + q^2 |a2| cos ga)/(1+q)^2
- constants: p0=0.04827; p1=0.01707
- units: dimensionless
- scatter: none given
- valid: any q; spins via components along L
- source: Barausse, Morozova & Rezzolla 2012, ApJ, arXiv:1206.3803
- locator: Eqs. 13, 18
- planner_read: text
- notes: E_ISCO of a Kerr test particle at spin at (kerr_isco_energy_momentum).

### gonzalez07_mass_asymmetry_kick
- quantity: Recoil of non-spinning unequal-mass binaries
- form: v = A eta^2 sqrt(1-4 eta) (1 + B eta)
- constants: A=1.20e4 km/s; B=-0.93; max 175.2 (sd 11) km/s at eta=0.195 (sd 0.005)
- units: km/s
- scatter: none given
- valid: non-spinning, quasi-circular
- source: Gonzalez et al. 2007, PRL, arXiv:gr-qc/0610154
- locator: fit paragraph, Fig. 2
- planner_read: text
- notes: No separate uncertainty for A and B.

### campanelli07_kick
- quantity: Full recoil formula with spins (superkick form)
- form: V = v_m e1 + v_perp (cos xi e1 + sin xi e2) + v_par ez; v_m = A q^2 (1-q)/(1+q)^5 (1 + B q/(1+q)^2); v_perp = H q^2/(1+q)^5 (al2_par - q al1_par); v_par = K cos(Th - Th0) q^2/(1+q)^5 (al2_perp - q al1_perp)
- constants: A=1.2e4 km/s; B=-0.93; H=7.3e3 (sd 0.3e3) km/s; K=6.0e4 (sd 0.1e4) km/s
- units: km/s; al = S/m^2; q<=1
- scatter: none given
- valid: quasi-circular
- source: Campanelli et al. 2007, arXiv:gr-qc/0702133
- locator: Eq. 1
- planner_read: text

### baker08_kick
- quantity: Recoil formula of Baker et al.
- form: v_m = A eta^2 sqrt(1-4 eta)(1+B eta); v_perp = H eta^2/(1+q) (al2_par - q al1_par); v_par = K eta^3/(1+q) [q al1_perp cos(phi1-Phi1) - al2_perp cos(phi2-Phi2)]
- constants: A=1.35e4 km/s; B=-1.48; H=7540 (sd 160) km/s; xi=215 deg (sd 5); K=2.4e5 (sd 0.4e5) km/s
- units: km/s
- scatter: none given
- valid: as fitted
- source: Baker et al. 2008, arXiv:0802.0416
- locator: Eqs. 1-4
- planner_read: text

### vanmeter10_outofplane_kick
- quantity: Out-of-plane kick with eta^2, eta^3 and asymmetric terms
- form: V_par = (K2 eta^2 + K3 eta^3)/(q+1) [q al1_perp cos(phi1-Phi1) - al2_perp cos(phi2-Phi2)] + KS (q-1) eta^2/(q+1)^3 [q^2 al1_perp cos(phi1-Phi1) + al2_perp cos(phi2-Phi2)]
- constants: fit 2 (printed values): K2=32092, K3=108897, KS=15375 km/s; fit 1: K3=115800, KS=17560 km/s, 1-sigma ranges 28900-32550 (K2), 107300-121900 (K3), 15900-19000 (KS)
- units: km/s; angles in radians
- scatter: none given
- valid: 95 runs
- source: van Meter et al. 2010, arXiv:1003.3865
- locator: Eq. 7 and fit paragraph
- planner_read: text
- notes: In-plane terms as Eqs. 5, 6 (same form as Baker).

### lousto11_superkick_cubic
- quantity: Superkick amplitude with cubic spin terms
- form: V = V1 cos(phi-phi1) + V3 cos(3 phi - 3 phi3); V1 = V11 al + V13 al^3; V3 = V31 al + V33 al^3
- constants: V11=3681.77 (sd 2.66); V13=-15.46 (sd 2.66); V31=15.65 (sd 3.01); V33=105.90 (sd 4.50) km/s
- units: km/s
- scatter: none given
- valid: equal mass, equal and opposite in-plane spins
- source: Lousto & Zlochower 2011, arXiv:1108.2009 and 1201.1923
- locator: Eq. 1 / Eq. 5
- planner_read: text

### lousto11_hangup_kick
- quantity: Hangup kick amplitude
- form: v_par = 16 eta^2/(1+q) |al2_perp - q al1_perp| [V11 + V_A S~ + V_B S~^2 + V_C S~^3] cos(phi_Delta - phi1); S~ = 2 (al2z + q^2 al1z)/(1+q)^2
- constants: V11=3677.76 (sd 15.17); V_A=2481.21 (sd 67.09); V_B=1792.45 (sd 92.98); V_C=1506.52 (sd 286.61) km/s
- units: km/s
- scatter: none given
- valid: spins up to the simulated set; series converges slowly
- source: Lousto & Zlochower 2011, PRL, arXiv:1108.2009
- locator: Eqs. 3, 4
- planner_read: text
- notes: A, B, C are V_A, V_B, V_C. Resummed variant V1 = D al sin th (1+E al cos th)/(1+F al cos th): see lousto12 block.

### lousto12_hangup_resummed
- quantity: Resummed hangup form
- form: V1 = D al sin th (1 + E al cos th)/(1 + F al cos th)
- constants: D=3684.73 (sd 5.67) km/s; E=0.0705 (sd 0.0127); F=-0.6238 (sd 0.0098)
- units: km/s
- scatter: none given
- valid: equal mass
- source: Lousto et al. 2012, arXiv:1201.1923
- locator: Eq. 8
- planner_read: text

### lousto12_kick_statistical
- quantity: Recoil formula used by Lousto et al. 2012 for population studies
- form: V = v_m e1 + v_perp (cos xi e1 + sin xi e2) + v_par n_par; v_m = A_m eta^2 (1-q)/(1+q) [1 + B_m eta]; v_perp = H eta^2/(1+q) (al2_par - q al1_par); v_par = 16 eta^2/(1+q) [V11 + V_A S~z + V_B S~z^2 + V_C S~z^3] |al2_perp - q al1_perp| cos(phi_D - phi1); S~ = 2 (al2 + q^2 al1)/(1+q)^2
- constants: H=6.9e3 km/s; A_m=1.2e4 km/s; B_m=-0.93; xi=145 deg; V values as lousto11_hangup_kick
- units: km/s
- scatter: none given
- valid: statistical model
- source: Lousto et al. 2012, Phys. Rev. D, arXiv:1201.1923
- locator: Eq. 12
- planner_read: text

### lousto_zlochower13_crosskick
- quantity: Cross-kick terms (hangup plus non-linear precessing)
- form: V1 = C1 al sin th + C2 al^2 sin th cos th + C3 al^3 sin th cos^2 th + V_hang; adopted C2=1140, C3=2481 km/s (values as quoted by Gerosa & Kesden 2016); al = al1/2 in this paper convention
- constants: V_hang = 3677.76 al sin th + 2481.21 al^2 sin th cos th + 1792.45 al^3 sin th cos^2 th + 1506.52 al^4 sin th cos^3 th; C2=1140; C3=2481
- units: km/s
- scatter: none given
- valid: precessing configurations of the paper
- source: Gerosa & Kesden 2016, arXiv:1605.01067 (citing Lousto & Zlochower, arXiv:1211.7099)
- locator: Eq. 47
- planner_read: text

### gerosa_kesden16_kick
- quantity: Kick formula set of the precession package
- form: v_k = sqrt(v_m^2 + 2 v_m v_perp cos zeta + v_perp^2 + v_par^2); v_m = A eta^2 ((1-q)/(1+q))(1+B eta); v_perp = H eta^2 Delta_par; v_par = 16 eta^2 [Delta_perp (V11 + 2 V_A x + 4 V_B x^2 + 8 V_C x^3) + 2 chi~_perp Delta_par (C2 + 2 C3 x)] cos Theta; x = chi~_par
- constants: A=1.2e4; B=-0.93; H=6.9e3; V11=3677.76; V_A=2481.21; V_B=1792.45; V_C=1506.52; C2=1140; C3=2481 km/s; zeta=145 deg
- units: km/s
- scatter: none given
- valid: separations <~ 10 M
- source: Gerosa & Kesden 2016, Phys. Rev. D, arXiv:1605.01067
- locator: Eqs. 44-47
- planner_read: text
- notes: Theta is taken uniform in [0, pi].

### gerosa_kesden16_spin
- quantity: Final spin as implemented in the precession package
- form: chi_f = min(1, |chit + (q/(1+q)^2) l Lhat|); l = 2 sqrt3 + t2 eta + t3 eta^2 + s4 ((1+q)^4/(1+q^2)^2) chit^2 + (s5 eta + t0 + 2)((1+q)^2/(1+q^2)) chit_par; chit = (q^2 chi2 + chi1)/(1+q)^2
- constants: t0=-2.8904; t2=-3.51712; t3=2.5763; s4=-0.1229; s5=0.4537
- units: dimensionless
- scatter: none given
- valid: as above
- source: Gerosa & Kesden 2016, arXiv:1605.01067 (Barausse & Rezzolla 2009)
- locator: Eqs. 42, 43
- planner_read: text

### berti06_qnm_fit_form
- quantity: Kerr quasinormal mode frequency and quality factor fits
- form: F = M omega_lmn = f1 + f2 (1-j)^f3 ; Q_lmn = q1 + q2 (1-j)^q3 ; tau = 2Q/omega; j = J/M^2
- constants: coefficients in the three table blocks
- units: G=c=1; omega = 2 pi f
- scatter: none given
- valid: j in [0, 0.99]; the table lists the maximum percent error per row
- source: Berti, Cardoso & Will 2006, Phys. Rev. D 73, 064030, arXiv:gr-qc/0512160
- locator: Eqs. E1, E2; Q = pi f tau Eq.
- planner_read: text

### echeverria89_qnm_220
- quantity: Echeverria (1989) fit for the l=m=2 fundamental mode, as stated by Berti et al.
- form: F220 ~ 1 - 0.63 (1-j)^0.3 ; Q220 ~ 2 (1-j)^-0.45
- constants: 1, 0.63, 0.3; 2, -0.45
- units: M omega; dimensionless
- scatter: none given
- valid: l=m=2, n=0
- source: Berti, Cardoso & Will 2006, Phys. Rev. D 73, 064030, arXiv:gr-qc/0512160 (Echeverria 1989)
- locator: Eqs. E3, E4
- planner_read: text

### berti06_qnm_table_l2
- quantity: Ringdown fit coefficients for l=2, all m, n=0,1,2
- form: F=f1+f2(1-j)^f3; Q=q1+q2(1-j)^q3
- constants: (m=2,n=0): f=1.5251,-1.1568,0.1292 (1.85%); q=0.7000,1.4187,-0.4990 (0.88%); (m=2,n=1): f=1.3673,-1.0260,0.1628 (1.56%); q=0.1000,0.5436,-0.4731 (1.69%); (m=2,n=2): f=1.3223,-1.0257,0.1860 (1.91%); q=-0.1000,0.4206,-0.4256 (2.52%); (m=1,n=0): f=0.6000,-0.2339,0.4175 (2.03%); q=-0.3000,2.3561,-0.2277 (3.65%); (m=1,n=1): f=0.5800,-0.2416,0.4708 (2.40%); q=-0.3300,0.9501,-0.2072 (3.18%); (m=1,n=2): f=0.5660,-0.2740,0.4960 (4.04%); q=-0.1000,0.4173,-0.2774 (2.46%); (m=0,n=0): f=0.4437,-0.0739,0.3350 (1.04%); q=4.0000,-1.9550,0.1420 (2.63%); (m=0,n=1): f=0.4185,-0.0768,0.4355 (1.50%); q=1.2500,-0.6359,0.1614 (4.01%); (m=0,n=2): f=0.3734,-0.0794,0.6306 (2.72%); q=0.5600,-0.2589,0.3034 (4.33%); (m=-1,n=0): f=0.3441,0.0293,2.0010 (0.07%); q=2.0000,0.1078,5.0069 (2.82%); (m=-1,n=1): f=0.3165,0.0301,2.3415 (0.05%); q=0.6100,0.0276,13.1683 (0.67%); (m=-1,n=2): f=0.2696,0.0315,2.7755 (0.43%); q=0.2900,0.0276,6.4715 (2.40%); (m=-2,n=0): f=0.2938,0.0782,1.3546 (0.63%); q=1.6700,0.4192,1.4700 (0.71%); (m=-2,n=1): f=0.2528,0.0921,1.3344 (0.87%); q=0.4550,0.1729,1.3617 (0.79%); (m=-2,n=2): f=0.1873,0.1117,1.3322 (1.34%); q=0.1850,0.1266,1.3661 (1.16%)
- units: dimensionless
- scatter: none given
- valid: j in [0,0.99]; percent = maximum fit error
- source: Berti, Cardoso & Will 2006, Phys. Rev. D 73, 064030, arXiv:gr-qc/0512160
- locator: Table VIII
- planner_read: text
- notes: m is printed only on the first row of each group.

### berti06_qnm_table_l3
- quantity: Ringdown fit coefficients for l=3, all m, n=0,1,2
- form: F=f1+f2(1-j)^f3; Q=q1+q2(1-j)^q3
- constants: (m=3,n=0): f=1.8956,-1.3043,0.1818 (1.36%); q=0.9000,2.3430,-0.4810 (0.42%); (m=3,n=1): f=1.8566,-1.2818,0.1934 (1.35%); q=0.2274,0.8173,-0.4731 (0.88%); (m=3,n=2): f=1.8004,-1.2558,0.2133 (1.28%); q=0.0400,0.5445,-0.4539 (1.52%); (m=2,n=0): f=1.1481,-0.5552,0.3002 (1.09%); q=0.8313,2.3773,-0.3655 (1.28%); (m=2,n=1): f=1.1226,-0.5471,0.3264 (1.23%); q=0.2300,0.8025,-0.3684 (0.51%); (m=2,n=2): f=1.0989,-0.5550,0.3569 (1.41%); q=0.1000,0.4804,-0.3784 (0.81%); (m=1,n=0): f=0.8345,-0.2405,0.4095 (1.12%); q=23.8450,-20.7240,0.03837 (3.47%); (m=1,n=1): f=0.8105,-0.2342,0.4660 (1.55%); q=8.8530,-7.8506,0.03418 (3.64%); (m=1,n=2): f=0.7684,-0.2252,0.5805 (2.67%); q=2.1800,-1.6273,0.1136 (4.04%); (m=0,n=0): f=0.6873,-0.09282,0.3479 (0.83%); q=6.7841,-3.6112,0.09480 (3.99%); (m=0,n=1): f=0.6687,-0.09155,0.4021 (0.95%); q=2.0075,-0.9930,0.12297 (4.18%); (m=0,n=2): f=0.6343,-0.08915,0.5117 (1.28%); q=0.9000,-0.3409,0.2679 (2.89%); (m=-1,n=0): f=0.5751,0.02508,3.1360 (0.42%); q=3.0464,0.1162,-0.2812 (2.65%); (m=-1,n=1): f=0.5584,0.02514,3.4154 (0.42%); q=1.2000,-0.1928,0.1037 (2.75%); (m=-1,n=2): f=0.5271,0.02561,3.8011 (0.29%); q=1.0000,-0.4424,0.02467 (3.15%); (m=-2,n=0): f=0.5158,0.08195,1.4084 (0.35%); q=2.9000,0.3356,2.3050 (0.72%); (m=-2,n=1): f=0.4951,0.08577,1.4269 (0.41%); q=0.9000,0.1295,1.6142 (0.80%); (m=-2,n=2): f=0.4567,0.09300,1.4469 (0.53%); q=0.4900,0.0848,1.9737 (0.52%); (m=-3,n=0): f=0.4673,0.1296,1.3255 (0.61%); q=2.5500,0.6576,1.3378 (0.79%); (m=-3,n=1): f=0.4413,0.1387,1.3178 (0.68%); q=0.7900,0.2381,1.3706 (0.73%); (m=-3,n=2): f=0.3933,0.1555,1.3037 (0.82%); q=0.4070,0.1637,1.3819 (0.88%)
- units: dimensionless
- scatter: none given
- valid: j in [0,0.99]; percent = maximum fit error
- source: Berti, Cardoso & Will 2006, Phys. Rev. D 73, 064030, arXiv:gr-qc/0512160
- locator: Table IX
- planner_read: text
- notes: m is printed only on the first row of each group.

### berti06_qnm_table_l4
- quantity: Ringdown fit coefficients for l=4, all m, n=0,1,2
- form: F=f1+f2(1-j)^f3; Q=q1+q2(1-j)^q3
- constants: (m=4,n=0): f=2.3000,-1.5056,0.2244 (1.83%); q=1.1929,3.1191,-0.4825 (0.37%); (m=4,n=1): f=2.3000,-1.5173,0.2271 (1.75%); q=0.3000,1.1034,-0.4703 (0.77%); (m=4,n=2): f=2.3000,-1.5397,0.2321 (1.61%); q=0.1100,0.6997,-0.4607 (0.10%); (m=3,n=0): f=1.6869,-0.8862,0.2822 (1.05%); q=1.4812,2.8096,-0.4271 (0.14%); (m=3,n=1): f=1.6722,-0.8843,0.2923 (1.10%); q=0.4451,0.9569,-0.4250 (0.37%); (m=3,n=2): f=1.6526,-0.8888,0.3081 (1.15%); q=0.2200,0.5904,-0.4236 (0.66%); (m=2,n=0): f=1.2702,-0.4685,0.3835 (1.11%); q=-3.6000,7.7749,-0.1491 (0.97%); (m=2,n=1): f=1.2462,-0.4580,0.4139 (1.39%); q=-1.5000,2.8601,-0.1392 (0.12%); (m=2,n=2): f=1.2025,-0.4401,0.4769 (2.26%); q=-1.5000,2.2784,-0.1124 (0.31%); (m=1,n=0): f=1.0507,-0.2478,0.4348 (0.97%); q=14.0000,-9.8240,0.09047 (0.81%); (m=1,n=1): f=1.0337,-0.2439,0.4695 (1.15%); q=4.2000,-2.8399,0.1081 (0.91%); (m=1,n=2): f=1.0019,-0.2374,0.5397 (1.53%); q=2.2000,-1.4195,0.1372 (0.53%); (m=0,n=0): f=0.9175,-0.1144,0.3511 (0.75%); q=7.0000,-2.7934,0.1708 (0.26%); (m=0,n=1): f=0.9028,-0.1127,0.3843 (0.82%); q=2.2000,-0.8308,0.2023 (0.26%); (m=0,n=2): f=0.8751,-0.1096,0.4516 (0.96%); q=1.2000,-0.4159,0.2687 (0.60%); (m=-1,n=0): f=0.7908,0.02024,5.4628 (0.96%); q=4.6000,-0.4038,0.4629 (2.52%); (m=-1,n=1): f=0.7785,0.02005,5.8547 (0.98%); q=1.6000,-0.2323,0.2306 (2.37%); (m=-1,n=2): f=0.7549,0.01985,6.5272 (0.96%); q=1.6000,-0.8136,0.03163 (2.32%); (m=-2,n=0): f=0.7294,0.07842,1.5646 (0.23%); q=4.0000,0.2777,2.0647 (2.11%); (m=-2,n=1): f=0.7154,0.07979,1.5852 (0.25%); q=1.3200,0.08694,4.3255 (0.75%); (m=-2,n=2): f=0.6885,0.08259,1.6136 (0.32%); q=0.7500,0.05803,3.7971 (0.66%); (m=-3,n=0): f=0.6728,0.1338,1.3413 (0.43%); q=3.700,0.5829,1.6681 (0.45%); (m=-3,n=1): f=0.6562,0.1377,1.3456 (0.46%); q=1.1800,0.2111,1.4129 (0.70%); (m=-3,n=2): f=0.6244,0.1454,1.3513 (0.52%); q=0.6600,0.1385,1.3742 (0.82%); (m=-4,n=0): f=0.6256,0.1800,1.3218 (0.62%); q=3.4000,0.8696,1.4074 (0.63%); (m=-4,n=1): f=0.6061,0.1869,1.3168 (0.67%); q=1.0800,0.3095,1.3279 (0.81%); (m=-4,n=2): f=0.5686,0.2003,1.3068 (0.74%); q=0.5980,0.2015,1.3765 (0.69%)
- units: dimensionless
- scatter: none given
- valid: j in [0,0.99]; percent = maximum fit error
- source: Berti, Cardoso & Will 2006, Phys. Rev. D 73, 064030, arXiv:gr-qc/0512160
- locator: Table X
- planner_read: text
- notes: m is printed only on the first row of each group.

### nanograv23_gw_hardening_time
- quantity: GW-only hardening time of a circular binary
- form: tau_gw = dt/dln a = (5/96) (G Mc/c^3)^(-5/3) (2 pi f_p)^(-8/3); f_p rest orbital frequency
- constants: 5/96, -5/3, -8/3
- units: s
- scatter: none given
- valid: circular, 0PN
- source: Agazie et al. (NANOGrav 15 yr, SMBHB) 2023, arXiv:2306.16220
- locator: Eq. 8
- planner_read: text

### nanograv23_galaxy_mass_function
- quantity: Galaxy stellar mass function form
- form: Psi(m,z) = ln(10) Psi0 (m/M_psi)^alpha_psi exp(-m/M_psi)
- constants: ln 10
- units: number per volume per dex
- scatter: none given
- valid: PTA population model
- source: Agazie et al. (NANOGrav 15 yr, SMBHB) 2023, arXiv:2306.16220
- locator: Eq. 15
- planner_read: text
- notes: Redshift dependence of the parameters is in the following equations.

### nanograv23_pair_fraction_merger_time
- quantity: Galaxy pair fraction and merger time forms
- form: P = P0 (m/1e11 Msun)^alpha_p (1+z)^beta_p q^gamma_p ; T = T0 (m/(1e11 Msun/h))^alpha_t (1+z)^beta_t q^gamma_t
- constants: parameter values in Table B1 (not recorded)
- units: dimensionless; time
- scatter: none given
- valid: PTA population model
- source: Agazie et al. (NANOGrav 15 yr, SMBHB) 2023, arXiv:2306.16220
- locator: Eqs. 19, 20
- planner_read: text

### nanograv23_mbh_bulge
- quantity: Black hole mass versus bulge mass form
- form: log10(M_BH/Msun) = mu + alpha_mu log10(M_bulge/1e11 Msun) + N(0, eps_mu)
- constants: 1e11 Msun pivot
- units: dex
- scatter: none given
- valid: PTA population model
- source: Agazie et al. (NANOGrav 15 yr, SMBHB) 2023, arXiv:2306.16220
- locator: Eq. 21
- planner_read: text

### quinlan96_eccentricity_growth_k1
- quantity: Eccentricity growth rate K1
- form: K1(e) = e (1-e^2)^k0 (k1 + k2 e); columns v/Vbin then (k0,k1,k2) for m1/m2=1 and (k0,k1,k2) for m1/m2=16
- constants: v/Vbin=0.01: 0.731,0.265,0.230 | 0.822,0.383,0.402; 0.032: 0.841,0.106,0.534 | 0.584,0.552,-0.140; 0.1: 0.724,0.053,0.275 | 0.381,0.202,-0.120; 0.32: 1.271,-0.198,0.445 | 0.739,-0.156,0.135; 1.00: 1.169,0.102,-0.022 | 1.221,-0.180,0.463
- units: dimensionless
- scatter: none given
- valid: monoenergetic stars
- source: Quinlan 1996, New Astronomy, arXiv:astro-ph/9601092
- locator: Eq. 25; Table 4
- planner_read: text
- notes: the exponent k0 is on the layout line above it.

### quinlan96_hardening_timescale
- quantity: Hardening time at constant H
- form: t_h = sigma/(G rho a H) ~ 4.3e7 yr (sigma/300 km/s)(1e3 Msun pc^-3/rho)(0.1 pc/a)(16/H)
- constants: 4.3e7 yr; 300, 1e3, 0.1, 16
- units: yr
- scatter: none given
- valid: hard binary
- source: Quinlan 1996, New Astronomy, arXiv:astro-ph/9601092
- locator: Eq. 30
- planner_read: text, but a table or figure value is not in the lines that the planner kept: 0.1
- notes: In the PDF text the exponent 7 is on the line above.

### baes02_hernquist_dispersion
- quantity: Isotropic velocity dispersion of the Hernquist model
- form: sigma^2(r) = r (1+r)^3 ln((1+r)/r) - r (25+52r+42r^2+12r^3)/(12 (1+r))
- constants: 25, 52, 42, 12, 12
- units: G=M=a=1
- scatter: none given
- valid: isotropic, no black hole
- source: Baes & Dejonghe 2002, arXiv:astro-ph/0207233 (Hernquist 1990)
- locator: Eq. 19
- planner_read: text

### jeans_solution_constant_beta
- quantity: Jeans solution for constant anisotropy with a central black hole
- form: sigma_r^2(r) = (1/(n r^(2 beta))) * integral_r^inf n(s) s^(2 beta) G (M(s)+M_BH)/s^2 ds
- constants: exact
- units: SI
- scatter: none given
- valid: constant beta, n sigma_r^2 -> 0 at infinity
- source: from wolf10_jeans_spherical
- locator: derivation
- planner_read: derived (no source text; from the definition)
- notes: Multiply the Jeans equation by the integrating factor r^(2 beta) and integrate from r to infinity.

### peters_merger_time_integral
- quantity: Exact 0PN merger time of an eccentric binary
- form: T = (12/19) (c0^4/beta) integral_0^e0 e^(29/19) [1+(121/304) e^2]^(1181/2299)/(1-e^2)^(3/2) de; beta = (64/5) G^3 m1 m2 (m1+m2)/c^5; c0 = a0 (1-e0^2) e0^(-12/19) [1+(121/304) e0^2]^(-870/2299)
- constants: 12/19, 29/19, 121/304, 1181/2299, 3/2
- units: s
- scatter: none given
- valid: 0PN
- source: from the burke_spolaor19 Peters blocks (Peters 1964)
- locator: derivation
- planner_read: derived (no source text; from the definition)
- notes: Integrate dt = de/(de/dt) with a(e) = c0 sigma(e). Mandel 2021 Eq. 1 prints the same integral.
