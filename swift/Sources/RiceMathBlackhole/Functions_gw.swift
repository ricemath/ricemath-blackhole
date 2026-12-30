// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module gw
    /// h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit.
    public static func gw_background_characteristic_strain(_ frequency_hz: Double, _ amplitude: Double, _ reference_frequency_hz: Double, _ spectral_exponent: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_background_characteristic_strain(frequency_hz, amplitude, reference_frequency_hz, spectral_exponent, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_background_characteristic_strain(_ frequency_hz: Float, _ amplitude: Float, _ reference_frequency_hz: Float, _ spectral_exponent: Float) throws -> Float {
        let result: Double = try gw_background_characteristic_strain(Double(frequency_hz), Double(amplitude), Double(reference_frequency_hz), Double(spectral_exponent))
        return Float(result)
    }

    /// h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With a standard deviation.
    public static func gw_background_characteristic_strain_u(_ frequency_hz: Measured, _ amplitude: Measured, _ reference_frequency_hz: Measured, _ spectral_exponent: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_background_characteristic_strain_u(Support.measured(frequency_hz), Support.measured(amplitude), Support.measured(reference_frequency_hz), Support.measured(spectral_exponent), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// h_c = A (f / f_ref)^alpha. Units: frequencies in hertz; amplitude and result have no unit. With a matrix of correlation.
    public static func gw_background_characteristic_strain_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_background_characteristic_strain_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
    public static func gw_gw_frequency_hz(_ orbital_period_yr: Double, _ redshift: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_gw_frequency_hz(orbital_period_yr, redshift, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_gw_frequency_hz(_ orbital_period_yr: Float, _ redshift: Float) throws -> Float {
        let result: Double = try gw_gw_frequency_hz(Double(orbital_period_yr), Double(redshift))
        return Float(result)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz.
    public static func gw_gw_frequency_hz(_ settings: Settings, _ orbital_period_yr: Double, _ redshift: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_gw_frequency_hz_with(settings.pointer, orbital_period_yr, redshift, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_gw_frequency_hz(_ settings: Settings, _ orbital_period_yr: Float, _ redshift: Float) throws -> Float {
        let result: Double = try gw_gw_frequency_hz(settings, Double(orbital_period_yr), Double(redshift))
        return Float(result)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a standard deviation.
    public static func gw_gw_frequency_hz_u(_ orbital_period_yr: Measured, _ redshift: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_gw_frequency_hz_u(nil, Support.measured(orbital_period_yr), Support.measured(redshift), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a standard deviation.
    public static func gw_gw_frequency_hz_u(_ settings: Settings, _ orbital_period_yr: Measured, _ redshift: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_gw_frequency_hz_u(settings.pointer, Support.measured(orbital_period_yr), Support.measured(redshift), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a matrix of correlation.
    public static func gw_gw_frequency_hz_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_gw_frequency_hz_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// f = 2 / (P (1 + z)). Units: period in years (frame of the source), result in hertz. With a matrix of correlation.
    public static func gw_gw_frequency_hz_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_gw_frequency_hz_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit.
    public static func gw_hellings_downs(_ separation_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_hellings_downs(separation_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_hellings_downs(_ separation_rad: Float) throws -> Float {
        let result: Double = try gw_hellings_downs(Double(separation_rad))
        return Float(result)
    }

    /// Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With a standard deviation.
    public static func gw_hellings_downs_u(_ separation_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_hellings_downs_u(Support.measured(separation_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Gamma = 1/2 - x/4 + (3/2) x ln(x), x = sin^2(angle/2); 1/2 at angle 0 (two different pulsars). Units: angle in radians; result has no unit. With a matrix of correlation.
    public static func gw_hellings_downs_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_hellings_downs_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
    public static func gw_strain_amplitude_face_on(_ chirp_mass_msun: Double, _ gw_frequency_hz: Double, _ distance_mpc: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_strain_amplitude_face_on(chirp_mass_msun, gw_frequency_hz, distance_mpc, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_strain_amplitude_face_on(_ chirp_mass_msun: Float, _ gw_frequency_hz: Float, _ distance_mpc: Float) throws -> Float {
        let result: Double = try gw_strain_amplitude_face_on(Double(chirp_mass_msun), Double(gw_frequency_hz), Double(distance_mpc))
        return Float(result)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit.
    public static func gw_strain_amplitude_face_on(_ settings: Settings, _ chirp_mass_msun: Double, _ gw_frequency_hz: Double, _ distance_mpc: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_strain_amplitude_face_on_with(settings.pointer, chirp_mass_msun, gw_frequency_hz, distance_mpc, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func gw_strain_amplitude_face_on(_ settings: Settings, _ chirp_mass_msun: Float, _ gw_frequency_hz: Float, _ distance_mpc: Float) throws -> Float {
        let result: Double = try gw_strain_amplitude_face_on(settings, Double(chirp_mass_msun), Double(gw_frequency_hz), Double(distance_mpc))
        return Float(result)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a standard deviation.
    public static func gw_strain_amplitude_face_on_u(_ chirp_mass_msun: Measured, _ gw_frequency_hz: Measured, _ distance_mpc: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_strain_amplitude_face_on_u(nil, Support.measured(chirp_mass_msun), Support.measured(gw_frequency_hz), Support.measured(distance_mpc), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a standard deviation.
    public static func gw_strain_amplitude_face_on_u(_ settings: Settings, _ chirp_mass_msun: Measured, _ gw_frequency_hz: Measured, _ distance_mpc: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_gw_strain_amplitude_face_on_u(settings.pointer, Support.measured(chirp_mass_msun), Support.measured(gw_frequency_hz), Support.measured(distance_mpc), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a matrix of correlation.
    public static func gw_strain_amplitude_face_on_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_strain_amplitude_face_on_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// h0 = 4 (G Mc)^(5/3) (pi f)^(2/3) / (c^4 D). Units: chirp mass in solar masses, frequency in hertz, distance in megaparsec; result has no unit. With a matrix of correlation.
    public static func gw_strain_amplitude_face_on_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_gw_strain_amplitude_face_on_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
