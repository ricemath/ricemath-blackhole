//! Value tests for the sources and derivations of the register rows of the Kerr, accretion, wind, tidal disruption, wave and orbit
//! functions. Each expected value is calculated in the test from the printed form of the source, or
//! from the starting equation of the derivation; no number of a fixture is typed here.

use ricemath_blackhole::{Settings, accretion, binary, gw, kerr, orbit, subgrid, tde, winds};

fn close(got: f64, want: f64, rel: f64) {
    assert!(
        (got - want).abs() <= rel * want.abs(),
        "got {got}, want {want}"
    );
}

// abramowicz2013 Eq. (30) with the sign of the code: the prograde orbit is at r = 1 for a = 1.
#[test]
fn photon_orbit_is_zero_of_the_circular_photon_condition() {
    for a in [-0.9, -0.3, 0.0, 0.5, 0.95] {
        let r = kerr::photon_orbit_radius_rg(a).unwrap();
        let f = r * r.sqrt() - 3.0 * r.sqrt() + 2.0 * a;
        assert!(f.abs() < 1e-12, "a = {a}: residual {f}");
    }
    close(kerr::photon_orbit_radius_rg(0.0).unwrap(), 3.0, 1e-14);
    close(kerr::photon_orbit_radius_rg(-1.0).unwrap(), 4.0, 1e-12);
}

// abramowicz2013 Eq. (32): printed prograde form with Z1, Z2; the retrograde orbit uses a -> -a.
#[test]
fn isco_matches_the_printed_closed_form() {
    for a in [0.0_f64, 0.3, 0.7, 0.9] {
        let z1 = 1.0 + (1.0 - a * a).cbrt() * ((1.0 + a).cbrt() + (1.0 - a).cbrt());
        let z2 = (3.0 * a * a + z1 * z1).sqrt();
        let pro = 3.0 + z2 - ((3.0 - z1) * (3.0 + z1 + 2.0 * z2)).sqrt();
        let retro = 3.0 + z2 + ((3.0 - z1) * (3.0 + z1 + 2.0 * z2)).sqrt();
        close(kerr::isco_radius_rg(a).unwrap(), pro, 1e-9);
        close(kerr::isco_radius_rg(-a).unwrap(), retro, 1e-9);
    }
}

// abramowicz2013 Eqs. (36), (39), (40): the ratios of the frequencies do not need the constants.
#[test]
fn kerr_frequencies_match_the_printed_forms() {
    let (m, a, x) = (10.0, 0.6, 9.0_f64);
    let f = kerr::orbital_frequency_hz(m, a, x).unwrap();
    let f2 = kerr::orbital_frequency_hz(m, a, 2.0 * x).unwrap();
    // Omega = 1/(x^(3/2) + a) in units of M: the products f (x^(3/2) + a) agree.
    close(f * (x.powf(1.5) + a), f2 * ((2.0 * x).powf(1.5) + a), 1e-12);
    // Mass scaling: f is proportional to 1/M.
    close(
        kerr::orbital_frequency_hz(2.0 * m, a, x).unwrap(),
        f / 2.0,
        1e-12,
    );
    let fr = kerr::radial_epicyclic_frequency_hz(m, a, x).unwrap();
    let want_r = 1.0 - 6.0 / x + 8.0 * a * x.powf(-1.5) - 3.0 * a * a / (x * x);
    close((fr / f).powi(2), want_r, 1e-11);
    let fv = kerr::vertical_epicyclic_frequency_hz(m, a, x).unwrap();
    let want_v = 1.0 - 4.0 * a * x.powf(-1.5) + 3.0 * a * a / (x * x);
    close((fv / f).powi(2), want_v, 1e-11);
}

// Derivation: E is stationary at the ISCO, and E^2 = 1 - 2/(3 r) there.
#[test]
fn energy_is_stationary_at_the_isco() {
    for a in [-0.8, 0.0, 0.5, 0.9] {
        let r = kerr::isco_radius_rg(a).unwrap();
        let h = 1e-4 * r;
        let de = (kerr::orbit_specific_energy(a, r + h).unwrap()
            - kerr::orbit_specific_energy(a, r - h).unwrap())
            / (2.0 * h);
        assert!(de.abs() < 1e-7, "a = {a}: dE/dr = {de}");
        let e = kerr::orbit_specific_energy(a, r).unwrap();
        close(e * e, 1.0 - 2.0 / (3.0 * r), 1e-9);
        close(kerr::isco_efficiency(a).unwrap(), 1.0 - e, 1e-9);
    }
}

