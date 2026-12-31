//! Tests of `tde`: fixtures from tools/oracle/tde.py, identities, invalid inputs, seams, settings and a
//! Monte Carlo check with a fixed seed.

#![expect(
    clippy::float_cmp,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::many_single_char_names,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::cast_precision_loss,
    reason = "test and example code: the lint is normal here"
)]
#![expect(
    clippy::unreadable_literal,
    reason = "test and example code: the lint is normal here"
)]

use ricemath_blackhole::{
    Error, Measured, Settings, UncertainError, WarningKind, accretion, tde as t,
};

#[path = "support/validation.rs"]
mod validation;

const DATA: &str = include_str!("data/tde.tsv");
const YEAR: f64 = 31_557_600.0;

fn close(got: f64, want: f64, rel: f64) -> bool {
    got == want || (got - want).abs() <= rel * want.abs()
}

fn out_of_range<T: core::fmt::Debug>(r: Result<T, Error>, arg: &str) {
    match r {
        Err(Error::OutOfRange { argument }) => assert_eq!(argument, arg),
        other => panic!("want OutOfRange({arg}), got {other:?}"),
    }
}

fn run(name: &str, x: &[f64]) -> (f64, Vec<f64>) {
    let s = &Settings::DEFAULT;
    macro_rules! go3 {
        ($plain:ident, $prop:ident) => {{
            let p = t::$prop(s, &[x[0], x[1], x[2]], &[0.0; 3], None).unwrap();
            (t::$plain(x[0], x[1], x[2]).unwrap(), p.gradient.to_vec())
        }};
    }
    match name {
        "tidal_radius" => go3!(tidal_radius, tidal_radius_propagate),
        "tidal_radius_rg" => go3!(tidal_radius_rg, tidal_radius_rg_propagate),
        "debris_energy_spread" => go3!(debris_energy_spread, debris_energy_spread_propagate),
        "fallback_time_yr" => go3!(fallback_time_yr, fallback_time_yr_propagate),
        "peak_fallback_rate_msun_yr" => {
            go3!(
                peak_fallback_rate_msun_yr,
                peak_fallback_rate_msun_yr_propagate
            )
        }
        "peak_fallback_eddington_ratio" => {
            go3!(
                peak_fallback_eddington_ratio,
                peak_fallback_eddington_ratio_propagate
            )
        }
        "super_eddington_end_time_yr" => {
            go3!(
                super_eddington_end_time_yr,
                super_eddington_end_time_yr_propagate
            )
        }
        "penetration_factor" => {
            let p = t::penetration_factor_propagate(s, &[x[0], x[1], x[2], x[3]], &[0.0; 4], None)
                .unwrap();
            (
                t::penetration_factor(x[0], x[1], x[2], x[3]).unwrap(),
                p.gradient.to_vec(),
            )
        }
        "hills_mass_msun" => {
            let p = t::hills_mass_msun_propagate(s, &[x[0], x[1]], &[0.0; 2], None).unwrap();
            (t::hills_mass_msun(x[0], x[1]).unwrap(), p.gradient.to_vec())
        }
        "fallback_rate_msun_yr" => {
            let p =
                t::fallback_rate_msun_yr_propagate(s, &[x[0], x[1], x[2], x[3]], &[0.0; 4], None)
                    .unwrap();
            (
                t::fallback_rate_msun_yr(x[0], x[1], x[2], x[3]).unwrap(),
                p.gradient.to_vec(),
            )
        }
        _ => panic!("unknown function {name}"),
    }
}

