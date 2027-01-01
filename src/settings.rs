//! Settings: cited constants that the user can change. See `spec/settings.md`.
//!
//! The generic part (`config.rs`) parses text and knows no field. This file holds the table:
//! one entry for each key. A task that adds a setting adds the field, one table entry and one
//! line of `spec/settings.tsv`.

use crate::config::{ConfigError, ConfigErrorKind};
use crate::uncertain::Measured;

/// The physical and astronomical constants, in SI units, each with its standard deviation.
///
/// ```
/// use ricemath_blackhole::Constants;
/// let c = Constants::CODATA2022_IAU2015;
/// assert_eq!(c.speed_of_light.value(), 299_792_458.0);
/// assert!(c.solar_mass().value() > 1.9e30);
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Constants {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// Gravitational constant in SI units; see `spec/constants.tsv` for its citation.
    pub gravitational_constant: Measured<f64>,
    /// Speed of light in SI units; see `spec/constants.tsv` for its citation.
    pub speed_of_light: Measured<f64>,
    /// Planck constant in SI units; see `spec/constants.tsv` for its citation.
    pub planck_constant: Measured<f64>,
    /// Boltzmann constant in SI units; see `spec/constants.tsv` for its citation.
    pub boltzmann_constant: Measured<f64>,
    /// Elementary charge in SI units; see `spec/constants.tsv` for its citation.
    pub elementary_charge: Measured<f64>,
    /// Stefan boltzmann constant in SI units; see `spec/constants.tsv` for its citation.
    pub stefan_boltzmann_constant: Measured<f64>,
    /// Proton mass in SI units; see `spec/constants.tsv` for its citation.
    pub proton_mass: Measured<f64>,
    /// Electron mass in SI units; see `spec/constants.tsv` for its citation.
    pub electron_mass: Measured<f64>,
    /// Atomic mass constant in SI units; see `spec/constants.tsv` for its citation.
    pub atomic_mass_constant: Measured<f64>,
    /// Thomson cross section in SI units; see `spec/constants.tsv` for its citation.
    pub thomson_cross_section: Measured<f64>,
    /// Solar mass parameter in SI units; see `spec/constants.tsv` for its citation.
    pub solar_mass_parameter: Measured<f64>,
    /// Solar luminosity in SI units; see `spec/constants.tsv` for its citation.
    pub solar_luminosity: Measured<f64>,
    /// Solar radius in SI units; see `spec/constants.tsv` for its citation.
    pub solar_radius: Measured<f64>,
    /// Bolometric zero point luminosity in SI units; see `spec/constants.tsv` for its citation.
    pub bolometric_zero_point_luminosity: Measured<f64>,
    /// Astronomical unit in SI units; see `spec/constants.tsv` for its citation.
    pub astronomical_unit: Measured<f64>,
    /// Parsec in SI units; see `spec/constants.tsv` for its citation.
    pub parsec: Measured<f64>,
    /// Julian year in SI units; see `spec/constants.tsv` for its citation.
    pub julian_year: Measured<f64>,
}

const fn m(value: f64, std_dev: f64) -> Measured<f64> {
    Measured::<f64>::constant(value, std_dev)
}

impl Constants {
    /// The keys of the named sets of constants.
    pub const KEYS: &'static [&'static str] = &["codata2022_iau2015"];

    /// CODATA 2022 with the nominal IAU 2015 solar values. Locators: Tables XXXII and XXXIII
    /// (CODATA), Table 1 (IAU B3), Eq. 1 (IAU B2), Endnote 4 (au), Section 5 (parsec). Reading:
    /// `read: none` (the documents are not yet read for this field; see `PROVENANCE.md`).
    pub const CODATA2022_IAU2015: Constants = Constants {
        key: "codata2022_iau2015",
        citation: "CODATA 2022 arXiv:2409.03787 Tables XXXII, XXXIII; IAU 2015 B3 arXiv:1605.09788 Table 1, Section 5; \
                   IAU 2015 B2 arXiv:1510.06262 Eq. 1; IAU 2012 B2 arXiv:1510.07674 Endnote 4; \
                   Rots et al. 2015 arXiv:1409.7583; read: none",
        gravitational_constant: m(6.67430e-11, 0.00015e-11),
        speed_of_light: m(299_792_458.0, 0.0),
        planck_constant: m(6.626_070_15e-34, 0.0),
        boltzmann_constant: m(1.380_649e-23, 0.0),
        elementary_charge: m(1.602_176_634e-19, 0.0),
        stefan_boltzmann_constant: m(5.670_374_419_184_429_4e-08, 0.0),
        proton_mass: m(1.672_621_925_95e-27, 0.000_000_000_52e-27),
        electron_mass: m(9.109_383_713_9e-31, 0.000_000_002_8e-31),
        atomic_mass_constant: m(1.660_539_068_92e-27, 0.000_000_000_52e-27),
        thomson_cross_section: m(6.652_458_705_1e-29, 0.000_000_006_2e-29),
        solar_mass_parameter: m(1.327_124_4e20, 0.0),
        solar_luminosity: m(3.828e26, 0.0),
        solar_radius: m(6.957e8, 0.0),
        bolometric_zero_point_luminosity: m(3.0128e28, 0.0),
        astronomical_unit: m(149_597_870_700.0, 0.0),
        parsec: m(3.085_677_581_491_367e+16, 0.0),
        julian_year: m(31_557_600.0, 0.0),
    };

    /// A named set of constants.
    ///
    /// ```
    /// # use ricemath_blackhole::Constants;
    /// assert!(Constants::by_key("codata2022_iau2015").is_some());
    /// assert!(Constants::by_key("nope").is_none());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#constantsby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        if key == Self::CODATA2022_IAU2015.key {
            Some(Self::CODATA2022_IAU2015)
        } else {
            None
        }
    }

    /// The solar mass in kilograms: `solar_mass_parameter / gravitational_constant`, with the
    /// standard deviation that follows (the two are independent).
    ///
    /// ```
    /// # use ricemath_blackhole::Constants;
    /// let s = Constants::CODATA2022_IAU2015.solar_mass();
    /// assert!((s.value() / 1.98841e30 - 1.0).abs() < 1e-4);
    /// assert!(s.std_dev() > 0.0);
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#constantssolar_mass`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn solar_mass(&self) -> Measured<f64> {
        let (gm, g) = (self.solar_mass_parameter, self.gravitational_constant);
        let value = gm.value() / g.value();
        let a = gm.std_dev() / g.value();
        let b = value * g.std_dev() / g.value();
        crate::uncertain::raw(value, libm::sqrt(a * a + b * b))
    }
}

/// A calibration set of the density boost: `1` below the threshold, `(n / n*)^slope` above it.
/// The scatter is 0 and the sources give no valid range. The default set of the settings is a choice
/// of the library and no judgment about the papers.
///
/// ```
/// use ricemath_blackhole::DensityBoost;
/// assert_eq!(DensityBoost::BS09_BOOST.slope.value(), 2.0);
/// assert!(DensityBoost::by_key("dubois12_boost").is_some());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct DensityBoost {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// The threshold density `n*` in hydrogen atoms for each cm^3.
    pub threshold_density_cm3: Measured<f64>,
    /// The exponent of the boost above the threshold.
    pub slope: Measured<f64>,
}

impl DensityBoost {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["bs09_boost", "dubois12_boost"];

    /// Booth and Schaye 2009 arXiv:0904.2572, Eq. 4: `n*` = 0.1 cm^-3, exponent beta = 2 (fiducial).
    pub const BS09_BOOST: DensityBoost = DensityBoost {
        key: "bs09_boost",
        citation: "Booth and Schaye 2009 arXiv:0904.2572 Eq. 4 and Section 2.2 (n*_H = 0.1 cm^-3); beta = 2 fiducial",
        threshold_density_cm3: m(0.1, 0.0),
        slope: m(2.0, 0.0),
    };

    /// Dubois et al. 2012 arXiv:1108.0110, Section 2.1.2: `rho_0` = 0.1 H cm^-3, exponent 2.
    pub const DUBOIS12_BOOST: DensityBoost = DensityBoost {
        key: "dubois12_boost",
        citation: "Dubois et al. 2012 arXiv:1108.0110 Section 2.1.2 (rho_0 = 0.1 H cm^-3, exponent 2)",
        threshold_density_cm3: m(0.1, 0.0),
        slope: m(2.0, 0.0),
    };