// Derivation: the inverse of eta = 1 - E_isco returns the spin.
#[test]
fn spin_from_efficiency_round_trip() {
    for a in [-0.9, -0.2, 0.0, 0.4, 0.9] {
        let eta = kerr::isco_efficiency(a).unwrap();
        let back = kerr::spin_from_isco_efficiency(eta).unwrap();
        assert!((back - a).abs() < 1e-9, "a = {a}, back = {back}");
    }
}

// Derivation: F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(R_in/R)); ratios need no constants.
#[test]
fn thin_disc_flux_has_the_derived_form() {
    let (m, md, rin) = (1.0e7, 0.1, 6.0_f64);
    let f1 = accretion::thin_disc_flux(m, md, 20.0, rin).unwrap();
    let f2 = accretion::thin_disc_flux(m, md, 80.0, rin).unwrap();
    let want =
        (20.0_f64 / 80.0).powi(-3) * (1.0 - (rin / 20.0).sqrt()) / (1.0 - (rin / 80.0).sqrt());
    close(f1 / f2, want, 1e-12);
    close(
        accretion::thin_disc_flux(m, 2.0 * md, 20.0, rin).unwrap(),
        2.0 * f1,
        1e-12,
    );
    assert_eq!(accretion::thin_disc_flux(m, md, rin, rin).unwrap(), 0.0);
    let t1 = accretion::thin_disc_temperature(m, md, 20.0, rin).unwrap();
    let t2 = accretion::thin_disc_temperature(m, md, 80.0, rin).unwrap();
    close((t1 / t2).powi(4), want, 1e-11);
}

// Derivation: lambda = (1/4) (2/(5 - 3 g))^((5 - 3 g)/(2 (g - 1))); limits 1/4 and exp(3/2)/4.
#[test]
fn bondi_eigenvalue_matches_the_derived_form() {
    close(accretion::bondi_eigenvalue(5.0 / 3.0).unwrap(), 0.25, 1e-14);
    close(
        accretion::bondi_eigenvalue(1.0).unwrap(),
        1.5_f64.exp() / 4.0,
        1e-12,
    );
    for g in [1.1_f64, 1.4, 1.6] {
        let p = (5.0 - 3.0 * g) / (2.0 * (g - 1.0));
        let want = 0.25 * (2.0 / (5.0 - 3.0 * g)).powf(p);
        close(accretion::bondi_eigenvalue(g).unwrap(), want, 1e-11);
    }
    // Mdot = 4 pi lambda (G M)^2 rho / c^3 equals the Bondi-Hoyle form with k = 4 at v = 0, times lambda.
    let g = 1.4;
    let bondi = accretion::bondi_accretion_rate_msun_yr(1.0e6, 1.0e-20, 3.0e4, g).unwrap();
    let bhl = accretion::bondi_hoyle_lyttleton_rate_msun_yr(1.0e6, 1.0e-20, 3.0e4, 0.0).unwrap();
    close(bondi / bhl, accretion::bondi_eigenvalue(g).unwrap(), 1e-12);
}

// edgar2004 Eqs. (30), (31): R_B = 2 G M / c_s^2 (the setting factor 1 gives G M / c_s^2);
// Mdot proportional to M^2 rho / (c_s^2 + v^2)^(3/2).
#[test]
fn bondi_radius_and_bhl_scale_as_printed() {
    let r1 = accretion::bondi_radius(1.0e6, 1.0e4).unwrap();
    close(
        accretion::bondi_radius(2.0e6, 1.0e4).unwrap(),
        2.0 * r1,
        1e-12,
    );
    close(
        accretion::bondi_radius(1.0e6, 2.0e4).unwrap(),
        r1 / 4.0,
        1e-12,
    );
    let (cs, v) = (1.0e4_f64, 3.0e4_f64);
    let r0 = accretion::bondi_hoyle_lyttleton_rate_msun_yr(1.0e6, 1.0e-20, cs, 0.0).unwrap();
    let rv = accretion::bondi_hoyle_lyttleton_rate_msun_yr(1.0e6, 1.0e-20, cs, v).unwrap();
    close(rv / r0, (cs * cs / (cs * cs + v * v)).powf(1.5), 1e-12);
    let r2 = accretion::bondi_hoyle_lyttleton_rate_msun_yr(2.0e6, 1.0e-20, cs, v).unwrap();
    close(r2 / rv, 4.0, 1e-12);
}