#[test]
fn fixtures_values_and_derivatives() {
    let mut rows = 0;
    for line in DATA.lines() {
        let f: Vec<&str> = line.split('\t').collect();
        assert_eq!(f.len(), 10);
        let x: Vec<f64> = f[1..5]
            .iter()
            .filter(|v| !v.is_empty())
            .map(|v| v.parse().unwrap())
            .collect();
        let want: f64 = f[5].parse().unwrap();
        let (value, grad) = run(f[0], &x);
        validation::note(f[0], value, want, 1e-12);
        assert!(
            close(value, want, 1e-12),
            "{} {x:?}: {value} vs {want}",
            f[0]
        );
        for (i, gi) in grad.iter().enumerate() {
            let d: f64 = f[6 + i].parse().unwrap();
            assert!(
                (gi - d).abs() <= 1e-8 * d.abs() + 1e-30,
                "{} d{i}: {gi} vs {d}",
                f[0]
            );
        }
        rows += 1;
    }
    assert_eq!(rows, DATA.lines().count());
    assert_eq!(rows, 37);
}

#[test]
fn hills_mass_identity_with_changed_settings() {
    let mut s = Settings::DEFAULT;
    for (x, eta) in [(2.0, 1.0), (1.0, 1.0), (6.0, 1.0), (3.5, 0.7), (2.0, 1.8)] {
        s.hills_critical_radius_rg = Measured::exact(x);
        s.tidal_radius_structure_factor = Measured::exact(eta);
        for (m, r) in [(1.0, 1.0), (0.3, 0.4), (5.0, 3.0)] {
            let mh = t::hills_mass_msun_with(&s, m, r).unwrap();
            let rg = t::tidal_radius_rg_with(&s, mh, m, r).unwrap();
            assert!(close(rg, x, 1e-12), "x {x} eta {eta}: {rg}");
        }
    }
}

#[test]
fn penetration_one_at_the_tidal_radius() {
    let rt = t::tidal_radius(2.0e6, 0.8, 0.9).unwrap();
    assert!(close(
        t::penetration_factor(2.0e6, 0.8, 0.9, rt).unwrap(),
        1.0,
        1e-14
    ));
    assert!(close(
        t::penetration_factor(2.0e6, 0.8, 0.9, rt / 3.0).unwrap(),
        3.0,
        1e-14
    ));
}

#[test]
fn rate_at_peak_and_at_eddington() {
    let s = Settings::DEFAULT;
    for (m, sm, sr) in [(1.0e6, 1.0, 1.0), (3.0e5, 2.0, 1.7), (1.0e7, 0.5, 0.6)] {
        let tf = t::fallback_time_yr(m, sm, sr).unwrap();
        let pk = t::peak_fallback_rate_msun_yr(m, sm, sr).unwrap();
        assert!(close(
            t::fallback_rate_msun_yr(tf, m, sm, sr).unwrap(),
            pk,
            1e-12
        ));
        let te = t::super_eddington_end_time_yr(m, sm, sr).unwrap();
        let edd = accretion::eddington_accretion_rate_msun_yr_with(&s, m).unwrap();
        assert!(close(
            t::fallback_rate_msun_yr(te, m, sm, sr).unwrap(),
            edd,
            1e-9
        ));
        // 5/3 and 1/2: the peak is m / (3 t_fb).
        assert!(close(pk, sm / (3.0 * tf), 1e-12));
        // The peak ratio is the peak over the Eddington rate.
        assert!(close(
            t::peak_fallback_eddington_ratio(m, sm, sr).unwrap(),
            pk / edd,
            1e-9
        ));
        // Before the fallback time nothing returned.
        assert_eq!(t::fallback_rate_msun_yr(0.5 * tf, m, sm, sr).unwrap(), 0.0);
    }
}

#[test]
fn rate_integral_is_the_bound_mass() {
    for n in [5.0 / 3.0, 1.4] {
        let mut s = Settings::DEFAULT;
        s.fallback_decay_index = Measured::exact(n);
        let (m, sm, sr) = (1.0e6, 1.0, 1.0);
        let tf = t::fallback_time_yr_with(&s, m, sm, sr).unwrap();
        let pk = t::peak_fallback_rate_msun_yr_with(&s, m, sm, sr).unwrap();
        let big = 1.0e4 * tf;
        // Simpson in u = ln t: integral of rate(t) t du.
        let steps = 4000;
        let (a, b) = (tf.ln(), big.ln());
        let h = (b - a) / f64::from(steps);
        let f = |u: f64| {
            let tt = u.exp();
            t::fallback_rate_msun_yr_with(&s, tt, m, sm, sr).unwrap() * tt
        };
        let mut sum = f(a) + f(b);
        for i in 1..steps {
            let w = if i % 2 == 1 { 4.0 } else { 2.0 };
            sum += w * f(a + f64::from(i) * h);
        }
        let numeric = sum * h / 3.0;
        let tail = pk * tf / (n - 1.0) * (big / tf).powf(1.0 - n);
        assert!(
            close(numeric + tail, 0.5 * sm, 1e-6),
            "n {n}: {}",
            numeric + tail
        );
    }
}

