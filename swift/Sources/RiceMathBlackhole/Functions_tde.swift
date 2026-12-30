// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module tde
    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
    public static func tde_debris_energy_spread(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_debris_energy_spread(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_debris_energy_spread(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_debris_energy_spread(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg.
    public static func tde_debris_energy_spread(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_debris_energy_spread_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_debris_energy_spread(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_debris_energy_spread(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a standard deviation.
    public static func tde_debris_energy_spread_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_debris_energy_spread_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a standard deviation.
    public static func tde_debris_energy_spread_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_debris_energy_spread_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a matrix of correlation.
    public static func tde_debris_energy_spread_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_debris_energy_spread_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// d_eps = k G M R / r_t^2. Units: as tidal_radius; result in J/kg. With a matrix of correlation.
    public static func tde_debris_energy_spread_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_debris_energy_spread_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
    public static func tde_fallback_rate_msun_yr(_ time_yr: Double, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_rate_msun_yr(time_yr, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_fallback_rate_msun_yr(_ time_yr: Float, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_fallback_rate_msun_yr(Double(time_yr), Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year.
    public static func tde_fallback_rate_msun_yr(_ settings: Settings, _ time_yr: Double, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_rate_msun_yr_with(settings.pointer, time_yr, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_fallback_rate_msun_yr(_ settings: Settings, _ time_yr: Float, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_fallback_rate_msun_yr(settings, Double(time_yr), Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a standard deviation.
    public static func tde_fallback_rate_msun_yr_u(_ time_yr: Measured, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_rate_msun_yr_u(nil, Support.measured(time_yr), Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a standard deviation.
    public static func tde_fallback_rate_msun_yr_u(_ settings: Settings, _ time_yr: Measured, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_rate_msun_yr_u(settings.pointer, Support.measured(time_yr), Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a matrix of correlation.
    public static func tde_fallback_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_fallback_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// h(t) = peak (t / t_fb)^(-n) for t >= t_fb, else 0. Units: time in years, star arguments as tidal_radius; result in solar masses for each year. With a matrix of correlation.
    public static func tde_fallback_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_fallback_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
    public static func tde_fallback_time_yr(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_time_yr(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_fallback_time_yr(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_fallback_time_yr(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years.
    public static func tde_fallback_time_yr(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_time_yr_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_fallback_time_yr(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_fallback_time_yr(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a standard deviation.
    public static func tde_fallback_time_yr_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_time_yr_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a standard deviation.
    public static func tde_fallback_time_yr_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_fallback_time_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a matrix of correlation.
    public static func tde_fallback_time_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_fallback_time_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t_fb = 2 pi G M / (2 d_eps)^(3/2). Units: as tidal_radius; result in Julian years. With a matrix of correlation.
    public static func tde_fallback_time_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_fallback_time_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
    public static func tde_hills_mass_msun(_ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_hills_mass_msun(star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_hills_mass_msun(_ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_hills_mass_msun(Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses.
    public static func tde_hills_mass_msun(_ settings: Settings, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_hills_mass_msun_with(settings.pointer, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_hills_mass_msun(_ settings: Settings, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_hills_mass_msun(settings, Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a standard deviation.
    public static func tde_hills_mass_msun_u(_ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_hills_mass_msun_u(nil, Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a standard deviation.
    public static func tde_hills_mass_msun_u(_ settings: Settings, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_hills_mass_msun_u(settings.pointer, Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a matrix of correlation.
    public static func tde_hills_mass_msun_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_hills_mass_msun_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// G M_H = eta (R c^2 / x)^(3/2) / sqrt(G m). Units: star mass in solar masses, radius in solar radii; result in solar masses. With a matrix of correlation.
    public static func tde_hills_mass_msun_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_hills_mass_msun_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
    public static func tde_peak_fallback_eddington_ratio(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_eddington_ratio(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_peak_fallback_eddington_ratio(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_peak_fallback_eddington_ratio(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit.
    public static func tde_peak_fallback_eddington_ratio(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_eddington_ratio_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_peak_fallback_eddington_ratio(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_peak_fallback_eddington_ratio(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a standard deviation.
    public static func tde_peak_fallback_eddington_ratio_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_eddington_ratio_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a standard deviation.
    public static func tde_peak_fallback_eddington_ratio_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_eddington_ratio_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a matrix of correlation.
    public static func tde_peak_fallback_eddington_ratio_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_peak_fallback_eddington_ratio_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// peak / (L_Edd / (q c^2)), L_Edd = 4 pi G M m_p c mu_e / sigma_T. Units: as tidal_radius; result has no unit. With a matrix of correlation.
    public static func tde_peak_fallback_eddington_ratio_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_peak_fallback_eddington_ratio_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
    public static func tde_peak_fallback_rate_msun_yr(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_rate_msun_yr(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_peak_fallback_rate_msun_yr(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_peak_fallback_rate_msun_yr(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year.
    public static func tde_peak_fallback_rate_msun_yr(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_rate_msun_yr_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_peak_fallback_rate_msun_yr(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_peak_fallback_rate_msun_yr(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a standard deviation.
    public static func tde_peak_fallback_rate_msun_yr_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_rate_msun_yr_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a standard deviation.
    public static func tde_peak_fallback_rate_msun_yr_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_peak_fallback_rate_msun_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a matrix of correlation.
    public static func tde_peak_fallback_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// (n - 1) w m / t_fb. Units: as tidal_radius; result in solar masses for each year. With a matrix of correlation.
    public static func tde_peak_fallback_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_peak_fallback_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
    public static func tde_penetration_factor(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double, _ pericentre_radius: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_penetration_factor(mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_penetration_factor(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float, _ pericentre_radius: Float) throws -> Float {
        let result: Double = try tde_penetration_factor(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun), Double(pericentre_radius))
        return Float(result)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit.
    public static func tde_penetration_factor(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double, _ pericentre_radius: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_penetration_factor_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, pericentre_radius, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_penetration_factor(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float, _ pericentre_radius: Float) throws -> Float {
        let result: Double = try tde_penetration_factor(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun), Double(pericentre_radius))
        return Float(result)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a standard deviation.
    public static func tde_penetration_factor_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured, _ pericentre_radius: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_penetration_factor_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), Support.measured(pericentre_radius), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a standard deviation.
    public static func tde_penetration_factor_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured, _ pericentre_radius: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_penetration_factor_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), Support.measured(pericentre_radius), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a matrix of correlation.
    public static func tde_penetration_factor_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_penetration_factor_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// beta = r_t / r_p. Units: star arguments as tidal_radius; pericentre_radius in metres; result has no unit. With a matrix of correlation.
    public static func tde_penetration_factor_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_penetration_factor_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
    public static func tde_super_eddington_end_time_yr(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_super_eddington_end_time_yr(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_super_eddington_end_time_yr(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_super_eddington_end_time_yr(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years.
    public static func tde_super_eddington_end_time_yr(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_super_eddington_end_time_yr_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_super_eddington_end_time_yr(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_super_eddington_end_time_yr(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a standard deviation.
    public static func tde_super_eddington_end_time_yr_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_super_eddington_end_time_yr_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a standard deviation.
    public static func tde_super_eddington_end_time_yr_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_super_eddington_end_time_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a matrix of correlation.
    public static func tde_super_eddington_end_time_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_super_eddington_end_time_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t_edd = t_fb ratio^(1/n). Units: as tidal_radius; result in years. With a matrix of correlation.
    public static func tde_super_eddington_end_time_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_super_eddington_end_time_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
    public static func tde_tidal_radius(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_tidal_radius(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_tidal_radius(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres.
    public static func tde_tidal_radius(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_tidal_radius(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_tidal_radius(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a standard deviation.
    public static func tde_tidal_radius_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a standard deviation.
    public static func tde_tidal_radius_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a matrix of correlation.
    public static func tde_tidal_radius_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_tidal_radius_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r_t = R (eta^2 M / m)^(1/3). Units: masses in solar masses, radius in solar radii; result in metres. With a matrix of correlation.
    public static func tde_tidal_radius_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_tidal_radius_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
    public static func tde_tidal_radius_rg(_ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_rg(mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_tidal_radius_rg(_ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_tidal_radius_rg(Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit.
    public static func tde_tidal_radius_rg(_ settings: Settings, _ mass_msun: Double, _ star_mass_msun: Double, _ star_radius_rsun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_rg_with(settings.pointer, mass_msun, star_mass_msun, star_radius_rsun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func tde_tidal_radius_rg(_ settings: Settings, _ mass_msun: Float, _ star_mass_msun: Float, _ star_radius_rsun: Float) throws -> Float {
        let result: Double = try tde_tidal_radius_rg(settings, Double(mass_msun), Double(star_mass_msun), Double(star_radius_rsun))
        return Float(result)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a standard deviation.
    public static func tde_tidal_radius_rg_u(_ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_rg_u(nil, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a standard deviation.
    public static func tde_tidal_radius_rg_u(_ settings: Settings, _ mass_msun: Measured, _ star_mass_msun: Measured, _ star_radius_rsun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_tde_tidal_radius_rg_u(settings.pointer, Support.measured(mass_msun), Support.measured(star_mass_msun), Support.measured(star_radius_rsun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a matrix of correlation.
    public static func tde_tidal_radius_rg_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_tidal_radius_rg_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// r_t c^2 / (G M). Units: as tidal_radius; result has no unit. With a matrix of correlation.
    public static func tde_tidal_radius_rg_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_tde_tidal_radius_rg_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
