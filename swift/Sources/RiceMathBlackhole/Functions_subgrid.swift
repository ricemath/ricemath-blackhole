// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module subgrid
    /// (1 - eps_r) Mdot. Units: solar masses for each year.
    public static func subgrid_black_hole_growth_rate_msun_yr(_ accretion_rate_msun_yr: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_black_hole_growth_rate_msun_yr(accretion_rate_msun_yr, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_black_hole_growth_rate_msun_yr(_ accretion_rate_msun_yr: Float) throws -> Float {
        let result: Double = try subgrid_black_hole_growth_rate_msun_yr(Double(accretion_rate_msun_yr))
        return Float(result)
    }

    /// (1 - eps_r) Mdot. Units: solar masses for each year.
    public static func subgrid_black_hole_growth_rate_msun_yr(_ settings: Settings, _ accretion_rate_msun_yr: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_with(settings.pointer, accretion_rate_msun_yr, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_black_hole_growth_rate_msun_yr(_ settings: Settings, _ accretion_rate_msun_yr: Float) throws -> Float {
        let result: Double = try subgrid_black_hole_growth_rate_msun_yr(settings, Double(accretion_rate_msun_yr))
        return Float(result)
    }

    /// (1 - eps_r) Mdot. Units: solar masses for each year. With a standard deviation.
    public static func subgrid_black_hole_growth_rate_msun_yr_u(_ accretion_rate_msun_yr: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(nil, Support.measured(accretion_rate_msun_yr), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// (1 - eps_r) Mdot. Units: solar masses for each year. With a standard deviation.
    public static func subgrid_black_hole_growth_rate_msun_yr_u(_ settings: Settings, _ accretion_rate_msun_yr: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_u(settings.pointer, Support.measured(accretion_rate_msun_yr), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// (1 - eps_r) Mdot. Units: solar masses for each year. With a matrix of correlation.
    public static func subgrid_black_hole_growth_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// (1 - eps_r) Mdot. Units: solar masses for each year. With a matrix of correlation.
    public static func subgrid_black_hole_growth_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_black_hole_growth_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    public static func subgrid_capped_bondi_rate_msun_yr(_ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ relative_speed: Double, _ boost_factor: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_capped_bondi_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, boost_factor, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_capped_bondi_rate_msun_yr(_ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ relative_speed: Float, _ boost_factor: Float) throws -> Float {
        let result: Double = try subgrid_capped_bondi_rate_msun_yr(Double(mass_msun), Double(density), Double(sound_speed), Double(relative_speed), Double(boost_factor))
        return Float(result)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    public static func subgrid_capped_bondi_rate_msun_yr(_ settings: Settings, _ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ relative_speed: Double, _ boost_factor: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_capped_bondi_rate_msun_yr_with(settings.pointer, mass_msun, density, sound_speed, relative_speed, boost_factor, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_capped_bondi_rate_msun_yr(_ settings: Settings, _ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ relative_speed: Float, _ boost_factor: Float) throws -> Float {
        let result: Double = try subgrid_capped_bondi_rate_msun_yr(settings, Double(mass_msun), Double(density), Double(sound_speed), Double(relative_speed), Double(boost_factor))
        return Float(result)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a standard deviation.
    public static func subgrid_capped_bondi_rate_msun_yr_u(_ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ relative_speed: Measured, _ boost_factor: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(nil, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(relative_speed), Support.measured(boost_factor), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a standard deviation.
    public static func subgrid_capped_bondi_rate_msun_yr_u(_ settings: Settings, _ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ relative_speed: Measured, _ boost_factor: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_capped_bondi_rate_msun_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(relative_speed), Support.measured(boost_factor), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func subgrid_capped_bondi_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// min(boost_factor * Bondi-Hoyle-Lyttleton rate, Eddington accretion rate). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func subgrid_capped_bondi_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 5)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 5)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_capped_bondi_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
    public static func subgrid_density_boost_factor(_ hydrogen_density_cm3: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_density_boost_factor(hydrogen_density_cm3, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_density_boost_factor(_ hydrogen_density_cm3: Float) throws -> Float {
        let result: Double = try subgrid_density_boost_factor(Double(hydrogen_density_cm3))
        return Float(result)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result.
    public static func subgrid_density_boost_factor(_ settings: Settings, _ hydrogen_density_cm3: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_density_boost_factor_with(settings.pointer, hydrogen_density_cm3, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_density_boost_factor(_ settings: Settings, _ hydrogen_density_cm3: Float) throws -> Float {
        let result: Double = try subgrid_density_boost_factor(settings, Double(hydrogen_density_cm3))
        return Float(result)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a standard deviation.
    public static func subgrid_density_boost_factor_u(_ hydrogen_density_cm3: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_density_boost_factor_u(nil, Support.measured(hydrogen_density_cm3), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a standard deviation.
    public static func subgrid_density_boost_factor_u(_ settings: Settings, _ hydrogen_density_cm3: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_density_boost_factor_u(settings.pointer, Support.measured(hydrogen_density_cm3), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a matrix of correlation.
    public static func subgrid_density_boost_factor_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_density_boost_factor_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// 1 for n <= n*, else (n / n*)^slope. Units: n in hydrogen atoms for each cm^3; no unit for the result. With a matrix of correlation.
    public static func subgrid_density_boost_factor_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_density_boost_factor_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result.
    public static func subgrid_rotation_limited_accretion_factor(_ sound_speed: Double, _ rotation_speed: Double, _ viscosity_parameter: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_rotation_limited_accretion_factor(sound_speed, rotation_speed, viscosity_parameter, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_rotation_limited_accretion_factor(_ sound_speed: Float, _ rotation_speed: Float, _ viscosity_parameter: Float) throws -> Float {
        let result: Double = try subgrid_rotation_limited_accretion_factor(Double(sound_speed), Double(rotation_speed), Double(viscosity_parameter))
        return Float(result)
    }

    /// min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With a standard deviation.
    public static func subgrid_rotation_limited_accretion_factor_u(_ sound_speed: Measured, _ rotation_speed: Measured, _ viscosity_parameter: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_rotation_limited_accretion_factor_u(Support.measured(sound_speed), Support.measured(rotation_speed), Support.measured(viscosity_parameter), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// min(1, (c_s / V_phi)^3 / C_visc). Units: speeds in one unit; no unit for the result. With a matrix of correlation.
    public static func subgrid_rotation_limited_accretion_factor_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_rotation_limited_accretion_factor_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
    public static func subgrid_thermal_feedback_power_erg_s(_ accretion_rate_msun_yr: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_thermal_feedback_power_erg_s(accretion_rate_msun_yr, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_thermal_feedback_power_erg_s(_ accretion_rate_msun_yr: Float) throws -> Float {
        let result: Double = try subgrid_thermal_feedback_power_erg_s(Double(accretion_rate_msun_yr))
        return Float(result)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s.
    public static func subgrid_thermal_feedback_power_erg_s(_ settings: Settings, _ accretion_rate_msun_yr: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_thermal_feedback_power_erg_s_with(settings.pointer, accretion_rate_msun_yr, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func subgrid_thermal_feedback_power_erg_s(_ settings: Settings, _ accretion_rate_msun_yr: Float) throws -> Float {
        let result: Double = try subgrid_thermal_feedback_power_erg_s(settings, Double(accretion_rate_msun_yr))
        return Float(result)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a standard deviation.
    public static func subgrid_thermal_feedback_power_erg_s_u(_ accretion_rate_msun_yr: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(nil, Support.measured(accretion_rate_msun_yr), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a standard deviation.
    public static func subgrid_thermal_feedback_power_erg_s_u(_ settings: Settings, _ accretion_rate_msun_yr: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_subgrid_thermal_feedback_power_erg_s_u(settings.pointer, Support.measured(accretion_rate_msun_yr), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a matrix of correlation.
    public static func subgrid_thermal_feedback_power_erg_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// eps_f eps_r Mdot c^2; Mdot is the rate at which gas flows to the hole, before the radiated part is taken off. Units: Mdot in solar masses for each year; result in erg/s. With a matrix of correlation.
    public static func subgrid_thermal_feedback_power_erg_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_subgrid_thermal_feedback_power_erg_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