#[test]
fn rounded_numbers_of_records() {
    let tf = t::fallback_time_yr(1.0e6, 1.0, 1.0).unwrap() * YEAR;
    assert!(close(tf, 3.5e6, 0.03), "{tf}");
    let r = t::peak_fallback_eddington_ratio(1.0e6, 1.0, 1.0).unwrap();
    assert!(r > 130.0 && r < 138.0, "{r}");
    let te = t::super_eddington_end_time_yr(1.0e6, 1.0, 1.0).unwrap() * YEAR;
    assert!(close(te, 6.6e7, 0.05), "{te}");
}

#[test]
fn fallback_time_slopes() {
    let f = |m, sm, sr| t::fallback_time_yr(m, sm, sr).unwrap();
    let (m, sm, sr) = (1.0e6, 1.0, 1.0);
    let slope = |a: f64, b: f64| (a / b).ln() / 2f64.ln();
    assert!((slope(f(2.0 * m, sm, sr), f(m, sm, sr)) - 0.5).abs() < 1e-12);
    assert!((slope(f(m, 2.0 * sm, sr), f(m, sm, sr)) + 1.0).abs() < 1e-12);
    assert!((slope(f(m, sm, 2.0 * sr), f(m, sm, sr)) - 1.5).abs() < 1e-12);
    // The closed form for eta = 1 and k = 1: pi sqrt(M R^3 / (2 G)) / m.
    let k = Settings::DEFAULT.constants;
    let gm = k.solar_mass_parameter.value() * m;
    let r = k.solar_radius.value();
    let want = core::f64::consts::PI * (gm * r * r * r / 2.0).sqrt()
        / (k.solar_mass_parameter.value() * sm)
        / YEAR;
    assert!(close(f(m, sm, sr), want, 1e-12));
}

#[test]
fn a_setting_changes_only_its_users() {
    let base = Settings::DEFAULT;
    let all = |s: &Settings| {
        [
            t::tidal_radius_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::tidal_radius_rg_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::penetration_factor_with(s, 1e6, 1.0, 1.0, 1e10).unwrap(),
            t::hills_mass_msun_with(s, 1.0, 1.0).unwrap(),
            t::debris_energy_spread_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::fallback_time_yr_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::peak_fallback_rate_msun_yr_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::fallback_rate_msun_yr_with(s, 0.5, 1e6, 1.0, 1.0).unwrap(),
            t::peak_fallback_eddington_ratio_with(s, 1e6, 1.0, 1.0).unwrap(),
            t::super_eddington_end_time_yr_with(s, 1e6, 1.0, 1.0).unwrap(),
        ]
    };
    let b = all(&base);
    let changed = |key: &str, v: f64| {
        let mut s = base;
        s.set(key, Measured::exact(v)).unwrap();
        let c = all(&s);
        (0..10).map(|i| c[i] != b[i]).collect::<Vec<_>>()
    };
    let f = false;
    let tr = true;
    assert_eq!(
        changed("hills_critical_radius_rg", 3.0),
        [f, f, f, tr, f, f, f, f, f, f]
    );
    assert_eq!(
        changed("debris_energy_spread_factor", 1.5),
        [f, f, f, f, tr, tr, tr, tr, tr, tr]
    );
    assert_eq!(changed("tidal_radius_structure_factor", 1.5), [tr; 10]);
    assert_eq!(
        changed("bound_debris_fraction", 0.8),
        [f, f, f, f, f, f, tr, tr, tr, tr]
    );
    assert_eq!(
        changed("fallback_decay_index", 2.0),
        [f, f, f, f, f, f, tr, tr, tr, tr]
    );
    assert_eq!(
        changed("electron_mean_molecular_weight", 1.2),
        [f, f, f, f, f, f, f, f, tr, tr]
    );
    assert_eq!(
        changed("eddington_rate_efficiency", 0.5),
        [f, f, f, f, f, f, f, f, tr, tr]
    );
}

