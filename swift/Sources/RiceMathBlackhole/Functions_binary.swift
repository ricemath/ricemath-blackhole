// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module binary
    /// Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses.
    public static func binary_chirp_mass_msun(_ mass1_msun: Double, _ mass2_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_chirp_mass_msun(mass1_msun, mass2_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_chirp_mass_msun(_ mass1_msun: Float, _ mass2_msun: Float) throws -> Float {
        let result: Double = try binary_chirp_mass_msun(Double(mass1_msun), Double(mass2_msun))
        return Float(result)
    }

    /// Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With a standard deviation.
    public static func binary_chirp_mass_msun_u(_ mass1_msun: Measured, _ mass2_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_chirp_mass_msun_u(Support.measured(mass1_msun), Support.measured(mass2_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mc = (m1 m2)^(3/5) / (m1 + m2)^(1/5). Units: masses and result in solar masses. With a matrix of correlation.
    public static func binary_chirp_mass_msun_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_chirp_mass_msun_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit.
    public static func binary_eccentricity_enhancement(_ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_eccentricity_enhancement(eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_eccentricity_enhancement(_ eccentricity: Float) throws -> Float {
        let result: Double = try binary_eccentricity_enhancement(Double(eccentricity))
        return Float(result)
    }

    /// F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With a standard deviation.
    public static func binary_eccentricity_enhancement_u(_ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_eccentricity_enhancement_u(Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// F(e) = (1 + 73/24 e^2 + 37/96 e^4) / (1 - e^2)^(7/2). Units: no unit. With a matrix of correlation.
    public static func binary_eccentricity_enhancement_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_eccentricity_enhancement_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
    public static func binary_merger_time_yr(_ mass1_msun: Double, _ mass2_msun: Double, _ semi_major_axis_pc: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_merger_time_yr(mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_merger_time_yr(_ mass1_msun: Float, _ mass2_msun: Float, _ semi_major_axis_pc: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try binary_merger_time_yr(Double(mass1_msun), Double(mass2_msun), Double(semi_major_axis_pc), Double(eccentricity))
        return Float(result)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years.
    public static func binary_merger_time_yr(_ settings: Settings, _ mass1_msun: Double, _ mass2_msun: Double, _ semi_major_axis_pc: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_merger_time_yr_with(settings.pointer, mass1_msun, mass2_msun, semi_major_axis_pc, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_merger_time_yr(_ settings: Settings, _ mass1_msun: Float, _ mass2_msun: Float, _ semi_major_axis_pc: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try binary_merger_time_yr(settings, Double(mass1_msun), Double(mass2_msun), Double(semi_major_axis_pc), Double(eccentricity))
        return Float(result)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a standard deviation.
    public static func binary_merger_time_yr_u(_ mass1_msun: Measured, _ mass2_msun: Measured, _ semi_major_axis_pc: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_merger_time_yr_u(nil, Support.measured(mass1_msun), Support.measured(mass2_msun), Support.measured(semi_major_axis_pc), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a standard deviation.
    public static func binary_merger_time_yr_u(_ settings: Settings, _ mass1_msun: Measured, _ mass2_msun: Measured, _ semi_major_axis_pc: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_merger_time_yr_u(settings.pointer, Support.measured(mass1_msun), Support.measured(mass2_msun), Support.measured(semi_major_axis_pc), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a matrix of correlation.
    public static func binary_merger_time_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_merger_time_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// T = T_c (1 + c1 e^n1 + c2 e^n2 + c3 e^n3) (1 - e^2)^(7/2), T_c = (5/256) c^5 a^4 / (G^3 m1 m2 M). Units: masses in solar masses, a in parsec; result in years. With a matrix of correlation.
    public static func binary_merger_time_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_merger_time_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
    public static func binary_stellar_hardening_time_yr(_ semi_major_axis_pc: Double, _ stellar_density_msun_pc3: Double, _ velocity_dispersion_km_s: Double, _ hardening_rate: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_stellar_hardening_time_yr(semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_stellar_hardening_time_yr(_ semi_major_axis_pc: Float, _ stellar_density_msun_pc3: Float, _ velocity_dispersion_km_s: Float, _ hardening_rate: Float) throws -> Float {
        let result: Double = try binary_stellar_hardening_time_yr(Double(semi_major_axis_pc), Double(stellar_density_msun_pc3), Double(velocity_dispersion_km_s), Double(hardening_rate))
        return Float(result)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years.
    public static func binary_stellar_hardening_time_yr(_ settings: Settings, _ semi_major_axis_pc: Double, _ stellar_density_msun_pc3: Double, _ velocity_dispersion_km_s: Double, _ hardening_rate: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_stellar_hardening_time_yr_with(settings.pointer, semi_major_axis_pc, stellar_density_msun_pc3, velocity_dispersion_km_s, hardening_rate, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func binary_stellar_hardening_time_yr(_ settings: Settings, _ semi_major_axis_pc: Float, _ stellar_density_msun_pc3: Float, _ velocity_dispersion_km_s: Float, _ hardening_rate: Float) throws -> Float {
        let result: Double = try binary_stellar_hardening_time_yr(settings, Double(semi_major_axis_pc), Double(stellar_density_msun_pc3), Double(velocity_dispersion_km_s), Double(hardening_rate))
        return Float(result)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a standard deviation.
    public static func binary_stellar_hardening_time_yr_u(_ semi_major_axis_pc: Measured, _ stellar_density_msun_pc3: Measured, _ velocity_dispersion_km_s: Measured, _ hardening_rate: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_stellar_hardening_time_yr_u(nil, Support.measured(semi_major_axis_pc), Support.measured(stellar_density_msun_pc3), Support.measured(velocity_dispersion_km_s), Support.measured(hardening_rate), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a standard deviation.
    public static func binary_stellar_hardening_time_yr_u(_ settings: Settings, _ semi_major_axis_pc: Measured, _ stellar_density_msun_pc3: Measured, _ velocity_dispersion_km_s: Measured, _ hardening_rate: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_binary_stellar_hardening_time_yr_u(settings.pointer, Support.measured(semi_major_axis_pc), Support.measured(stellar_density_msun_pc3), Support.measured(velocity_dispersion_km_s), Support.measured(hardening_rate), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a matrix of correlation.
    public static func binary_stellar_hardening_time_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_stellar_hardening_time_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// a / |da/dt| = sigma / (G rho H a), with d(1/a)/dt = G rho H / sigma. Units: a in parsec, density in solar masses per cubic parsec, sigma in km/s; result in years. With a matrix of correlation.
    public static func binary_stellar_hardening_time_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_binary_stellar_hardening_time_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