// booth2009 Eq. (1) and Eq. (5): alpha times the BHL form, limited by the Eddington rate.
#[test]
fn capped_rate_is_boost_times_bhl_or_eddington() {
    let (m, rho, cs, v) = (1.0e6, 1.0e-24, 1.0e4, 5.0e3);
    let bhl = accretion::bondi_hoyle_lyttleton_rate_msun_yr(m, rho, cs, v).unwrap();
    let edd = accretion::eddington_accretion_rate_msun_yr(m).unwrap();
    assert!(100.0 * bhl < edd);
    close(
        subgrid::capped_bondi_rate_msun_yr(m, rho, cs, v, 100.0).unwrap(),
        100.0 * bhl,
        1e-12,
    );
    close(
        subgrid::capped_bondi_rate_msun_yr(m, 1.0e-10, cs, v, 100.0).unwrap(),
        edd,
        1e-12,
    );
}

// schaye2015 Eq. (9): min(C^-1 (c_s/V)^3, 1).
#[test]
fn rotation_factor_matches_eq_9() {
    close(
        subgrid::rotation_limited_accretion_factor(1.0, 2.0, 2.0).unwrap(),
        0.125 / 2.0,
        1e-14,
    );
    assert_eq!(
        subgrid::rotation_limited_accretion_factor(1.0, 2.0, 0.1).unwrap(),
        1.0
    );
}

// king2015 Eq. (39): M = f_g kappa sigma^4 / (pi G^2).
#[test]
fn momentum_driven_mass_scales_as_eq_39() {
    let m = winds::momentum_driven_critical_mass_msun(200.0, 0.16).unwrap();
    close(
        winds::momentum_driven_critical_mass_msun(400.0, 0.16).unwrap(),
        16.0 * m,
        1e-12,
    );
    close(
        winds::momentum_driven_critical_mass_msun(200.0, 0.08).unwrap(),
        m / 2.0,
        1e-12,
    );
}

// zubovas2012 Eq. (6): v = (2 eta l q sigma^2 c / 3)^(1/3); derivation: outer shock is (g + 1)/2 v.
#[test]
fn energy_driven_speeds_match_eq_6_and_the_shock_jump() {
    let v = winds::energy_driven_shell_speed_km_s(200.0, 0.5, 6.0).unwrap();
    close(
        winds::energy_driven_shell_speed_km_s(400.0, 0.5, 6.0).unwrap(),
        v * 4.0_f64.cbrt(),
        1e-12,
    );
    close(
        winds::energy_driven_shell_speed_km_s(200.0, 4.0, 6.0).unwrap(),
        v * 2.0,
        1e-12,
    );
    close(
        winds::energy_driven_shell_speed_km_s(200.0, 0.5, 48.0).unwrap(),
        v * 2.0,
        1e-12,
    );
    let out = winds::energy_driven_outflow_speed_km_s(200.0, 0.5, 6.0, 5.0 / 3.0).unwrap();
    close(out, v * 4.0 / 3.0, 1e-12);
}

// ---------------------------------------------------------------------------------------------------
// tidal disruption, waves, binary and orbit rows

fn consts() -> (f64, f64, f64, f64, f64) {
    let k = &Settings::DEFAULT.constants;
    (
        k.gravitational_constant.value(),
        k.speed_of_light.value(),
        k.solar_mass_parameter.value(),
        k.solar_radius.value(),
        k.astronomical_unit.value(),
    )
}

// stone2016 Eqs. (7), (22) and Section 2.2 with the default settings (eta = 1, k = 1, x = 2).
#[test]
fn tde_forms_match_the_printed_equations() {
    let (g, c, gms, rsun, _) = consts();
    let (mm, m, r) = (3.0e6, 0.8, 1.3);
    let rt = tde::tidal_radius(mm, m, r).unwrap();
    close(rt, r * rsun * (mm / m).cbrt(), 1e-12);
    let rp = 0.25 * rt;
    close(
        tde::penetration_factor(mm, m, r, rp).unwrap(),
        rt / rp,
        1e-12,
    );
    close(
        tde::debris_energy_spread(mm, m, r).unwrap(),
        gms * mm * r * rsun / (rt * rt),
        1e-12,
    );
    // Hills mass: r_t(M_H) = 2 G M_H / c^2.
    let mh = tde::hills_mass_msun(m, r).unwrap();
    let rt_h = tde::tidal_radius(mh, m, r).unwrap();
    close(rt_h, 2.0 * gms * mh / (c * c), 1e-9);
    // printed form M_H^(2/3) = R c^2 / (2 G m^(1/3)) with masses in kilograms.
    let (mk, rk) = (m * gms / g, r * rsun);
    let mhk = (rk * c * c / (2.0 * g * mk.cbrt())).powf(1.5);
    close(mh, mhk / (gms / g), 1e-9);
}