    /// A named set of this kind.
    ///
    /// ```
    /// # use ricemath_blackhole::DensityBoost;
    /// assert!(DensityBoost::by_key("bs09_boost").is_some());
    /// assert!(DensityBoost::by_key("nope").is_none());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#densityboostby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "bs09_boost" => Some(Self::BS09_BOOST),
            "dubois12_boost" => Some(Self::DUBOIS12_BOOST),
            _ => None,
        }
    }
}

/// A calibration set of the thermal feedback: `E = eps_f eps_r Mdot c^2`. The scatter is 0 and the
/// sources give no valid range. The default set of the settings is a choice of the library.
///
/// ```
/// use ricemath_blackhole::ThermalFeedback;
/// assert_eq!(ThermalFeedback::BS09_FEEDBACK.coupling_efficiency.value(), 0.15);
/// assert!(ThermalFeedback::by_key("sdh05_feedback").is_some());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct ThermalFeedback {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// The radiative efficiency `eps_r` (above 0 and below 1).
    pub radiative_efficiency: Measured<f64>,
    /// The efficiency `eps_f` with which the radiated energy couples to the gas (above 0, at most 1).
    pub coupling_efficiency: Measured<f64>,
}

impl ThermalFeedback {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["bs09_feedback", "sdh05_feedback"];

    /// Booth and Schaye 2009 arXiv:0904.2572, Eq. 6 and Table 1: `eps_r` = 0.1, `eps_f` = 0.15.
    pub const BS09_FEEDBACK: ThermalFeedback = ThermalFeedback {
        key: "bs09_feedback",
        citation: "Booth and Schaye 2009 arXiv:0904.2572 Eq. 6, Table 1 (eps_r = 0.1, eps_f = 0.15)",
        radiative_efficiency: m(0.1, 0.0),
        coupling_efficiency: m(0.15, 0.0),
    };

    /// Springel, Di Matteo and Hernquist 2005 arXiv:astro-ph/0411108, Eq. 34 and text: `eps_r` = 0.1,
    /// `eps_f` about 0.05 (the paper writes "characteristically ~ 0.05").
    pub const SDH05_FEEDBACK: ThermalFeedback = ThermalFeedback {
        key: "sdh05_feedback",
        citation: "Springel, Di Matteo and Hernquist 2005 arXiv:astro-ph/0411108 Eq. 34 and text (eps_r = 0.1, eps_f ~ 0.05)",
        radiative_efficiency: m(0.1, 0.0),
        coupling_efficiency: m(0.05, 0.0),
    };

    /// A named set of this kind.
    ///
    /// ```
    /// # use ricemath_blackhole::ThermalFeedback;
    /// assert!(ThermalFeedback::by_key("bs09_feedback").is_some());
    /// assert!(ThermalFeedback::by_key("nope").is_none());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#thermalfeedbackby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "bs09_feedback" => Some(Self::BS09_FEEDBACK),
            "sdh05_feedback" => Some(Self::SDH05_FEEDBACK),
            _ => None,
        }
    }
}

/// A calibration set of the eccentric merger time: the factor `1 + c1 e^n1 + c2 e^n2 + c3 e^n3` of the
/// time `T = T_c (factor) (1 - e^2)^(7/2)`. The record gives a largest fit error of 3 % (the fit error
/// of the set) and no scatter, so the scatter is 0. The valid range of the eccentricity is that of the record.
/// The default set of the settings is a choice of the library and no judgment about papers.
///
/// ```
/// use ricemath_blackhole::EccentricMergerTime;
/// assert_eq!(EccentricMergerTime::MANDEL21_MERGER_TIME_FIT.coefficient_1.value(), 0.27);
/// assert!(EccentricMergerTime::by_key("nope").is_none());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct EccentricMergerTime {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// The coefficient of the first term.
    pub coefficient_1: Measured<f64>,
    /// The exponent of the eccentricity in the first term.
    pub exponent_1: Measured<f64>,
    /// The coefficient of the second term.
    pub coefficient_2: Measured<f64>,
    /// The exponent of the eccentricity in the second term.
    pub exponent_2: Measured<f64>,
    /// The coefficient of the third term.
    pub coefficient_3: Measured<f64>,
    /// The exponent of the eccentricity in the third term.
    pub exponent_3: Measured<f64>,
    /// The intrinsic scatter (0: the record gives none).
    pub scatter: Measured<f64>,
    /// The lowest eccentricity of the fit.
    pub valid_min_eccentricity: Measured<f64>,
    /// The highest eccentricity of the fit.
    pub valid_max_eccentricity: Measured<f64>,
}

impl EccentricMergerTime {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["mandel21_merger_time_fit"];

    /// Mandel 2021 RNAAS arXiv:2110.09254 (v3), Eq. 5: terms `0.27 e^10`, `0.33 e^20`, `0.2 e^1000`;
    /// the paper gives a fit error below 3 % for eccentricities from 0 to 0.99999 and no scatter.
    pub const MANDEL21_MERGER_TIME_FIT: EccentricMergerTime = EccentricMergerTime {
        key: "mandel21_merger_time_fit",
        citation: "Mandel 2021 RNAAS arXiv:2110.09254 (v3) Eq. 5; fit error below 3 % for 0 <= e <= 0.99999",
        coefficient_1: m(0.27, 0.0),
        exponent_1: m(10.0, 0.0),
        coefficient_2: m(0.33, 0.0),
        exponent_2: m(20.0, 0.0),
        coefficient_3: m(0.2, 0.0),
        exponent_3: m(1000.0, 0.0),
        scatter: m(0.0, 0.0),
        valid_min_eccentricity: m(0.0, 0.0),
        valid_max_eccentricity: m(0.99999, 0.0),
    };

    /// A named set of this kind.
    ///
    /// ```
    /// # use ricemath_blackhole::EccentricMergerTime;
    /// assert!(EccentricMergerTime::by_key("mandel21_merger_time_fit").is_some());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#eccentricmergertimeby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "mandel21_merger_time_fit" => Some(Self::MANDEL21_MERGER_TIME_FIT),
            _ => None,
        }
    }
}

/// A calibration set of the final spin of an aligned-spin merger (the form of Barausse & Rezzolla 2009,
/// Eqs. 1-3): coefficients `s4`, `s5`, `t0`, `t2`, `t3`. The record gives no scatter (`scatter` is 0); the
/// paper gives a residual of at most 0.0085 for the fit. The default set is a choice of the library.
///
/// ```
/// use ricemath_blackhole::RemnantSpin;
/// assert_eq!(RemnantSpin::BARAUSSE09_SPIN_ALIGNED.s4.value(), -0.1229);
/// assert!(RemnantSpin::by_key("nope").is_none());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RemnantSpin {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// Coefficient `s4`.
    pub s4: Measured<f64>,
    /// Coefficient `s5`.
    pub s5: Measured<f64>,
    /// Coefficient `t0`.
    pub t0: Measured<f64>,
    /// Coefficient `t2`.
    pub t2: Measured<f64>,
    /// Coefficient `t3`.
    pub t3: Measured<f64>,
    /// The intrinsic scatter (0: the record gives none).
    pub scatter: Measured<f64>,
}

impl RemnantSpin {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["barausse09_spin_aligned"];

    /// Barausse & Rezzolla 2009 (Astrophys. J. Lett., arXiv:0904.2577), Eq. 3 (Eq. 2 is the constraint for `t2`).
    pub const BARAUSSE09_SPIN_ALIGNED: RemnantSpin = RemnantSpin {
        key: "barausse09_spin_aligned",
        citation: "Barausse & Rezzolla 2009 ApJL arXiv:0904.2577 Eqs. 1-3; residual of the fit at most 0.0085",
        s4: m(-0.1229, 0.0075), // exact-ok: a number of the source; shipped.tsv holds its signed value
        s5: m(0.4537, 0.1463),
        t0: m(-2.8904, 0.0359), // exact-ok: a number of the source; shipped.tsv holds its signed value
        t2: m(-3.5171, 0.1208), // exact-ok: a number of the source; shipped.tsv holds its signed value
        t3: m(2.5763, 0.4833),
        scatter: m(0.0, 0.0),
    };