#[test]
fn invalid_inputs() {
    out_of_range(t::tidal_radius(0.0, 1.0, 1.0), "mass_msun");
    out_of_range(t::tidal_radius(1.0e6, -1.0, 1.0), "star_mass_msun");
    out_of_range(t::tidal_radius(1.0e6, 1.0, f64::NAN), "star_radius_rsun");
    out_of_range(t::tidal_radius_rg(-1.0, 1.0, 1.0), "mass_msun");
    out_of_range(
        t::penetration_factor(1.0e6, 1.0, 1.0, 0.0),
        "pericentre_radius",
    );
    out_of_range(t::hills_mass_msun(0.0, 1.0), "star_mass_msun");
    out_of_range(t::hills_mass_msun(1.0, 0.0), "star_radius_rsun");
    out_of_range(t::debris_energy_spread(1.0e6, 0.0, 1.0), "star_mass_msun");
    out_of_range(t::fallback_time_yr(1.0e6, 1.0, 0.0), "star_radius_rsun");
    out_of_range(
        t::peak_fallback_rate_msun_yr(f64::INFINITY, 1.0, 1.0),
        "mass_msun",
    );
    out_of_range(t::fallback_rate_msun_yr(0.0, 1.0e6, 1.0, 1.0), "time_yr");
    out_of_range(t::peak_fallback_eddington_ratio(0.0, 1.0, 1.0), "mass_msun");
    out_of_range(t::super_eddington_end_time_yr(0.0, 1.0, 1.0), "mass_msun");
    // The ratio is below 1: no time at which the rate falls to the Eddington rate.
    out_of_range(t::super_eddington_end_time_yr(1.0e9, 1.0, 1.0), "mass_msun");
    // Settings out of range (set directly, no check by the field).
    let mut s = Settings::DEFAULT;
    s.fallback_decay_index = Measured::exact(1.0);
    out_of_range(
        t::peak_fallback_rate_msun_yr_with(&s, 1.0e6, 1.0, 1.0),
        "fallback_decay_index",
    );
    assert!(
        Settings::DEFAULT
            .clone()
            .set("hills_critical_radius_rg", Measured::exact(7.0))
            .is_err()
    );
    assert!(
        Settings::DEFAULT
            .clone()
            .set("bound_debris_fraction", Measured::exact(1.5))
            .is_err()
    );
    assert!(
        Settings::DEFAULT
            .clone()
            .set("fallback_decay_index", Measured::exact(1.0))
            .is_err()
    );
    assert!(
        Settings::DEFAULT
            .clone()
            .set("tidal_radius_structure_factor", Measured::exact(0.0))
            .is_err()
    );
    assert!(
        Settings::DEFAULT
            .clone()
            .set("debris_energy_spread_factor", Measured::exact(-1.0))
            .is_err()
    );
}

#[test]
fn decay_index_default_is_the_nearest_f64() {
    assert_eq!(Settings::DEFAULT.fallback_decay_index.value(), 5.0 / 3.0);
    assert_eq!(Settings::DEFAULT.bound_debris_fraction.value(), 0.5);
}