// derived: the energy law, the peak m/(3 t_fb) and the seam of the rate.
#[test]
fn tde_fallback_rate_has_the_derived_form() {
    let (_, _, gms, _, _) = consts();
    let (mm, m, r) = (1.0e6, 1.0, 1.0);
    let tfb = tde::fallback_time_yr(mm, m, r).unwrap();
    let peak = tde::peak_fallback_rate_msun_yr(mm, m, r).unwrap();
    close(peak, m / (3.0 * tfb), 1e-12);
    close(
        tde::fallback_rate_msun_yr(tfb, mm, m, r).unwrap(),
        peak,
        1e-12,
    );
    close(
        tde::fallback_rate_msun_yr(2.0 * tfb, mm, m, r).unwrap(),
        peak * 2.0_f64.powf(-5.0 / 3.0),
        1e-12,
    );
    assert_eq!(
        tde::fallback_rate_msun_yr(0.5 * tfb, mm, m, r).unwrap(),
        0.0
    );
    // E(t) = (1/2) (2 pi G M / t)^(2/3); -dE/dt by central differences is proportional to t^(-5/3).
    let e = |t: f64| 0.5 * (2.0 * core::f64::consts::PI * gms * mm / t).powf(2.0 / 3.0);
    let de = |t: f64| -(e(t * 1.0001) - e(t * 0.9999)) / (t * 0.0002);
    close(de(1.0e6) / de(2.0e6), 2.0_f64.powf(5.0 / 3.0), 1e-6);
}

// romano2024 Eq. (48): the code is 3/2 of the printed mu(g).
#[test]
fn hellings_downs_is_three_halves_of_the_printed_curve() {
    for g in [0.3, 1.0, 2.0, 3.0] {
        let x = (1.0 - f64::cos(g)) / 2.0;
        let mu = 1.0 / 3.0 - x / 6.0 + x * x.ln();
        close(gw::hellings_downs(g).unwrap(), 1.5 * mu, 1e-12);
    }
    assert_eq!(gw::hellings_downs(0.0).unwrap(), 0.5);
}

// enoki2007 Eq. (2.3).
#[test]
fn eccentricity_enhancement_matches_the_printed_form() {
    let e: f64 = 0.5;
    let want = (1.0 + 73.0 / 24.0 * e.powi(2) + 37.0 / 96.0 * e.powi(4)) / (1.0 - e * e).powf(3.5);
    close(binary::eccentricity_enhancement(e).unwrap(), want, 1e-12);
}

// derived: second time derivative of the quadrupole of two equal masses by central differences.
#[test]
fn strain_face_on_follows_from_the_quadrupole() {
    let (g, c, gms, _, _) = consts();
    let pc = Settings::DEFAULT.constants.parsec.value();
    let (m1, f, d_mpc) = (1.0e9_f64, 1.0e-8_f64, 100.0_f64);
    let mt = 2.0 * m1 * gms / g; // total mass in kg
    let mu = mt / 4.0;
    let mchirp_msun = m1 * 2.0_f64.powf(-0.2);
    let w = core::f64::consts::PI * f;
    let a = (g * mt / (w * w)).cbrt();
    let d = d_mpc * 1.0e6 * pc;
    let hp = |t: f64| {
        let ixx = mu * a * a * (w * t).cos().powi(2);
        let iyy = mu * a * a * (w * t).sin().powi(2);
        (ixx - iyy) / 2.0
    };
    let dt = 1.0 / (w * 200.0);
    let d2 = (hp(dt) - 2.0 * hp(0.0) + hp(-dt)) / (dt * dt);
    let amp = (2.0 * g / (c.powi(4) * d) * d2).abs();
    close(
        gw::strain_amplitude_face_on(mchirp_msun, f, d_mpc).unwrap(),
        amp,
        1e-4,
    );
}