    /// A named set of this kind.
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#remnantspinby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "barausse09_spin_aligned" => Some(Self::BARAUSSE09_SPIN_ALIGNED),
            _ => None,
        }
    }
}

/// A calibration set of the energy radiated by an equal-mass binary with aligned spins (Barausse, Morozova &
/// Rezzolla 2012, Eqs. 11 and 12): `E_rad / M = p0 + p1 s + (p1 / 4) s^2`, `s` the sum of the two parallel
/// spins. The record gives no scatter (`scatter` is 0). The default set is a choice of the library.
///
/// ```
/// use ricemath_blackhole::RadiatedEnergy;
/// assert_eq!(RadiatedEnergy::BMR12_RADIATED_ENERGY_EQUAL_MASS.p0.value(), 0.04827);
/// assert!(RadiatedEnergy::by_key("nope").is_none());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RadiatedEnergy {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// Non-spinning term `p0`.
    pub p0: Measured<f64>,
    /// Spin-orbit term `p1`.
    pub p1: Measured<f64>,
    /// The intrinsic scatter (0: the record gives none).
    pub scatter: Measured<f64>,
}

impl RadiatedEnergy {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["bmr12_radiated_energy_equal_mass"];

    /// Barausse, Morozova & Rezzolla 2012 (Astrophys. J., arXiv:1206.3803), Eq. 12.
    pub const BMR12_RADIATED_ENERGY_EQUAL_MASS: RadiatedEnergy = RadiatedEnergy {
        key: "bmr12_radiated_energy_equal_mass",
        citation: "Barausse, Morozova & Rezzolla 2012 ApJ arXiv:1206.3803 Eqs. 11, 12",
        p0: m(0.04827, 0.00039),
        p1: m(0.01707, 0.00032),
        scatter: m(0.0, 0.0),
    };

    /// A named set of this kind.
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#radiatedenergyby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "bmr12_radiated_energy_equal_mass" => Some(Self::BMR12_RADIATED_ENERGY_EQUAL_MASS),
            _ => None,
        }
    }
}

/// A calibration set of the recoil speed (Gerosa & Kesden 2016, Eqs. 44-47): the coefficients of the mass
/// asymmetry term, the spin terms and the angle `zeta` between the mass term and the in-plane spin term. The
/// record gives no scatter (`scatter` is 0) and no fit error. The default set is a choice of the library.
///
/// ```
/// use ricemath_blackhole::Recoil;
/// assert_eq!(Recoil::GEROSA_KESDEN16_KICK.v11_km_s.value(), 3677.76);
/// assert!(Recoil::by_key("nope").is_none());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Recoil {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// Coefficient `a_km_s` (km/s).
    pub a_km_s: Measured<f64>,
    /// Coefficient `b` (-).
    pub b: Measured<f64>,
    /// Coefficient `h_km_s` (km/s).
    pub h_km_s: Measured<f64>,
    /// Coefficient `v11_km_s` (km/s).
    pub v11_km_s: Measured<f64>,
    /// Coefficient `va_km_s` (km/s).
    pub va_km_s: Measured<f64>,
    /// Coefficient `vb_km_s` (km/s).
    pub vb_km_s: Measured<f64>,
    /// Coefficient `vc_km_s` (km/s).
    pub vc_km_s: Measured<f64>,
    /// Coefficient `c2_km_s` (km/s).
    pub c2_km_s: Measured<f64>,
    /// Coefficient `c3_km_s` (km/s).
    pub c3_km_s: Measured<f64>,
    /// Coefficient `zeta_deg` (deg).
    pub zeta_deg: Measured<f64>,
    /// The intrinsic scatter (0: the record gives none).
    pub scatter: Measured<f64>,
}

impl Recoil {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &["gerosa_kesden16_kick"];

    /// Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067, Eqs. 44-47 and the text after them.
    pub const GEROSA_KESDEN16_KICK: Recoil = Recoil {
        key: "gerosa_kesden16_kick",
        citation: "Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067 Eqs. 44-47; separations of about 10 M or less",
        a_km_s: m(1.2e4, 0.0),
        b: m(-0.93, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        h_km_s: m(6.9e3, 0.0),
        v11_km_s: m(3677.76, 0.0),
        va_km_s: m(2481.21, 0.0),
        vb_km_s: m(1792.45, 0.0),
        vc_km_s: m(1506.52, 0.0),
        c2_km_s: m(1140.0, 0.0),
        c3_km_s: m(2481.0, 0.0),
        zeta_deg: m(145.0, 0.0),
        scatter: m(0.0, 0.0),
    };

    /// A named set of this kind.
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#recoilby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "gerosa_kesden16_kick" => Some(Self::GEROSA_KESDEN16_KICK),
            _ => None,
        }
    }
}

/// A calibration set of one quasinormal mode (Berti, Cardoso & Will 2006, Tables VIII to X): the frequency
/// `F = f1 + f2 (1 - j)^f3` (`F = M omega` with `G = c = 1`) and the quality factor `Q = q1 + q2 (1 - j)^q3`.
/// Each table row is its own set, named `berti06_l<l>_m<m>_n<n>`. The record gives no scatter (`scatter`
/// is 0); the largest fit error of each row, in per cent, is in the documentation of the set. The fit is
/// for `0 <= j <= 0.99`. The default set is a choice of the library.
///
/// ```
/// use ricemath_blackhole::QuasinormalMode;
/// assert_eq!(QuasinormalMode::BERTI06_L2_M2_N0.f1.value(), 1.5251);
/// assert!(QuasinormalMode::by_key("nope").is_none());
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct QuasinormalMode {
    /// The key of the set.
    pub key: &'static str,
    /// The citation of the set.
    pub citation: &'static str,
    /// Coefficient `f1`.
    pub f1: Measured<f64>,
    /// Coefficient `f2`.
    pub f2: Measured<f64>,
    /// Coefficient `f3`.
    pub f3: Measured<f64>,
    /// Coefficient `q1`.
    pub q1: Measured<f64>,
    /// Coefficient `q2`.
    pub q2: Measured<f64>,
    /// Coefficient `q3`.
    pub q3: Measured<f64>,
    /// The intrinsic scatter (0: the record gives none).
    pub scatter: Measured<f64>,
    /// The lowest final spin of the fit.
    pub valid_min_spin_final: Measured<f64>,
    /// The highest final spin of the fit.
    pub valid_max_spin_final: Measured<f64>,
}

