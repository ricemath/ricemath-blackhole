// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module remnant
    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
    public static func remnant_final_mass_fraction(_ mass_ratio: Double, _ spin1_parallel: Double, _ spin2_parallel: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_mass_fraction(mass_ratio, spin1_parallel, spin2_parallel, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_mass_fraction(_ mass_ratio: Float, _ spin1_parallel: Float, _ spin2_parallel: Float) throws -> Float {
        let result: Double = try remnant_final_mass_fraction(Double(mass_ratio), Double(spin1_parallel), Double(spin2_parallel))
        return Float(result)
    }

    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless.
    public static func remnant_final_mass_fraction(_ settings: Settings, _ mass_ratio: Double, _ spin1_parallel: Double, _ spin2_parallel: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_mass_fraction_with(settings.pointer, mass_ratio, spin1_parallel, spin2_parallel, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_mass_fraction(_ settings: Settings, _ mass_ratio: Float, _ spin1_parallel: Float, _ spin2_parallel: Float) throws -> Float {
        let result: Double = try remnant_final_mass_fraction(settings, Double(mass_ratio), Double(spin1_parallel), Double(spin2_parallel))
        return Float(result)
    }

    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a standard deviation.
    public static func remnant_final_mass_fraction_u(_ mass_ratio: Measured, _ spin1_parallel: Measured, _ spin2_parallel: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_mass_fraction_u(nil, Support.measured(mass_ratio), Support.measured(spin1_parallel), Support.measured(spin2_parallel), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a standard deviation.
    public static func remnant_final_mass_fraction_u(_ settings: Settings, _ mass_ratio: Measured, _ spin1_parallel: Measured, _ spin2_parallel: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_mass_fraction_u(settings.pointer, Support.measured(mass_ratio), Support.measured(spin1_parallel), Support.measured(spin2_parallel), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a matrix of correlation.
    public static func remnant_final_mass_fraction_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_mass_fraction_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// M_f / M = 1 - E_rad / M, E_rad / M = nu (1 - E_ISCO(at)) + 4 nu^2 (4 p0 + 16 p1 at (at + 1) + E_ISCO(at) - 1), at = (chi1 + q^2 chi2) / (1 + q)^2, E_ISCO = sqrt(1 - 2 / (3 r)). Units: dimensionless. With a matrix of correlation.
    public static func remnant_final_mass_fraction_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_mass_fraction_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
    public static func remnant_final_spin(_ mass_ratio: Double, _ spin1: Double, _ spin2: Double, _ tilt1_rad: Double, _ tilt2_rad: Double, _ delta_phi_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_spin(_ mass_ratio: Float, _ spin1: Float, _ spin2: Float, _ tilt1_rad: Float, _ tilt2_rad: Float, _ delta_phi_rad: Float) throws -> Float {
        let result: Double = try remnant_final_spin(Double(mass_ratio), Double(spin1), Double(spin2), Double(tilt1_rad), Double(tilt2_rad), Double(delta_phi_rad))
        return Float(result)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less).
    public static func remnant_final_spin(_ settings: Settings, _ mass_ratio: Double, _ spin1: Double, _ spin2: Double, _ tilt1_rad: Double, _ tilt2_rad: Double, _ delta_phi_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_with(settings.pointer, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_spin(_ settings: Settings, _ mass_ratio: Float, _ spin1: Float, _ spin2: Float, _ tilt1_rad: Float, _ tilt2_rad: Float, _ delta_phi_rad: Float) throws -> Float {
        let result: Double = try remnant_final_spin(settings, Double(mass_ratio), Double(spin1), Double(spin2), Double(tilt1_rad), Double(tilt2_rad), Double(delta_phi_rad))
        return Float(result)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a standard deviation.
    public static func remnant_final_spin_u(_ mass_ratio: Measured, _ spin1: Measured, _ spin2: Measured, _ tilt1_rad: Measured, _ tilt2_rad: Measured, _ delta_phi_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_u(nil, Support.measured(mass_ratio), Support.measured(spin1), Support.measured(spin2), Support.measured(tilt1_rad), Support.measured(tilt2_rad), Support.measured(delta_phi_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a standard deviation.
    public static func remnant_final_spin_u(_ settings: Settings, _ mass_ratio: Measured, _ spin1: Measured, _ spin2: Measured, _ tilt1_rad: Measured, _ tilt2_rad: Measured, _ delta_phi_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_u(settings.pointer, Support.measured(mass_ratio), Support.measured(spin1), Support.measured(spin2), Support.measured(tilt1_rad), Support.measured(tilt2_rad), Support.measured(delta_phi_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a matrix of correlation.
    public static func remnant_final_spin_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_spin_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// chi_f = min(1, |chit + nu l L|), chit = (chi1 + q^2 chi2) / (1 + q)^2 as a vector, l = 2 sqrt(3) + t2 nu + t3 nu^2 + s4 (1+q)^4/(1+q^2)^2 chit^2 + (s5 nu + t0 + 2) (1+q)^2/(1+q^2) chit_par. Units: dimensionless; angles in radians, as near the merger (separation of about 10 G M / c^2 or less). With a matrix of correlation.
    public static func remnant_final_spin_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_spin_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
    public static func remnant_final_spin_aligned(_ mass_ratio: Double, _ spin1_parallel: Double, _ spin2_parallel: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_aligned(mass_ratio, spin1_parallel, spin2_parallel, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_spin_aligned(_ mass_ratio: Float, _ spin1_parallel: Float, _ spin2_parallel: Float) throws -> Float {
        let result: Double = try remnant_final_spin_aligned(Double(mass_ratio), Double(spin1_parallel), Double(spin2_parallel))
        return Float(result)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L.
    public static func remnant_final_spin_aligned(_ settings: Settings, _ mass_ratio: Double, _ spin1_parallel: Double, _ spin2_parallel: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_aligned_with(settings.pointer, mass_ratio, spin1_parallel, spin2_parallel, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_final_spin_aligned(_ settings: Settings, _ mass_ratio: Float, _ spin1_parallel: Float, _ spin2_parallel: Float) throws -> Float {
        let result: Double = try remnant_final_spin_aligned(settings, Double(mass_ratio), Double(spin1_parallel), Double(spin2_parallel))
        return Float(result)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a standard deviation.
    public static func remnant_final_spin_aligned_u(_ mass_ratio: Measured, _ spin1_parallel: Measured, _ spin2_parallel: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_aligned_u(nil, Support.measured(mass_ratio), Support.measured(spin1_parallel), Support.measured(spin2_parallel), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a standard deviation.
    public static func remnant_final_spin_aligned_u(_ settings: Settings, _ mass_ratio: Measured, _ spin1_parallel: Measured, _ spin2_parallel: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_final_spin_aligned_u(settings.pointer, Support.measured(mass_ratio), Support.measured(spin1_parallel), Support.measured(spin2_parallel), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a matrix of correlation.
    public static func remnant_final_spin_aligned_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_spin_aligned_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// a = at + at nu (s4 at + s5 nu + t0) + nu (2 sqrt(3) + t2 nu + t3 nu^2), at = (chi1 + q^2 chi2) / (1 + q^2), nu = q / (1 + q)^2; |a| above 1 gives 1 with its sign. Units: dimensionless; negative is opposite to L. With a matrix of correlation.
    public static func remnant_final_spin_aligned_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_final_spin_aligned_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
    public static func remnant_qnm_frequency_hz(_ modeKey: String, _ mass_final_msun: Double, _ spin_final: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_frequency_hz(keyPointer, keyCount, mass_final_msun, spin_final, &out, &detail) }
        try Support.check(status, detail)
        return out
    }

    public static func remnant_qnm_frequency_hz(_ modeKey: String, _ mass_final_msun: Float, _ spin_final: Float) throws -> Float {
        let result: Double = try remnant_qnm_frequency_hz(modeKey, Double(mass_final_msun), Double(spin_final))
        return Float(result)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz.
    public static func remnant_qnm_frequency_hz(_ settings: Settings, _ modeKey: String, _ mass_final_msun: Double, _ spin_final: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_frequency_hz_with(settings.pointer, keyPointer, keyCount, mass_final_msun, spin_final, &out, &detail) }
        try Support.check(status, detail)
        return out
    }

    public static func remnant_qnm_frequency_hz(_ settings: Settings, _ modeKey: String, _ mass_final_msun: Float, _ spin_final: Float) throws -> Float {
        let result: Double = try remnant_qnm_frequency_hz(settings, modeKey, Double(mass_final_msun), Double(spin_final))
        return Float(result)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a standard deviation.
    public static func remnant_qnm_frequency_hz_u(_ modeKey: String, _ mass_final_msun: Measured, _ spin_final: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_frequency_hz_u(nil, keyPointer, keyCount, Support.measured(mass_final_msun), Support.measured(spin_final), &out, &detail) }
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a standard deviation.
    public static func remnant_qnm_frequency_hz_u(_ settings: Settings, _ modeKey: String, _ mass_final_msun: Measured, _ spin_final: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_frequency_hz_u(settings.pointer, keyPointer, keyCount, Support.measured(mass_final_msun), Support.measured(spin_final), &out, &detail) }
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a matrix of correlation.
    public static func remnant_qnm_frequency_hz_propagate(_ modeKey: String, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_qnm_frequency_hz_propagate(nil, keyPointer, keyCount, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        } }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// f = F c^3 / (2 pi G M_f), F = f1 + f2 (1 - j)^f3, G M_f = solar_mass_parameter * mass. Units: mass in solar masses (in the frame of the hole: times (1 + z)); result in Hz. With a matrix of correlation.
    public static func remnant_qnm_frequency_hz_propagate(_ settings: Settings, _ modeKey: String, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_qnm_frequency_hz_propagate(settings.pointer, keyPointer, keyCount, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        } }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless.
    public static func remnant_qnm_quality_factor(_ modeKey: String, _ spin_final: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_quality_factor(keyPointer, keyCount, spin_final, &out, &detail) }
        try Support.check(status, detail)
        return out
    }

    public static func remnant_qnm_quality_factor(_ modeKey: String, _ spin_final: Float) throws -> Float {
        let result: Double = try remnant_qnm_quality_factor(modeKey, Double(spin_final))
        return Float(result)
    }

    /// Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With a standard deviation.
    public static func remnant_qnm_quality_factor_u(_ modeKey: String, _ spin_final: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in rm_blackhole_remnant_qnm_quality_factor_u(keyPointer, keyCount, Support.measured(spin_final), &out, &detail) }
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Q = q1 + q2 (1 - j)^q3; the damping time of the amplitude is Q / (pi f). Units: dimensionless. With a matrix of correlation.
    public static func remnant_qnm_quality_factor_propagate(_ modeKey: String, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withBytes(modeKey) { keyPointer, keyCount in Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_qnm_quality_factor_propagate(keyPointer, keyCount, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        } }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
    public static func remnant_recoil_speed_km_s(_ mass_ratio: Double, _ spin1: Double, _ spin2: Double, _ tilt1_rad: Double, _ tilt2_rad: Double, _ delta_phi_rad: Double, _ phase_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_recoil_speed_km_s(mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_recoil_speed_km_s(_ mass_ratio: Float, _ spin1: Float, _ spin2: Float, _ tilt1_rad: Float, _ tilt2_rad: Float, _ delta_phi_rad: Float, _ phase_rad: Float) throws -> Float {
        let result: Double = try remnant_recoil_speed_km_s(Double(mass_ratio), Double(spin1), Double(spin2), Double(tilt1_rad), Double(tilt2_rad), Double(delta_phi_rad), Double(phase_rad))
        return Float(result)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L).
    public static func remnant_recoil_speed_km_s(_ settings: Settings, _ mass_ratio: Double, _ spin1: Double, _ spin2: Double, _ tilt1_rad: Double, _ tilt2_rad: Double, _ delta_phi_rad: Double, _ phase_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_recoil_speed_km_s_with(settings.pointer, mass_ratio, spin1, spin2, tilt1_rad, tilt2_rad, delta_phi_rad, phase_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func remnant_recoil_speed_km_s(_ settings: Settings, _ mass_ratio: Float, _ spin1: Float, _ spin2: Float, _ tilt1_rad: Float, _ tilt2_rad: Float, _ delta_phi_rad: Float, _ phase_rad: Float) throws -> Float {
        let result: Double = try remnant_recoil_speed_km_s(settings, Double(mass_ratio), Double(spin1), Double(spin2), Double(tilt1_rad), Double(tilt2_rad), Double(delta_phi_rad), Double(phase_rad))
        return Float(result)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a standard deviation.
    public static func remnant_recoil_speed_km_s_u(_ mass_ratio: Measured, _ spin1: Measured, _ spin2: Measured, _ tilt1_rad: Measured, _ tilt2_rad: Measured, _ delta_phi_rad: Measured, _ phase_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_recoil_speed_km_s_u(nil, Support.measured(mass_ratio), Support.measured(spin1), Support.measured(spin2), Support.measured(tilt1_rad), Support.measured(tilt2_rad), Support.measured(delta_phi_rad), Support.measured(phase_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a standard deviation.
    public static func remnant_recoil_speed_km_s_u(_ settings: Settings, _ mass_ratio: Measured, _ spin1: Measured, _ spin2: Measured, _ tilt1_rad: Measured, _ tilt2_rad: Measured, _ delta_phi_rad: Measured, _ phase_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_remnant_recoil_speed_km_s_u(settings.pointer, Support.measured(mass_ratio), Support.measured(spin1), Support.measured(spin2), Support.measured(tilt1_rad), Support.measured(tilt2_rad), Support.measured(delta_phi_rad), Support.measured(phase_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a matrix of correlation.
    public static func remnant_recoil_speed_km_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 7)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 7)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_recoil_speed_km_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// v = |(vm + vs cos(zeta), vs sin(zeta), vp)|, vm = A nu^2 ((1-q)/(1+q)) (1 + B nu), vs = H nu^2 Delta_par, vp = 16 nu^2 [Delta_perp (V11 + 2 VA x + 4 VB x^2 + 8 VC x^3) + 2 chit_perp Delta_par (C2 + 2 C3 x)] cos(Theta), x = chit_par, Delta = (chi1 - q chi2) / (1 + q). Units: km/s; angles in radians; phase_rad is the angle Theta of the paper (the user draws it; pi/2 removes the part along L). With a matrix of correlation.
    public static func remnant_recoil_speed_km_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 7)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 7)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_remnant_recoil_speed_km_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