// stairs2003 Eqs. (6), (8), (10).
#[test]
fn orbit_forms_match_the_printed_equations() {
    let (_, c, gms, _, au) = consts();
    let (e, ea, i, w) = (0.6_f64, 1.0_f64, 0.9_f64, 0.7_f64);
    let f = orbit::true_anomaly_rad(ea, e).unwrap();
    close(
        (f / 2.0).tan(),
        ((1.0 + e) / (1.0 - e)).sqrt() * (ea / 2.0).tan(),
        1e-12,
    );
    let a = 2.0;
    let s = (1.0 - e * e).sqrt();
    let x = a * au * i.sin() / c;
    let want = x * w.sin() * (ea.cos() - e) + x * s * w.cos() * ea.sin();
    close(orbit::roemer_delay_s(a, e, i, w, ea).unwrap(), want, 1e-12);
    let m = 4.0e6;
    let r = gms * m / (c * c * c);
    let arg = 1.0 - e * ea.cos() - i.sin() * (w.sin() * (ea.cos() - e) + s * w.cos() * ea.sin());
    close(
        orbit::shapiro_delay_s(m, e, i, w, ea).unwrap(),
        -2.0 * r * arg.ln(),
        1e-12,
    );
}

// derived: v = dz/dt by central differences of the line of sight (roemer delay times c / AU is z).
#[test]
fn orbit_velocity_is_the_time_derivative_of_the_line_of_sight() {
    let (_, c, gms, _, au) = consts();
    let (m, a, e, i, w, ea) = (4.0e6_f64, 1000.0_f64, 0.5_f64, 0.8_f64, 0.4_f64, 1.1_f64);
    let z = |x: f64| orbit::roemer_delay_s(a, e, i, w, x).unwrap() * c; // metres
    let h = 1e-5;
    let dz_de = (z(ea + h) - z(ea - h)) / (2.0 * h);
    let n = (gms * m / (a * au).powi(3)).sqrt();
    let v = dz_de * n / (1.0 - e * ea.cos()) / 1000.0;
    close(
        orbit::radial_velocity_km_s(m, a, e, i, w, ea).unwrap(),
        v,
        1e-7,
    );
}

// derived: the three rotated components have the length r = a (1 - e cos E).
#[test]
fn orbit_sky_offsets_have_the_derived_norm() {
    let (c, au) = (consts().1, consts().4);
    let (a, e, i, node, w, ea) = (0.5_f64, 0.4_f64, 1.2_f64, 0.9_f64, 2.0_f64, 0.8_f64);
    let n = orbit::sky_offset_north_arcsec(a, e, i, node, w, ea).unwrap();
    let ea_ = orbit::sky_offset_east_arcsec(a, e, i, node, w, ea).unwrap();
    let z = orbit::roemer_delay_s(a, e, i, w, ea).unwrap() * c / au;
    let r = a * (1.0 - e * ea.cos());
    close((n * n + ea_ * ea_ + z * z).sqrt(), r, 1e-12);
    // face-on, node 0: north = r cos u, east = r sin u with u = w + f.
    let u = w + orbit::true_anomaly_rad(ea, e).unwrap();
    close(
        orbit::sky_offset_north_arcsec(a, e, 0.0, 0.0, w, ea).unwrap(),
        r * u.cos(),
        1e-12,
    );
    close(
        orbit::sky_offset_east_arcsec(a, e, 0.0, 0.0, w, ea).unwrap(),
        r * u.sin(),
        1e-12,
    );
}

// derived: redshift is the potential plus the transverse Doppler term; the precession is 6 pi (GM)^2/(c^2 h^2).
#[test]
fn orbit_redshift_and_precession_have_the_derived_form() {
    let (_, c, gms, _, au) = consts();
    let (m, a, e, ea) = (4.0e6_f64, 1000.0_f64, 0.5_f64, 1.1_f64);
    let (gm, am) = (gms * m, a * au);
    let r = am * (1.0 - e * ea.cos());
    let v2 = gm * (2.0 / r - 1.0 / am);
    let want = gm / (r * c * c) + v2 / (2.0 * c * c);
    close(
        orbit::relativistic_redshift(m, a, e, ea).unwrap(),
        want,
        1e-12,
    );
    let h2 = gm * am * (1.0 - e * e);
    let want = 6.0 * core::f64::consts::PI * gm * gm / (c * c * h2);
    close(
        orbit::schwarzschild_precession_rad(m, a, e).unwrap(),
        want,
        1e-12,
    );
}