impl QuasinormalMode {
    /// The keys of the named sets of this kind.
    pub const KEYS: &'static [&'static str] = &[
        "berti06_l2_m2_n0",
        "berti06_l2_m2_n1",
        "berti06_l2_m2_n2",
        "berti06_l2_m1_n0",
        "berti06_l2_m0_n0",
        "berti06_l3_m3_n0",
        "berti06_l4_m4_n0",
    ];

    /// Berti, Cardoso & Will 2006, Table VIII, l=2 m=2 n=0: largest fit error 1.85 % (frequency) and 0.88 % (quality factor).
    pub const BERTI06_L2_M2_N0: QuasinormalMode = QuasinormalMode {
        key: "berti06_l2_m2_n0",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table VIII, l=2 m=2 n=0; largest fit error 1.85 % (F), 0.88 % (Q), for 0 <= j <= 0.99",
        f1: m(1.5251, 0.0),
        f2: m(-1.1568, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.1292, 0.0),
        q1: m(0.7000, 0.0),
        q2: m(1.4187, 0.0),
        q3: m(-0.4990, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table VIII, l=2 m=2 n=1: largest fit error 1.56 % (frequency) and 1.69 % (quality factor).
    pub const BERTI06_L2_M2_N1: QuasinormalMode = QuasinormalMode {
        key: "berti06_l2_m2_n1",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table VIII, l=2 m=2 n=1; largest fit error 1.56 % (F), 1.69 % (Q), for 0 <= j <= 0.99",
        f1: m(1.3673, 0.0),
        f2: m(-1.0260, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.1628, 0.0),
        q1: m(0.1000, 0.0),
        q2: m(0.5436, 0.0),
        q3: m(-0.4731, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table VIII, l=2 m=2 n=2: largest fit error 1.91 % (frequency) and 2.52 % (quality factor).
    pub const BERTI06_L2_M2_N2: QuasinormalMode = QuasinormalMode {
        key: "berti06_l2_m2_n2",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table VIII, l=2 m=2 n=2; largest fit error 1.91 % (F), 2.52 % (Q), for 0 <= j <= 0.99",
        f1: m(1.3223, 0.0),
        f2: m(-1.0257, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.1860, 0.0),
        q1: m(-0.1000, 0.0),
        q2: m(0.4206, 0.0),
        q3: m(-0.4256, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table VIII, l=2 m=1 n=0: largest fit error 2.03 % (frequency) and 3.65 % (quality factor).
    pub const BERTI06_L2_M1_N0: QuasinormalMode = QuasinormalMode {
        key: "berti06_l2_m1_n0",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table VIII, l=2 m=1 n=0; largest fit error 2.03 % (F), 3.65 % (Q), for 0 <= j <= 0.99",
        f1: m(0.6000, 0.0),
        f2: m(-0.2339, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.4175, 0.0),
        q1: m(-0.3000, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        q2: m(2.3561, 0.0),
        q3: m(-0.2277, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table VIII, l=2 m=0 n=0: largest fit error 1.04 % (frequency) and 2.63 % (quality factor).
    pub const BERTI06_L2_M0_N0: QuasinormalMode = QuasinormalMode {
        key: "berti06_l2_m0_n0",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table VIII, l=2 m=0 n=0; largest fit error 1.04 % (F), 2.63 % (Q), for 0 <= j <= 0.99",
        f1: m(0.4437, 0.0),
        f2: m(-0.0739, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.3350, 0.0),
        q1: m(4.0000, 0.0),
        q2: m(-1.9550, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        q3: m(0.1420, 0.0),
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table IX, l=3 m=3 n=0: largest fit error 1.36 % (frequency) and 0.42 % (quality factor).
    pub const BERTI06_L3_M3_N0: QuasinormalMode = QuasinormalMode {
        key: "berti06_l3_m3_n0",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table IX, l=3 m=3 n=0; largest fit error 1.36 % (F), 0.42 % (Q), for 0 <= j <= 0.99",
        f1: m(1.8956, 0.0),
        f2: m(-1.3043, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.1818, 0.0),
        q1: m(0.9000, 0.0),
        q2: m(2.3430, 0.0),
        q3: m(-0.4810, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// Berti, Cardoso & Will 2006, Table X, l=4 m=4 n=0: largest fit error 1.83 % (frequency) and 0.37 % (quality factor).
    pub const BERTI06_L4_M4_N0: QuasinormalMode = QuasinormalMode {
        key: "berti06_l4_m4_n0",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 Table X, l=4 m=4 n=0; largest fit error 1.83 % (F), 0.37 % (Q), for 0 <= j <= 0.99",
        f1: m(2.3000, 0.0),
        f2: m(-1.5056, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        f3: m(0.2244, 0.0),
        q1: m(1.1929, 0.0),
        q2: m(3.1191, 0.0),
        q3: m(-0.4825, 0.0), // exact-ok: a number of the source; shipped.tsv holds its signed value
        scatter: m(0.0, 0.0),
        valid_min_spin_final: m(0.0, 0.0),
        valid_max_spin_final: m(0.99, 0.0),
    };

    /// A named set of this kind.
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#quasinormalmodeby_key`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn by_key(key: &str) -> Option<Self> {
        match key {
            "berti06_l2_m2_n0" => Some(Self::BERTI06_L2_M2_N0),
            "berti06_l2_m2_n1" => Some(Self::BERTI06_L2_M2_N1),
            "berti06_l2_m2_n2" => Some(Self::BERTI06_L2_M2_N2),
            "berti06_l2_m1_n0" => Some(Self::BERTI06_L2_M1_N0),
            "berti06_l2_m0_n0" => Some(Self::BERTI06_L2_M0_N0),
            "berti06_l3_m3_n0" => Some(Self::BERTI06_L3_M3_N0),
            "berti06_l4_m4_n0" => Some(Self::BERTI06_L4_M4_N0),
            _ => None,
        }
    }
}

/// All the settings of the library. Every field is public.
///
/// ```
/// use ricemath_blackhole::Settings;
/// let mut s = Settings::DEFAULT;
/// s.constants.speed_of_light = ricemath_blackhole::Measured::exact(3.0e8);
/// assert_ne!(s, Settings::DEFAULT);
/// assert_eq!(Settings::default(), Settings::DEFAULT);
/// ```
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Settings {
    /// The constants of physics and astronomy.
    pub constants: Constants,
    /// Electron mean molecular weight `mu_e` of the Eddington luminosity (1 for pure ionized hydrogen).
    pub electron_mean_molecular_weight: Measured<f64>,
    /// Efficiency in the definition of the Eddington accretion rate (0.1 gives `10 L_Edd / c^2`).
    pub eddington_rate_efficiency: Measured<f64>,
    /// Factor of the Bondi radius: `factor G M / c_s^2` (2 gives `2 G M / c_s^2`).
    pub bondi_radius_factor: Measured<f64>,
    /// Factor of the Bondi-Hoyle-Lyttleton rate (4 gives Eq. 32 of Edgar 2004, 2 gives Eq. 31).
    pub bondi_hoyle_factor: Measured<f64>,
    /// Radiative efficiency `eta` of the accretion that drives a wind (0.1 is a choice of the library).
    pub radiative_efficiency: Measured<f64>,
    /// Structure factor `eta` of the tidal radius (1 is a choice of the library; above 0).
    pub tidal_radius_structure_factor: Measured<f64>,
    /// Hills critical radius `x`: the star is swallowed whole when the tidal radius is below `x G M / c^2`.
    pub hills_critical_radius_rg: Measured<f64>,
    /// Factor `k` of the specific energy spread of the debris (of order 1; above 0).
    pub debris_energy_spread_factor: Measured<f64>,
    /// Fraction `w` of the star mass that is bound to the black hole (above 0, at most 1).
    pub bound_debris_fraction: Measured<f64>,
    /// Decay index `n` of the fallback rate, `rate ~ t^(-n)` (above 1).
    pub fallback_decay_index: Measured<f64>,
    /// The default set of the density boost (a choice of the library: `bs09_boost`).
    pub density_boost: DensityBoost,
    /// The default set of the thermal feedback (a choice of the library: `bs09_feedback`).
    pub thermal_feedback: ThermalFeedback,
    /// The default set of the eccentric merger time (a choice of the library: `mandel21_merger_time_fit`).
    pub eccentric_merger_time: EccentricMergerTime,
    /// The default set of the final spin of an aligned merger (a choice of the library: `barausse09_spin_aligned`).
    pub remnant_spin: RemnantSpin,
    /// The default set of the radiated energy (a choice of the library: `bmr12_radiated_energy_equal_mass`).
    pub radiated_energy: RadiatedEnergy,
    /// The default set of the recoil speed (a choice of the library: `gerosa_kesden16_kick`).
    pub recoil: Recoil,
    /// The default quasinormal mode (a choice of the library: `berti06_l2_m2_n0`).
    pub quasinormal_mode: QuasinormalMode,
}

impl Default for Settings {
    fn default() -> Self {
        Self::DEFAULT
    }
}

/// The description of one setting, one entry for each line of `spec/settings.tsv`.
///
/// ```
/// use ricemath_blackhole::Settings;
/// assert_eq!(Settings::info()[0].key, "constants");
/// ```
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SettingInfo {
    /// The key (the field name).
    pub key: &'static str,
    /// The unit, `-` for none.
    pub unit: &'static str,
    /// The citation or the data file.
    pub citation: &'static str,
    /// The locator in the citation.
    pub locator: &'static str,
    /// True when the default is exact.
    pub exact: bool,
    /// A short description.
    pub text: &'static str,
}

static INFO: [SettingInfo; 18] = [
    SettingInfo {
        key: "constants",
        unit: "-",
        citation: "spec/constants.tsv",
        locator: "-",
        exact: false,
        text: "The physical and astronomical constants. Each constant is finite and above 0.",
    },
    SettingInfo {
        key: "electron_mean_molecular_weight",
        unit: "-",
        citation: "Montesinos Armijo 2012 arXiv:1203.6851 (record eddington_pure_h); read: none",
        locator: "Section 2.2, Eq. 44 (missing)",
        exact: true,
        text: "Electron mean molecular weight of the Eddington luminosity; 1 is pure ionized hydrogen; 2/(1+X) for the hydrogen mass fraction X. Range 1 to 2.5.",
    },
    SettingInfo {
        key: "eddington_rate_efficiency",
        unit: "-",
        citation: "Yuan and Narayan 2014 arXiv:1401.0586 (records yn14_mdot_edd, eddington_kappa); read: none",
        locator: "Section 1, footnote 1 (missing)",
        exact: true,
        text: "Efficiency in the definition of the Eddington accretion rate; 0.1 gives 10 L_Edd/c^2 and 1 gives L_Edd/c^2. Above 0 and at most 1.",
    },
    SettingInfo {
        key: "bondi_radius_factor",
        unit: "-",
        citation: "Edgar 2004 arXiv:astro-ph/0406166 (record edgar04_bondi_radius); read: none",
        locator: "Eq. 30 (missing)",
        exact: true,
        text: "Factor of the Bondi radius, factor G M / c_s^2; 1 is the plain form and 2 gives 2 G M / c_s^2. Range 1 to 2.",
    },
    SettingInfo {
        key: "bondi_hoyle_factor",
        unit: "-",
        citation: "Edgar 2004 arXiv:astro-ph/0406166 (record edgar04_bhl_interpolation); read: none",
        locator: "Eqs. 31, 32 (missing)",
        exact: true,
        text: "Factor of the Bondi-Hoyle-Lyttleton rate; 4 is the form of Eq. 32 and 2 is the form of Eq. 31. Above 0 and at most 4.",
    },
    SettingInfo {
        key: "radiative_efficiency",
        unit: "-",
        citation: "Booth and Schaye 2009 arXiv:0904.2572 (record bs09_feedback, its eps_r); read: none",
        locator: "Eq. 6 (missing)",
        exact: true,
        text: "Radiative efficiency eta of the accretion that drives a wind; 0.1 is a choice of the library. Above 0 and below 1.",
    },
    SettingInfo {
        key: "density_boost",
        unit: "-",
        citation: "Booth and Schaye 2009 arXiv:0904.2572 (record bs09_boost); Dubois et al. 2012 arXiv:1108.0110 (record dubois12_boost)",
        locator: "Eq. 4; Section 2.1.2",
        exact: true,
        text: "Set of the density boost: threshold density in hydrogen atoms for each cm^3 and slope. Sets bs09_boost and dubois12_boost; the default bs09_boost is a choice of the library.",
    },
    SettingInfo {
        key: "thermal_feedback",
        unit: "-",
        citation: "Booth and Schaye 2009 arXiv:0904.2572 (record bs09_feedback); Springel, Di Matteo and Hernquist 2005 arXiv:astro-ph/0411108 (record sdh05_feedback)",
        locator: "Eq. 6; Eq. 34",
        exact: true,
        text: "Set of the thermal feedback: radiative efficiency eps_r and coupling efficiency eps_f. Sets bs09_feedback and sdh05_feedback; the default bs09_feedback is a choice of the library.",
    },
    SettingInfo {
        key: "tidal_radius_structure_factor",
        unit: "-",
        citation: "Gezari 2021 arXiv:2104.14580 (record gezari21_tidal_radius_eta); read: none",
        locator: "Eq. 2 (missing)",
        exact: true,
        text: "Structure factor eta of the tidal radius, r_t = R (eta^2 M / m)^(1/3); 1 is a choice of the library. Above 0.",
    },
    SettingInfo {
        key: "hills_critical_radius_rg",
        unit: "-",
        citation: "Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_hills_mass); read: none",
        locator: "text after Eq. 7 (missing)",
        exact: true,
        text: "Radius x, in units of G M / c^2, below which the black hole swallows the star whole; 2 is the Schwarzschild radius and a choice. Range 1 to 6.",
    },
    SettingInfo {
        key: "debris_energy_spread_factor",
        unit: "-",
        citation: "Stone and Metzger 2016 arXiv:1410.7772 (record stone_metzger16_energy_spread); Stone, Sari and Loeb 2013 arXiv:1210.3374 (record stone13_energy_spread_frozen_tidal); read: none",
        locator: "Eq. 22 (missing); Eqs. 1, 3 (missing)",
        exact: true,
        text: "Factor k of the specific energy spread of the debris, of order 1 and dependent on the structure of the star and on the spin; 1 is a choice. Above 0.",
    },
    SettingInfo {
        key: "bound_debris_fraction",
        unit: "-",
        citation: "Lodato, King and Pringle 2009 arXiv:0810.1288 (record lodato09_fallback_rate); read: none",
        locator: "Eq. 2 (missing)",
        exact: true,
        text: "Fraction w of the star mass that is bound; a flat energy distribution that is symmetric about 0 leaves one half; 1/2 is a choice. Above 0, at most 1.",
    },
    SettingInfo {
        key: "fallback_decay_index",
        unit: "-",
        citation: "Lodato, King and Pringle 2009 arXiv:0810.1288 (record lodato09_fallback_rate); read: none",
        locator: "Eq. 2 (missing)",
        exact: true,
        text: "Decay index n of the fallback rate, rate proportional to t^(-n); 5/3 is the value of the flat energy distribution. Above 1.",
    },
    SettingInfo {
        key: "eccentric_merger_time",
        unit: "-",
        citation: "Mandel 2021 RNAAS arXiv:2110.09254 (record mandel21_merger_time_fit); read: direct",
        locator: "Eq. 5",
        exact: true,
        text: "Set of the eccentric merger time: three terms (coefficient and exponent) of the factor of the circular time. Set mandel21_merger_time_fit; the default is a choice of the library. Fit error below 3 % for eccentricity 0 to 0.99999.",
    },
    SettingInfo {
        key: "remnant_spin",
        unit: "-",
        citation: "Barausse & Rezzolla 2009 ApJL arXiv:0904.2577 (record barausse09_spin_aligned); read: direct",
        locator: "Eqs. 1-3",
        exact: true,
        text: "Set of the final spin of a merger: the coefficients s4, s5, t0, t2 and t3. Set barausse09_spin_aligned; the default is a choice of the library. Residual of the fit at most 0.0085.",
    },
    SettingInfo {
        key: "radiated_energy",
        unit: "-",
        citation: "Barausse, Morozova & Rezzolla 2012 ApJ arXiv:1206.3803 (record bmr12_radiated_energy_equal_mass); read: direct",
        locator: "Eqs. 11, 12",
        exact: true,
        text: "Set of the radiated energy: the coefficients p0 and p1. Set bmr12_radiated_energy_equal_mass; the default is a choice of the library.",
    },
    SettingInfo {
        key: "recoil",
        unit: "-",
        citation: "Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067 (record gerosa_kesden16_kick); read: direct",
        locator: "Eqs. 44-47",
        exact: true,
        text: "Set of the recoil speed: the coefficients of the mass and spin terms and the angle zeta. Set gerosa_kesden16_kick; the default is a choice of the library. For separations of about 10 M or less.",
    },
    SettingInfo {
        key: "quasinormal_mode",
        unit: "-",
        citation: "Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160 (records berti06_qnm_table_l2, _l3, _l4); read: direct",
        locator: "Tables VIII to X",
        exact: true,
        text: "Set of one quasinormal mode: the coefficients f1 to f3 of the frequency and q1 to q3 of the quality factor, and the range of the final spin. Seven sets berti06_l2_m2_n0 (default, a choice of the library), _l2_m2_n1, _l2_m2_n2, _l2_m1_n0, _l2_m0_n0, _l3_m3_n0, _l4_m4_n0. Fit for 0 <= j <= 0.99.",
    },
];

/// One numeric key of the table.
pub(crate) struct Slot {
    pub(crate) key: &'static str,
    pub(crate) get: fn(&Settings) -> Measured<f64>,
    pub(crate) put: fn(&mut Settings, Measured<f64>),
    pub(crate) valid: fn(f64) -> bool,
}

/// One set key of the table (a field that selects a named set).
pub(crate) struct SetSlot {
    pub(crate) key: &'static str,
    pub(crate) select: fn(&mut Settings, &str) -> bool,
    pub(crate) current: fn(&Settings) -> &'static str,
}

fn any_finite(v: f64) -> bool {
    v.is_finite()
}

fn spin_bound(v: f64) -> bool {
    v.is_finite() && (0.0..=1.0).contains(&v)
}

fn positive(v: f64) -> bool {
    v.is_finite() && v > 0.0
}

macro_rules! constant_slot {
    ($name:ident) => {
        Slot {
            key: concat!("constants.", stringify!($name)),
            get: |s| s.constants.$name,
            put: |s, v| s.constants.$name = v,
            valid: positive,
        }
    };
}

fn mu_e_range(v: f64) -> bool {
    v.is_finite() && (1.0..=2.5).contains(&v)
}

fn unit_range(v: f64) -> bool {
    v.is_finite() && v > 0.0 && v <= 1.0
}

fn bondi_radius_range(v: f64) -> bool {
    v.is_finite() && (1.0..=2.0).contains(&v)
}

fn efficiency_range(v: f64) -> bool {
    v.is_finite() && v > 0.0 && v < 1.0
}

fn positive_range(v: f64) -> bool {
    v.is_finite() && v > 0.0
}

fn hills_range(v: f64) -> bool {
    v.is_finite() && (1.0..=6.0).contains(&v)
}

fn decay_range(v: f64) -> bool {
    v.is_finite() && v > 1.0
}

fn bhl_range(v: f64) -> bool {
    v.is_finite() && v > 0.0 && v <= 4.0
}

fn not_negative(v: f64) -> bool {
    v.is_finite() && v >= 0.0
}

macro_rules! flat_slot {
    ($name:ident, $valid:ident) => {
        Slot {
            key: stringify!($name),
            get: |s| s.$name,
            put: |s, v| s.$name = v,
            valid: $valid,
        }
    };
}

pub(crate) static SLOTS: [Slot; 69] = [
    flat_slot!(electron_mean_molecular_weight, mu_e_range),
    flat_slot!(eddington_rate_efficiency, unit_range),
    flat_slot!(bondi_radius_factor, bondi_radius_range),
    flat_slot!(bondi_hoyle_factor, bhl_range),
    flat_slot!(radiative_efficiency, efficiency_range),
    flat_slot!(tidal_radius_structure_factor, positive_range),
    flat_slot!(hills_critical_radius_rg, hills_range),
    flat_slot!(debris_energy_spread_factor, positive_range),
    flat_slot!(bound_debris_fraction, unit_range),
    flat_slot!(fallback_decay_index, decay_range),
    constant_slot!(gravitational_constant),
    constant_slot!(speed_of_light),
    constant_slot!(planck_constant),
    constant_slot!(boltzmann_constant),
    constant_slot!(elementary_charge),
    constant_slot!(stefan_boltzmann_constant),
    constant_slot!(proton_mass),
    constant_slot!(electron_mass),
    constant_slot!(atomic_mass_constant),
    constant_slot!(thomson_cross_section),
    constant_slot!(solar_mass_parameter),
    constant_slot!(solar_luminosity),
    constant_slot!(solar_radius),
    constant_slot!(bolometric_zero_point_luminosity),
    constant_slot!(astronomical_unit),
    constant_slot!(parsec),
    constant_slot!(julian_year),
    Slot {
        key: "density_boost.threshold_density_cm3",
        get: |s| s.density_boost.threshold_density_cm3,
        put: |s, v| s.density_boost.threshold_density_cm3 = v,
        valid: positive,
    },
    Slot {
        key: "density_boost.slope",
        get: |s| s.density_boost.slope,
        put: |s, v| s.density_boost.slope = v,
        valid: not_negative,
    },
    Slot {
        key: "thermal_feedback.radiative_efficiency",
        get: |s| s.thermal_feedback.radiative_efficiency,
        put: |s, v| s.thermal_feedback.radiative_efficiency = v,
        valid: efficiency_range,
    },
    Slot {
        key: "thermal_feedback.coupling_efficiency",
        get: |s| s.thermal_feedback.coupling_efficiency,
        put: |s, v| s.thermal_feedback.coupling_efficiency = v,
        valid: unit_range,
    },
    Slot {
        key: "eccentric_merger_time.coefficient_1",
        get: |s| s.eccentric_merger_time.coefficient_1,
        put: |s, v| s.eccentric_merger_time.coefficient_1 = v,
        valid: not_negative,
    },
    Slot {
        key: "eccentric_merger_time.exponent_1",
        get: |s| s.eccentric_merger_time.exponent_1,
        put: |s, v| s.eccentric_merger_time.exponent_1 = v,
        valid: positive_range,
    },
    Slot {
        key: "eccentric_merger_time.coefficient_2",
        get: |s| s.eccentric_merger_time.coefficient_2,
        put: |s, v| s.eccentric_merger_time.coefficient_2 = v,
        valid: not_negative,
    },
    Slot {
        key: "eccentric_merger_time.exponent_2",
        get: |s| s.eccentric_merger_time.exponent_2,
        put: |s, v| s.eccentric_merger_time.exponent_2 = v,
        valid: positive_range,
    },
    Slot {
        key: "eccentric_merger_time.coefficient_3",
        get: |s| s.eccentric_merger_time.coefficient_3,
        put: |s, v| s.eccentric_merger_time.coefficient_3 = v,
        valid: not_negative,
    },
    Slot {
        key: "eccentric_merger_time.exponent_3",
        get: |s| s.eccentric_merger_time.exponent_3,
        put: |s, v| s.eccentric_merger_time.exponent_3 = v,
        valid: positive_range,
    },
    Slot {
        key: "eccentric_merger_time.scatter",
        get: |s| s.eccentric_merger_time.scatter,
        put: |s, v| s.eccentric_merger_time.scatter = v,
        valid: not_negative,
    },
    Slot {
        key: "eccentric_merger_time.valid_min.eccentricity",
        get: |s| s.eccentric_merger_time.valid_min_eccentricity,
        put: |s, v| s.eccentric_merger_time.valid_min_eccentricity = v,
        valid: not_negative,
    },
    Slot {
        key: "eccentric_merger_time.valid_max.eccentricity",
        get: |s| s.eccentric_merger_time.valid_max_eccentricity,
        put: |s, v| s.eccentric_merger_time.valid_max_eccentricity = v,
        valid: positive_range,
    },
    Slot {
        key: "remnant_spin.s4",
        get: |s| s.remnant_spin.s4,
        put: |s, v| s.remnant_spin.s4 = v,
        valid: any_finite,
    },
    Slot {
        key: "remnant_spin.s5",
        get: |s| s.remnant_spin.s5,
        put: |s, v| s.remnant_spin.s5 = v,
        valid: any_finite,
    },
    Slot {
        key: "remnant_spin.t0",
        get: |s| s.remnant_spin.t0,
        put: |s, v| s.remnant_spin.t0 = v,
        valid: any_finite,
    },
    Slot {
        key: "remnant_spin.t2",
        get: |s| s.remnant_spin.t2,
        put: |s, v| s.remnant_spin.t2 = v,
        valid: any_finite,
    },
    Slot {
        key: "remnant_spin.t3",
        get: |s| s.remnant_spin.t3,
        put: |s, v| s.remnant_spin.t3 = v,
        valid: any_finite,
    },
    Slot {
        key: "remnant_spin.scatter",
        get: |s| s.remnant_spin.scatter,
        put: |s, v| s.remnant_spin.scatter = v,
        valid: not_negative,
    },
    Slot {
        key: "radiated_energy.p0",
        get: |s| s.radiated_energy.p0,
        put: |s, v| s.radiated_energy.p0 = v,
        valid: any_finite,
    },
    Slot {
        key: "radiated_energy.p1",
        get: |s| s.radiated_energy.p1,
        put: |s, v| s.radiated_energy.p1 = v,
        valid: any_finite,
    },
    Slot {
        key: "radiated_energy.scatter",
        get: |s| s.radiated_energy.scatter,
        put: |s, v| s.radiated_energy.scatter = v,
        valid: not_negative,
    },
    Slot {
        key: "recoil.a_km_s",
        get: |s| s.recoil.a_km_s,
        put: |s, v| s.recoil.a_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.b",
        get: |s| s.recoil.b,
        put: |s, v| s.recoil.b = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.h_km_s",
        get: |s| s.recoil.h_km_s,
        put: |s, v| s.recoil.h_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.v11_km_s",
        get: |s| s.recoil.v11_km_s,
        put: |s, v| s.recoil.v11_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.va_km_s",
        get: |s| s.recoil.va_km_s,
        put: |s, v| s.recoil.va_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.vb_km_s",
        get: |s| s.recoil.vb_km_s,
        put: |s, v| s.recoil.vb_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.vc_km_s",
        get: |s| s.recoil.vc_km_s,
        put: |s, v| s.recoil.vc_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.c2_km_s",
        get: |s| s.recoil.c2_km_s,
        put: |s, v| s.recoil.c2_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.c3_km_s",
        get: |s| s.recoil.c3_km_s,
        put: |s, v| s.recoil.c3_km_s = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.zeta_deg",
        get: |s| s.recoil.zeta_deg,
        put: |s, v| s.recoil.zeta_deg = v,
        valid: any_finite,
    },
    Slot {
        key: "recoil.scatter",
        get: |s| s.recoil.scatter,
        put: |s, v| s.recoil.scatter = v,
        valid: not_negative,
    },
    Slot {
        key: "quasinormal_mode.f1",
        get: |s| s.quasinormal_mode.f1,
        put: |s, v| s.quasinormal_mode.f1 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.f2",
        get: |s| s.quasinormal_mode.f2,
        put: |s, v| s.quasinormal_mode.f2 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.f3",
        get: |s| s.quasinormal_mode.f3,
        put: |s, v| s.quasinormal_mode.f3 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.q1",
        get: |s| s.quasinormal_mode.q1,
        put: |s, v| s.quasinormal_mode.q1 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.q2",
        get: |s| s.quasinormal_mode.q2,
        put: |s, v| s.quasinormal_mode.q2 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.q3",
        get: |s| s.quasinormal_mode.q3,
        put: |s, v| s.quasinormal_mode.q3 = v,
        valid: any_finite,
    },
    Slot {
        key: "quasinormal_mode.scatter",
        get: |s| s.quasinormal_mode.scatter,
        put: |s, v| s.quasinormal_mode.scatter = v,
        valid: not_negative,
    },
    Slot {
        key: "quasinormal_mode.valid_min.spin_final",
        get: |s| s.quasinormal_mode.valid_min_spin_final,
        put: |s, v| s.quasinormal_mode.valid_min_spin_final = v,
        valid: spin_bound,
    },
    Slot {
        key: "quasinormal_mode.valid_max.spin_final",
        get: |s| s.quasinormal_mode.valid_max_spin_final,
        put: |s, v| s.quasinormal_mode.valid_max_spin_final = v,
        valid: spin_bound,
    },
];

pub(crate) static SET_SLOTS: [SetSlot; 8] = [
    SetSlot {
        key: "constants",
        current: |s| s.constants.key,
        select: |s, name| match Constants::by_key(name) {
            Some(c) => {
                s.constants = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "density_boost",
        current: |s| s.density_boost.key,
        select: |s, name| match DensityBoost::by_key(name) {
            Some(c) => {
                s.density_boost = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "thermal_feedback",
        current: |s| s.thermal_feedback.key,
        select: |s, name| match ThermalFeedback::by_key(name) {
            Some(c) => {
                s.thermal_feedback = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "eccentric_merger_time",
        current: |s| s.eccentric_merger_time.key,
        select: |s, name| match EccentricMergerTime::by_key(name) {
            Some(c) => {
                s.eccentric_merger_time = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "remnant_spin",
        current: |s| s.remnant_spin.key,
        select: |s, name| match RemnantSpin::by_key(name) {
            Some(c) => {
                s.remnant_spin = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "radiated_energy",
        current: |s| s.radiated_energy.key,
        select: |s, name| match RadiatedEnergy::by_key(name) {
            Some(c) => {
                s.radiated_energy = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "recoil",
        current: |s| s.recoil.key,
        select: |s, name| match Recoil::by_key(name) {
            Some(c) => {
                s.recoil = c;
                true
            }
            None => false,
        },
    },
    SetSlot {
        key: "quasinormal_mode",
        current: |s| s.quasinormal_mode.key,
        select: |s, name| match QuasinormalMode::by_key(name) {
            Some(c) => {
                s.quasinormal_mode = c;
                true
            }
            None => false,
        },
    },
];

/// What a key names.
#[derive(Clone, Copy)]
pub(crate) enum Target {
    /// A set field (index in `SET_SLOTS`).
    Set(usize),
    /// A numeric key (index in `SLOTS`); `sd` is true for the key `name_sd`.
    Value { slot: usize, sd: bool },
}

fn same(a: &str, b: &str, fold: bool) -> bool {
    if fold {
        a.eq_ignore_ascii_case(b)
    } else {
        a == b
    }
}

/// True when `parent` + `.` + `child` (or `child` alone when `parent` is empty) is `key`.
pub(crate) fn joined_eq(parent: &str, child: &str, key: &str, fold: bool) -> bool {
    let (pl, cl) = (parent.len(), child.len());
    if pl == 0 {
        return same(child, key, fold);
    }
    let kb = key.as_bytes();
    if kb.len() != pl + 1 + cl || kb.get(pl) != Some(&b'.') {
        return false;
    }
    match (key.get(..pl), key.get(pl + 1..)) {
        (Some(p), Some(c)) => same(parent, p, fold) && same(child, c, fold),
        _ => false,
    }
}

fn strip_sd(name: &str, fold: bool) -> Option<&str> {
    let cut = name.len().checked_sub(3)?;
    let (head, tail) = (name.get(..cut)?, name.get(cut..)?);
    if !head.is_empty() && same(tail, "_sd", fold) {
        Some(head)
    } else {
        None
    }
}

fn find_value(parent: &str, child: &str, fold: bool) -> Option<usize> {
    SLOTS
        .iter()
        .position(|s| joined_eq(parent, child, s.key, fold))
}

/// Finds what a key names. `parent` is empty for a flat key. `fold` ignores ASCII case (env names).
pub(crate) fn resolve(parent: &str, child: &str, fold: bool) -> Option<Target> {
    if parent.is_empty() {
        if let Some(i) = SET_SLOTS.iter().position(|s| same(s.key, child, fold)) {
            return Some(Target::Set(i));
        }
    } else if same(child, "set", fold) {
        if let Some(i) = SET_SLOTS.iter().position(|s| same(s.key, parent, fold)) {
            return Some(Target::Set(i));
        }
    }
    if let Some(slot) = find_value(parent, child, fold) {
        return Some(Target::Value { slot, sd: false });
    }
    let stem = strip_sd(child, fold)?;
    find_value(parent, stem, fold).map(|slot| Target::Value { slot, sd: true })
}

/// The check of one value and one standard deviation of a slot.
pub(crate) fn slot_ok(slot: &Slot, v: Measured<f64>) -> bool {
    (slot.valid)(v.value()) && v.std_dev().is_finite() && v.std_dev() >= 0.0
}

impl Settings {
    /// The default settings: the named set `codata2022_iau2015`.
    pub const DEFAULT: Settings = Settings {
        constants: Constants::CODATA2022_IAU2015,
        electron_mean_molecular_weight: Measured::exact(1.0),
        eddington_rate_efficiency: Measured::exact(crate::exact::ratio(1, 10)),
        bondi_radius_factor: Measured::exact(1.0),
        bondi_hoyle_factor: Measured::exact(4.0),
        radiative_efficiency: Measured::exact(crate::exact::ratio(1, 10)),
        tidal_radius_structure_factor: Measured::exact(1.0),
        hills_critical_radius_rg: Measured::exact(2.0),
        debris_energy_spread_factor: Measured::exact(1.0),
        bound_debris_fraction: Measured::exact(crate::exact::ratio(1, 2)),
        fallback_decay_index: Measured::exact(crate::exact::ratio(5, 3)),
        density_boost: DensityBoost::BS09_BOOST,
        thermal_feedback: ThermalFeedback::BS09_FEEDBACK,
        eccentric_merger_time: EccentricMergerTime::MANDEL21_MERGER_TIME_FIT,
        remnant_spin: RemnantSpin::BARAUSSE09_SPIN_ALIGNED,
        radiated_energy: RadiatedEnergy::BMR12_RADIATED_ENERGY_EQUAL_MASS,
        recoil: Recoil::GEROSA_KESDEN16_KICK,
        quasinormal_mode: QuasinormalMode::BERTI06_L2_M2_N0,
    };

    /// One entry for each setting, in the order of `spec/settings.tsv`.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// assert!(!Settings::info().is_empty());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsinfo`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn info() -> &'static [SettingInfo] {
        &INFO
    }

    /// Reads a value by key (`constants.speed_of_light`), or a standard deviation by the key with
    /// `_sd` at its end (the returned value is then that standard deviation). A set field has no value.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let s = Settings::DEFAULT;
    /// assert_eq!(s.get("constants.speed_of_light").unwrap().value(), 299_792_458.0);
    /// assert!(s.get("constants.nope").is_none());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsget`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn get(&self, key: &str) -> Option<Measured<f64>> {
        match resolve("", key, false)? {
            Target::Value { slot, sd: false } => Some((SLOTS.get(slot)?.get)(self)),
            Target::Value { slot, sd: true } => {
                Some(Measured::exact((SLOTS.get(slot)?.get)(self).std_dev()))
            }
            Target::Set(_) => None,
        }
    }

    /// Sets a value and its standard deviation by key. With the key `name_sd` it sets only the
    /// standard deviation, to `value.value()`.
    ///
    /// # Errors
    /// `UnknownKey`, `OutOfRange` (the value is not in its range) or `NegativeStdDev`; line 0.
    ///
    /// ```
    /// # use ricemath_blackhole::{Measured, Settings};
    /// let mut s = Settings::DEFAULT;
    /// s.set("constants.speed_of_light", Measured::exact(3.0e8)).unwrap();
    /// assert!(s.set("constants.speed_of_light", Measured::exact(-1.0)).is_err());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsset`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn set(&mut self, key: &str, value: Measured<f64>) -> Result<(), ConfigError> {
        match resolve("", key, false) {
            Some(Target::Value { slot, sd: false }) => {
                let entry = SLOTS
                    .get(slot)
                    .ok_or_else(|| ConfigError::call(ConfigErrorKind::UnknownKey))?;
                if !slot_ok(entry, value) {
                    return Err(ConfigError::call(ConfigErrorKind::OutOfRange));
                }
                (entry.put)(self, value);
                Ok(())
            }
            Some(Target::Value { slot, sd: true }) => {
                let entry = SLOTS
                    .get(slot)
                    .ok_or_else(|| ConfigError::call(ConfigErrorKind::UnknownKey))?;
                let sd = value.value();
                if !(sd.is_finite() && sd >= 0.0) {
                    return Err(ConfigError::call(ConfigErrorKind::NegativeStdDev));
                }
                let old = (entry.get)(self);
                (entry.put)(self, crate::uncertain::raw(old.value(), sd));
                Ok(())
            }
            _ => Err(ConfigError::call(ConfigErrorKind::UnknownKey)),
        }
    }

    /// Sets the value of `key` to the fraction `num/den` with a standard deviation of 0 (section 4 of
    /// `spec/exact.md`).
    ///
    /// # Errors
    /// `BadNumber` when `crate::exact::fraction` refuses the fraction; otherwise as [`Settings::set`].
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let mut s = Settings::DEFAULT;
    /// s.set_fraction("constants.gravitational_constant", 1, 3).unwrap();
    /// assert_eq!(s.get("constants.gravitational_constant").unwrap().value(), 1.0 / 3.0);
    /// assert!(s.set_fraction("constants.gravitational_constant", 1, 0).is_err());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsset_fraction`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn set_fraction(&mut self, key: &str, num: i64, den: i64) -> Result<(), ConfigError> {
        let Some(v) = crate::exact::fraction(num, den) else {
            return Err(ConfigError::call(ConfigErrorKind::BadNumber));
        };
        self.set(key, Measured::exact(v))
    }

    /// Selects a named set for a set field.
    ///
    /// # Errors
    /// `UnknownKey` when `key` is not a set field; `UnknownSet` when the set is not a named set of that field.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let mut s = Settings::DEFAULT;
    /// s.set_named("constants", "codata2022_iau2015").unwrap();
    /// assert!(s.set_named("constants", "other").is_err());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsset_named`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn set_named(&mut self, key: &str, set_key: &str) -> Result<(), ConfigError> {
        match resolve("", key, false) {
            Some(Target::Set(i)) => {
                if (SET_SLOTS
                    .get(i)
                    .ok_or_else(|| ConfigError::call(ConfigErrorKind::UnknownKey))?
                    .select)(self, set_key)
                {
                    Ok(())
                } else {
                    Err(ConfigError::call(ConfigErrorKind::UnknownSet))
                }
            }
            _ => Err(ConfigError::call(ConfigErrorKind::UnknownKey)),
        }
    }

    /// Checks that each value is finite and in its range, and each standard deviation is finite and not negative.
    ///
    /// # Errors
    /// `OutOfRange` or `NegativeStdDev` with line 0.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// assert!(Settings::DEFAULT.validate().is_ok());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/settings.md#settingsvalidate`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn validate(&self) -> Result<(), ConfigError> {
        for slot in &SLOTS {
            let v = (slot.get)(self);
            if !(slot.valid)(v.value()) {
                return Err(ConfigError::call(ConfigErrorKind::OutOfRange));
            }
            if !(v.std_dev().is_finite() && v.std_dev() >= 0.0) {
                return Err(ConfigError::call(ConfigErrorKind::NegativeStdDev));
            }
        }
        Ok(())
    }
}

/// One coefficient of a named set of any kind (constants and calibration sets).
///
/// ```
/// use ricemath_blackhole::named_set_value;
/// let g = named_set_value("codata2022_iau2015", "gravitational_constant").unwrap();
/// assert_eq!(g.value(), 6.67430e-11);
/// assert!(named_set_value("codata2022_iau2015", "nope").is_none());
/// ```
///
/// # References
///
/// Method: `docs/methods/settings.md#named_set_value`.
/// Kind: definition; the method section gives the source or the derivation.
#[must_use]
pub fn named_set_value(set_key: &str, coefficient: &str) -> Option<Measured<f64>> {
    let mut probe = Settings::DEFAULT;
    let parent = if let Some(c) = Constants::by_key(set_key) {
        probe.constants = c;
        "constants"
    } else if let Some(c) = DensityBoost::by_key(set_key) {
        probe.density_boost = c;
        "density_boost"
    } else if let Some(c) = ThermalFeedback::by_key(set_key) {
        probe.thermal_feedback = c;
        "thermal_feedback"
    } else if let Some(c) = EccentricMergerTime::by_key(set_key) {
        probe.eccentric_merger_time = c;
        "eccentric_merger_time"
    } else if let Some(c) = RemnantSpin::by_key(set_key) {
        probe.remnant_spin = c;
        "remnant_spin"
    } else if let Some(c) = RadiatedEnergy::by_key(set_key) {
        probe.radiated_energy = c;
        "radiated_energy"
    } else if let Some(c) = Recoil::by_key(set_key) {
        probe.recoil = c;
        "recoil"
    } else {
        probe.quasinormal_mode = QuasinormalMode::by_key(set_key)?;
        "quasinormal_mode"
    };
    let slot = find_value(parent, coefficient, false)?;
    Some((SLOTS.get(slot)?.get)(&probe))
}
