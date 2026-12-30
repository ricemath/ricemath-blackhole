// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module kerr
    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
    public static func kerr_gravitational_radius(_ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_gravitational_radius(mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_gravitational_radius(_ mass_msun: Float) throws -> Float {
        let result: Double = try kerr_gravitational_radius(Double(mass_msun))
        return Float(result)
    }

    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres.
    public static func kerr_gravitational_radius(_ settings: Settings, _ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_gravitational_radius_with(settings.pointer, mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_gravitational_radius(_ settings: Settings, _ mass_msun: Float) throws -> Float {
        let result: Double = try kerr_gravitational_radius(settings, Double(mass_msun))
        return Float(result)
    }

    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a standard deviation.
    public static func kerr_gravitational_radius_u(_ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_gravitational_radius_u(nil, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a standard deviation.
    public static func kerr_gravitational_radius_u(_ settings: Settings, _ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_gravitational_radius_u(settings.pointer, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a matrix of correlation.
    public static func kerr_gravitational_radius_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_gravitational_radius_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r_g = G M / c^2, G M = solar_mass_parameter * mass_msun. Units: mass in solar masses; result in metres. With a matrix of correlation.
    public static func kerr_gravitational_radius_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_gravitational_radius_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2.
    public static func kerr_horizon_radius_rg(_ spin: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_horizon_radius_rg(spin, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_horizon_radius_rg(_ spin: Float) throws -> Float {
        let result: Double = try kerr_horizon_radius_rg(Double(spin))
        return Float(result)
    }

    /// 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With a standard deviation.
    public static func kerr_horizon_radius_rg_u(_ spin: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_horizon_radius_rg_u(Support.measured(spin), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// 1 + sqrt((1 - a)(1 + a)). Units: spin has no unit; result in G M / c^2. With a matrix of correlation.
    public static func kerr_horizon_radius_rg_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_horizon_radius_rg_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit.
    public static func kerr_isco_efficiency(_ spin: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_isco_efficiency(spin, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_isco_efficiency(_ spin: Float) throws -> Float {
        let result: Double = try kerr_isco_efficiency(Double(spin))
        return Float(result)
    }

    /// 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With a standard deviation.
    public static func kerr_isco_efficiency_u(_ spin: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_isco_efficiency_u(Support.measured(spin), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// 1 - sqrt(1 - 2/(3r)) = q / (1 + sqrt(1 - q)), q = 2/(3r), r = isco_radius_rg(spin); photons that the hole captures are not included. Units: spin has no unit; result has no unit. With a matrix of correlation.
    public static func kerr_isco_efficiency_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_isco_efficiency_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2.
    public static func kerr_isco_radius_rg(_ spin: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_isco_radius_rg(spin, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_isco_radius_rg(_ spin: Float) throws -> Float {
        let result: Double = try kerr_isco_radius_rg(Double(spin))
        return Float(result)
    }

    /// r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. With a standard deviation.
    public static func kerr_isco_radius_rg_u(_ spin: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_isco_radius_rg_u(Support.measured(spin), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r = 3 + Z2 - s sqrt((3 - Z1)(3 + Z1 + 2 Z2)); Z1 = 1 + (1-a^2)^(1/3)((1+a)^(1/3)+(1-a)^(1/3)); Z2 = sqrt(3a^2+Z1^2); one Newton step on F = r^2 - 6r + 8a sqrt(r) - 3a^2 for |a| <= 99/100. Units: spin has no unit; result in G M / c^2. With a matrix of correlation.
    public static func kerr_isco_radius_rg_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_isco_radius_rg_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy.
    public static func kerr_orbit_specific_energy(_ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbit_specific_energy(spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_orbit_specific_energy(_ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_orbit_specific_energy(Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With a standard deviation.
    public static func kerr_orbit_specific_energy_u(_ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbit_specific_energy_u(Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// (r^(3/2) - 2 r^(1/2) + a) / (r^(3/4) sqrt(r^(3/2) - 3 r^(1/2) + 2a)). Units: spin has no unit; radius in G M / c^2; result in units of the rest-mass energy. With a matrix of correlation.
    public static func kerr_orbit_specific_energy_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_orbit_specific_energy_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_orbital_frequency_hz(_ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbital_frequency_hz(mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_orbital_frequency_hz(_ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_orbital_frequency_hz(Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_orbital_frequency_hz(_ settings: Settings, _ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbital_frequency_hz_with(settings.pointer, mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_orbital_frequency_hz(_ settings: Settings, _ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_orbital_frequency_hz(settings, Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_orbital_frequency_hz_u(_ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbital_frequency_hz_u(nil, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_orbital_frequency_hz_u(_ settings: Settings, _ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_orbital_frequency_hz_u(settings.pointer, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_orbital_frequency_hz_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_orbital_frequency_hz_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// c^3 / (2 pi G M) / (r^(3/2) + a). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_orbital_frequency_hz_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_orbital_frequency_hz_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2.
    public static func kerr_photon_orbit_radius_rg(_ spin: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_photon_orbit_radius_rg(spin, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_photon_orbit_radius_rg(_ spin: Float) throws -> Float {
        let result: Double = try kerr_photon_orbit_radius_rg(Double(spin))
        return Float(result)
    }

    /// 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With a standard deviation.
    public static func kerr_photon_orbit_radius_rg_u(_ spin: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_photon_orbit_radius_rg_u(Support.measured(spin), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// 2 (1 + cos((2/3) arccos(-a))). Units: spin has no unit; result in G M / c^2. With a matrix of correlation.
    public static func kerr_photon_orbit_radius_rg_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_photon_orbit_radius_rg_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_radial_epicyclic_frequency_hz(_ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_radial_epicyclic_frequency_hz(mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_radial_epicyclic_frequency_hz(_ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_radial_epicyclic_frequency_hz(Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_radial_epicyclic_frequency_hz(_ settings: Settings, _ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_radial_epicyclic_frequency_hz_with(settings.pointer, mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_radial_epicyclic_frequency_hz(_ settings: Settings, _ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_radial_epicyclic_frequency_hz(settings, Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_radial_epicyclic_frequency_hz_u(_ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(nil, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_radial_epicyclic_frequency_hz_u(_ settings: Settings, _ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_radial_epicyclic_frequency_hz_u(settings.pointer, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_radial_epicyclic_frequency_hz_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// orbital_frequency_hz * sqrt(1 - 6/r + 8a r^(-3/2) - 3a^2/r^2); 0 at the ISCO. Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_radial_epicyclic_frequency_hz_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_radial_epicyclic_frequency_hz_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin.
    public static func kerr_spin_from_isco_efficiency(_ efficiency: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_spin_from_isco_efficiency(efficiency, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_spin_from_isco_efficiency(_ efficiency: Float) throws -> Float {
        let result: Double = try kerr_spin_from_isco_efficiency(Double(efficiency))
        return Float(result)
    }

    /// r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With a standard deviation.
    public static func kerr_spin_from_isco_efficiency_u(_ efficiency: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_spin_from_isco_efficiency_u(Support.measured(efficiency), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r = 2 / (3 eta (2 - eta)); a = (sqrt(r)/3)(4 - sqrt(3r - 2)); closed form, no root search. Units: efficiency has no unit; result is the spin. With a matrix of correlation.
    public static func kerr_spin_from_isco_efficiency_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_spin_from_isco_efficiency_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_vertical_epicyclic_frequency_hz(_ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_vertical_epicyclic_frequency_hz(mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_vertical_epicyclic_frequency_hz(_ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_vertical_epicyclic_frequency_hz(Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz.
    public static func kerr_vertical_epicyclic_frequency_hz(_ settings: Settings, _ mass_msun: Double, _ spin: Double, _ radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_vertical_epicyclic_frequency_hz_with(settings.pointer, mass_msun, spin, radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func kerr_vertical_epicyclic_frequency_hz(_ settings: Settings, _ mass_msun: Float, _ spin: Float, _ radius_rg: Float) throws -> Float {
        let result: Double = try kerr_vertical_epicyclic_frequency_hz(settings, Double(mass_msun), Double(spin), Double(radius_rg))
        return Float(result)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_vertical_epicyclic_frequency_hz_u(_ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(nil, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a standard deviation.
    public static func kerr_vertical_epicyclic_frequency_hz_u(_ settings: Settings, _ mass_msun: Measured, _ spin: Measured, _ radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_kerr_vertical_epicyclic_frequency_hz_u(settings.pointer, Support.measured(mass_msun), Support.measured(spin), Support.measured(radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_vertical_epicyclic_frequency_hz_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// orbital_frequency_hz * sqrt(1 - 4a r^(-3/2) + 3a^2/r^2). Units: mass in solar masses; radius in G M / c^2; result in hertz. With a matrix of correlation.
    public static func kerr_vertical_epicyclic_frequency_hz_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_kerr_vertical_epicyclic_frequency_hz_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
