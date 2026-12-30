// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module orbit
    /// E - e sin E = m. Units: radians.
    public static func orbit_eccentric_anomaly_rad(_ mean_anomaly_rad: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_eccentric_anomaly_rad(mean_anomaly_rad, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_eccentric_anomaly_rad(_ mean_anomaly_rad: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try orbit_eccentric_anomaly_rad(Double(mean_anomaly_rad), Double(eccentricity))
        return Float(result)
    }

    /// E - e sin E = m. Units: radians. With a standard deviation.
    public static func orbit_eccentric_anomaly_rad_u(_ mean_anomaly_rad: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_eccentric_anomaly_rad_u(Support.measured(mean_anomaly_rad), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// E - e sin E = m. Units: radians. With a matrix of correlation.
    public static func orbit_eccentric_anomaly_rad_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_eccentric_anomaly_rad_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
    public static func orbit_orbital_period_yr(_ mass_msun: Double, _ semi_major_axis_au: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_orbital_period_yr(mass_msun, semi_major_axis_au, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_orbital_period_yr(_ mass_msun: Float, _ semi_major_axis_au: Float) throws -> Float {
        let result: Double = try orbit_orbital_period_yr(Double(mass_msun), Double(semi_major_axis_au))
        return Float(result)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years.
    public static func orbit_orbital_period_yr(_ settings: Settings, _ mass_msun: Double, _ semi_major_axis_au: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_orbital_period_yr_with(settings.pointer, mass_msun, semi_major_axis_au, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_orbital_period_yr(_ settings: Settings, _ mass_msun: Float, _ semi_major_axis_au: Float) throws -> Float {
        let result: Double = try orbit_orbital_period_yr(settings, Double(mass_msun), Double(semi_major_axis_au))
        return Float(result)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a standard deviation.
    public static func orbit_orbital_period_yr_u(_ mass_msun: Measured, _ semi_major_axis_au: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_orbital_period_yr_u(nil, Support.measured(mass_msun), Support.measured(semi_major_axis_au), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a standard deviation.
    public static func orbit_orbital_period_yr_u(_ settings: Settings, _ mass_msun: Measured, _ semi_major_axis_au: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_orbital_period_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(semi_major_axis_au), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a matrix of correlation.
    public static func orbit_orbital_period_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_orbital_period_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// P = 2 pi sqrt(a^3 / (G M)). Units: mass in solar masses, a in au; result in Julian years. With a matrix of correlation.
    public static func orbit_orbital_period_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_orbital_period_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
    public static func orbit_radial_velocity_km_s(_ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_radial_velocity_km_s(mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_radial_velocity_km_s(_ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_radial_velocity_km_s(Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer.
    public static func orbit_radial_velocity_km_s(_ settings: Settings, _ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_radial_velocity_km_s_with(settings.pointer, mass_msun, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_radial_velocity_km_s(_ settings: Settings, _ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_radial_velocity_km_s(settings, Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a standard deviation.
    public static func orbit_radial_velocity_km_s_u(_ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_radial_velocity_km_s_u(nil, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a standard deviation.
    public static func orbit_radial_velocity_km_s_u(_ settings: Settings, _ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_radial_velocity_km_s_u(settings.pointer, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a matrix of correlation.
    public static func orbit_radial_velocity_km_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_radial_velocity_km_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// dz/dt = K (cos(w + f) + e cos w), K = sin i sqrt(G M / (a (1 - e^2))). Units: mass in solar masses, a in au, angles in radians; result in km/s, positive away from the observer. With a matrix of correlation.
    public static func orbit_radial_velocity_km_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_radial_velocity_km_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
    public static func orbit_relativistic_redshift(_ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_relativistic_redshift(mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_relativistic_redshift(_ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_relativistic_redshift(Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension.
    public static func orbit_relativistic_redshift(_ settings: Settings, _ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_relativistic_redshift_with(settings.pointer, mass_msun, semi_major_axis_au, eccentricity, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_relativistic_redshift(_ settings: Settings, _ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_relativistic_redshift(settings, Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a standard deviation.
    public static func orbit_relativistic_redshift_u(_ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_relativistic_redshift_u(nil, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a standard deviation.
    public static func orbit_relativistic_redshift_u(_ settings: Settings, _ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_relativistic_redshift_u(settings.pointer, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a matrix of correlation.
    public static func orbit_relativistic_redshift_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_relativistic_redshift_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// z = G M / (r c^2) + v^2 / (2 c^2) = (G M / c^2) (2/r - 1/(2a)). Units: mass in solar masses, a in au; result has no dimension. With a matrix of correlation.
    public static func orbit_relativistic_redshift_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_relativistic_redshift_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
    public static func orbit_roemer_delay_s(_ semi_major_axis_au: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_roemer_delay_s(semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_roemer_delay_s(_ semi_major_axis_au: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_roemer_delay_s(Double(semi_major_axis_au), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds.
    public static func orbit_roemer_delay_s(_ settings: Settings, _ semi_major_axis_au: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_roemer_delay_s_with(settings.pointer, semi_major_axis_au, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_roemer_delay_s(_ settings: Settings, _ semi_major_axis_au: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_roemer_delay_s(settings, Double(semi_major_axis_au), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a standard deviation.
    public static func orbit_roemer_delay_s_u(_ semi_major_axis_au: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_roemer_delay_s_u(nil, Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a standard deviation.
    public static func orbit_roemer_delay_s_u(_ settings: Settings, _ semi_major_axis_au: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_roemer_delay_s_u(settings.pointer, Support.measured(semi_major_axis_au), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a matrix of correlation.
    public static func orbit_roemer_delay_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_roemer_delay_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// delay = z / c, z = r sin i sin(w + f). Units: a in au, angles in radians; result in seconds. With a matrix of correlation.
    public static func orbit_roemer_delay_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_roemer_delay_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
    public static func orbit_schwarzschild_precession_rad(_ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_schwarzschild_precession_rad(mass_msun, semi_major_axis_au, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_schwarzschild_precession_rad(_ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try orbit_schwarzschild_precession_rad(Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity))
        return Float(result)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians.
    public static func orbit_schwarzschild_precession_rad(_ settings: Settings, _ mass_msun: Double, _ semi_major_axis_au: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_schwarzschild_precession_rad_with(settings.pointer, mass_msun, semi_major_axis_au, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_schwarzschild_precession_rad(_ settings: Settings, _ mass_msun: Float, _ semi_major_axis_au: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try orbit_schwarzschild_precession_rad(settings, Double(mass_msun), Double(semi_major_axis_au), Double(eccentricity))
        return Float(result)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a standard deviation.
    public static func orbit_schwarzschild_precession_rad_u(_ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_schwarzschild_precession_rad_u(nil, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a standard deviation.
    public static func orbit_schwarzschild_precession_rad_u(_ settings: Settings, _ mass_msun: Measured, _ semi_major_axis_au: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_schwarzschild_precession_rad_u(settings.pointer, Support.measured(mass_msun), Support.measured(semi_major_axis_au), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a matrix of correlation.
    public static func orbit_schwarzschild_precession_rad_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_schwarzschild_precession_rad_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// d(w) = 6 pi G M / (c^2 a (1 - e^2)) per orbit. Units: mass in solar masses, a in au; result in radians. With a matrix of correlation.
    public static func orbit_schwarzschild_precession_rad_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_schwarzschild_precession_rad_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
    public static func orbit_shapiro_delay_s(_ mass_msun: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_shapiro_delay_s(mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_shapiro_delay_s(_ mass_msun: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_shapiro_delay_s(Double(mass_msun), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds.
    public static func orbit_shapiro_delay_s(_ settings: Settings, _ mass_msun: Double, _ eccentricity: Double, _ inclination_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_shapiro_delay_s_with(settings.pointer, mass_msun, eccentricity, inclination_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_shapiro_delay_s(_ settings: Settings, _ mass_msun: Float, _ eccentricity: Float, _ inclination_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_shapiro_delay_s(settings, Double(mass_msun), Double(eccentricity), Double(inclination_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a standard deviation.
    public static func orbit_shapiro_delay_s_u(_ mass_msun: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_shapiro_delay_s_u(nil, Support.measured(mass_msun), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a standard deviation.
    public static func orbit_shapiro_delay_s_u(_ settings: Settings, _ mass_msun: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_shapiro_delay_s_u(settings.pointer, Support.measured(mass_msun), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a matrix of correlation.
    public static func orbit_shapiro_delay_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_shapiro_delay_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// delay = -(2 G M / c^3) ln((r - z) / a) = -(2 G M / c^3) ln(1 - e cos E - sin i (sqrt(1 - e^2) sin E cos w + (cos E - e) sin w)). Units: mass in solar masses, angles in radians; result in seconds. With a matrix of correlation.
    public static func orbit_shapiro_delay_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_shapiro_delay_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians.
    public static func orbit_sky_offset_east_arcsec(_ semi_major_axis_arcsec: Double, _ eccentricity: Double, _ inclination_rad: Double, _ node_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_sky_offset_east_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_sky_offset_east_arcsec(_ semi_major_axis_arcsec: Float, _ eccentricity: Float, _ inclination_rad: Float, _ node_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_sky_offset_east_arcsec(Double(semi_major_axis_arcsec), Double(eccentricity), Double(inclination_rad), Double(node_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With a standard deviation.
    public static func orbit_sky_offset_east_arcsec_u(_ semi_major_axis_arcsec: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ node_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_sky_offset_east_arcsec_u(Support.measured(semi_major_axis_arcsec), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(node_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// east = r (sin(node) cos u + cos(node) sin u cos i), u = w + f. Units: a and result in arcseconds, angles in radians. With a matrix of correlation.
    public static func orbit_sky_offset_east_arcsec_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_sky_offset_east_arcsec_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians.
    public static func orbit_sky_offset_north_arcsec(_ semi_major_axis_arcsec: Double, _ eccentricity: Double, _ inclination_rad: Double, _ node_rad: Double, _ pericentre_rad: Double, _ eccentric_anomaly_rad: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_sky_offset_north_arcsec(semi_major_axis_arcsec, eccentricity, inclination_rad, node_rad, pericentre_rad, eccentric_anomaly_rad, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_sky_offset_north_arcsec(_ semi_major_axis_arcsec: Float, _ eccentricity: Float, _ inclination_rad: Float, _ node_rad: Float, _ pericentre_rad: Float, _ eccentric_anomaly_rad: Float) throws -> Float {
        let result: Double = try orbit_sky_offset_north_arcsec(Double(semi_major_axis_arcsec), Double(eccentricity), Double(inclination_rad), Double(node_rad), Double(pericentre_rad), Double(eccentric_anomaly_rad))
        return Float(result)
    }

    /// north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With a standard deviation.
    public static func orbit_sky_offset_north_arcsec_u(_ semi_major_axis_arcsec: Measured, _ eccentricity: Measured, _ inclination_rad: Measured, _ node_rad: Measured, _ pericentre_rad: Measured, _ eccentric_anomaly_rad: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_sky_offset_north_arcsec_u(Support.measured(semi_major_axis_arcsec), Support.measured(eccentricity), Support.measured(inclination_rad), Support.measured(node_rad), Support.measured(pericentre_rad), Support.measured(eccentric_anomaly_rad), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// north = r (cos(node) cos u - sin(node) sin u cos i), u = w + f, r = a (1 - e cos E). Units: a and result in arcseconds, angles in radians. With a matrix of correlation.
    public static func orbit_sky_offset_north_arcsec_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 6)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 6)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_sky_offset_north_arcsec_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians.
    public static func orbit_true_anomaly_rad(_ eccentric_anomaly_rad: Double, _ eccentricity: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_true_anomaly_rad(eccentric_anomaly_rad, eccentricity, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func orbit_true_anomaly_rad(_ eccentric_anomaly_rad: Float, _ eccentricity: Float) throws -> Float {
        let result: Double = try orbit_true_anomaly_rad(Double(eccentric_anomaly_rad), Double(eccentricity))
        return Float(result)
    }

    /// f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With a standard deviation.
    public static func orbit_true_anomaly_rad_u(_ eccentric_anomaly_rad: Measured, _ eccentricity: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_orbit_true_anomaly_rad_u(Support.measured(eccentric_anomaly_rad), Support.measured(eccentricity), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// f = E + 2 atan(b sin E / (1 - b cos E)), b = e / (1 + sqrt(1 - e^2)). Units: radians. With a matrix of correlation.
    public static func orbit_true_anomaly_rad_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_orbit_true_anomaly_rad_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