#[test]
fn seam_at_the_fallback_time() {
    let s = Settings::DEFAULT;
    let (m, sm, sr) = (1.0e6, 1.0, 1.0);
    let tf = t::fallback_time_yr(m, sm, sr).unwrap();
    let u = |time: f64, sd: f64| {
        t::fallback_rate_msun_yr_u(
            &s,
            Measured::new(time, sd).unwrap(),
            Measured::exact(m),
            Measured::exact(sm),
            Measured::exact(sr),
        )
    };
    // Far from the seam: a result with no warning.
    let far = u(3.0 * tf, 0.01 * tf).unwrap();
    assert!(far.warning.is_none());
    assert!(close(
        far.value,
        t::fallback_rate_msun_yr(3.0 * tf, m, sm, sr).unwrap(),
        1e-14
    ));
    // On the seam with a spread: the jump is large, so no standard deviation.
    assert!(matches!(
        u(tf, 0.05 * tf),
        Err(UncertainError::Unavailable(_))
    ));
    // Exact input on the seam: no spread, no seam issue.
    let exact = u(tf, 0.0).unwrap();
    assert!(exact.warning.is_none());
    // Near the limit of the time for an input far below the seam: nothing returned, value 0.
    let before = u(0.5 * tf, 0.01 * tf).unwrap();
    assert_eq!(before.value, 0.0);
    let _ = WarningKind::NearLimit;
}

#[test]
fn setting_standard_deviation_matches_finite_difference() {
    let mut s = Settings::DEFAULT;
    s.fallback_decay_index = Measured::new(5.0 / 3.0, 0.05).unwrap();
    s.debris_energy_spread_factor = Measured::new(1.0, 0.1).unwrap();
    let x = [1.0e6, 1.0, 1.0];
    let p = t::peak_fallback_eddington_ratio_propagate(&s, &x, &[0.0; 3], None).unwrap();
    let at = |n: f64, k: f64| {
        let mut e = Settings::DEFAULT;
        e.fallback_decay_index = Measured::exact(n);
        e.debris_energy_spread_factor = Measured::exact(k);
        t::peak_fallback_eddington_ratio_with(&e, x[0], x[1], x[2]).unwrap()
    };
    let h = 1e-6;
    let dn = (at(5.0 / 3.0 + h, 1.0) - at(5.0 / 3.0 - h, 1.0)) / (2.0 * h);
    let dk = (at(5.0 / 3.0, 1.0 + h) - at(5.0 / 3.0, 1.0 - h)) / (2.0 * h);
    let want = ((dn * 0.05).powi(2) + (dk * 0.1).powi(2)).sqrt();
    assert!(
        close(p.output.std_dev, want, 1e-6),
        "{} vs {want}",
        p.output.std_dev
    );
}

struct Lcg(u64);

impl Lcg {
    fn uniform(&mut self) -> f64 {
        self.0 = self
            .0
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        ((self.0 >> 11) as f64 + 0.5) / (1u64 << 53) as f64
    }
    fn normal(&mut self) -> f64 {
        let (a, b) = (self.uniform(), self.uniform());
        (-2.0 * a.ln()).sqrt() * (2.0 * core::f64::consts::PI * b).cos()
    }
}

#[test]
fn monte_carlo_tde() {
    let s = Settings::DEFAULT;
    let x = [1.0e6, 1.0, 1.0];
    let rel = [0.05, 0.1, 0.08];
    let sd = [x[0] * rel[0], x[1] * rel[1], x[2] * rel[2]];
    let p = t::super_eddington_end_time_yr_propagate(&s, &x, &sd, None).unwrap();
    let mut rng = Lcg(11);
    let n = 20000;
    let (mut s1, mut s2) = (0.0, 0.0);
    for _ in 0..n {
        let y: Vec<f64> = (0..3)
            .map(|i| x[i] * (1.0 + rel[i] * rng.normal()))
            .collect();
        let v = t::super_eddington_end_time_yr(y[0], y[1], y[2]).unwrap();
        s1 += v;
        s2 += v * v;
    }
    let mean = s1 / f64::from(n);
    let std = (s2 / f64::from(n) - mean * mean).sqrt();
    assert!(
        close(std, p.output.std_dev, 0.04),
        "mc {std} vs {}",
        p.output.std_dev
    );
}
