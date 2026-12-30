// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module accretion
    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
    public static func accretion_bondi_accretion_rate_msun_yr(_ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ adiabatic_index: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_accretion_rate_msun_yr(mass_msun, density, sound_speed, adiabatic_index, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_accretion_rate_msun_yr(_ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ adiabatic_index: Float) throws -> Float {
        let result: Double = try accretion_bondi_accretion_rate_msun_yr(Double(mass_msun), Double(density), Double(sound_speed), Double(adiabatic_index))
        return Float(result)
    }

    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year.
    public static func accretion_bondi_accretion_rate_msun_yr(_ settings: Settings, _ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ adiabatic_index: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_accretion_rate_msun_yr_with(settings.pointer, mass_msun, density, sound_speed, adiabatic_index, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_accretion_rate_msun_yr(_ settings: Settings, _ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ adiabatic_index: Float) throws -> Float {
        let result: Double = try accretion_bondi_accretion_rate_msun_yr(settings, Double(mass_msun), Double(density), Double(sound_speed), Double(adiabatic_index))
        return Float(result)
    }

    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a standard deviation.
    public static func accretion_bondi_accretion_rate_msun_yr_u(_ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ adiabatic_index: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(nil, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(adiabatic_index), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a standard deviation.
    public static func accretion_bondi_accretion_rate_msun_yr_u(_ settings: Settings, _ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ adiabatic_index: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_accretion_rate_msun_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(adiabatic_index), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_bondi_accretion_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Mdot = 4 pi lambda (G M)^2 rho / c_s^3. Units: mass in solar masses; density in kg/m^3; sound speed in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_bondi_accretion_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_accretion_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit.
    public static func accretion_bondi_eigenvalue(_ adiabatic_index: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_eigenvalue(adiabatic_index, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_eigenvalue(_ adiabatic_index: Float) throws -> Float {
        let result: Double = try accretion_bondi_eigenvalue(Double(adiabatic_index))
        return Float(result)
    }

    /// ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With a standard deviation.
    public static func accretion_bondi_eigenvalue_u(_ adiabatic_index: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_eigenvalue_u(Support.measured(adiabatic_index), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// ln(lambda) = -2 ln 2 - (2 - 3 d) ln(1 - 3 d / 2) / (2 d), d = gamma - 1; series near d = 0. Units: no unit. With a matrix of correlation.
    public static func accretion_bondi_eigenvalue_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_eigenvalue_propagate(p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr(_ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ relative_speed: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr(mass_msun, density, sound_speed, relative_speed, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr(_ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ relative_speed: Float) throws -> Float {
        let result: Double = try accretion_bondi_hoyle_lyttleton_rate_msun_yr(Double(mass_msun), Double(density), Double(sound_speed), Double(relative_speed))
        return Float(result)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr(_ settings: Settings, _ mass_msun: Double, _ density: Double, _ sound_speed: Double, _ relative_speed: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_with(settings.pointer, mass_msun, density, sound_speed, relative_speed, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr(_ settings: Settings, _ mass_msun: Float, _ density: Float, _ sound_speed: Float, _ relative_speed: Float) throws -> Float {
        let result: Double = try accretion_bondi_hoyle_lyttleton_rate_msun_yr(settings, Double(mass_msun), Double(density), Double(sound_speed), Double(relative_speed))
        return Float(result)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a standard deviation.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(_ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ relative_speed: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(nil, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(relative_speed), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a standard deviation.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(_ settings: Settings, _ mass_msun: Measured, _ density: Measured, _ sound_speed: Measured, _ relative_speed: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(density), Support.measured(sound_speed), Support.measured(relative_speed), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Mdot = f pi (G M)^2 rho / (c_s^2 + v^2)^(3/2). Units: mass in solar masses; density in kg/m^3; speeds in m/s; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_hoyle_lyttleton_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
    public static func accretion_bondi_radius(_ mass_msun: Double, _ sound_speed: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_radius(mass_msun, sound_speed, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_radius(_ mass_msun: Float, _ sound_speed: Float) throws -> Float {
        let result: Double = try accretion_bondi_radius(Double(mass_msun), Double(sound_speed))
        return Float(result)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres.
    public static func accretion_bondi_radius(_ settings: Settings, _ mass_msun: Double, _ sound_speed: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_radius_with(settings.pointer, mass_msun, sound_speed, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_bondi_radius(_ settings: Settings, _ mass_msun: Float, _ sound_speed: Float) throws -> Float {
        let result: Double = try accretion_bondi_radius(settings, Double(mass_msun), Double(sound_speed))
        return Float(result)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a standard deviation.
    public static func accretion_bondi_radius_u(_ mass_msun: Measured, _ sound_speed: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_radius_u(nil, Support.measured(mass_msun), Support.measured(sound_speed), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a standard deviation.
    public static func accretion_bondi_radius_u(_ settings: Settings, _ mass_msun: Measured, _ sound_speed: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_bondi_radius_u(settings.pointer, Support.measured(mass_msun), Support.measured(sound_speed), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a matrix of correlation.
    public static func accretion_bondi_radius_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_radius_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// R_B = f G M / c_s^2. Units: mass in solar masses; sound speed in m/s; result in metres. With a matrix of correlation.
    public static func accretion_bondi_radius_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_bondi_radius_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
    public static func accretion_disc_viscous_time_yr(_ mass_msun: Double, _ radius_rg: Double, _ viscosity_alpha: Double, _ aspect_ratio: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_disc_viscous_time_yr(mass_msun, radius_rg, viscosity_alpha, aspect_ratio, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_disc_viscous_time_yr(_ mass_msun: Float, _ radius_rg: Float, _ viscosity_alpha: Float, _ aspect_ratio: Float) throws -> Float {
        let result: Double = try accretion_disc_viscous_time_yr(Double(mass_msun), Double(radius_rg), Double(viscosity_alpha), Double(aspect_ratio))
        return Float(result)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years.
    public static func accretion_disc_viscous_time_yr(_ settings: Settings, _ mass_msun: Double, _ radius_rg: Double, _ viscosity_alpha: Double, _ aspect_ratio: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_disc_viscous_time_yr_with(settings.pointer, mass_msun, radius_rg, viscosity_alpha, aspect_ratio, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_disc_viscous_time_yr(_ settings: Settings, _ mass_msun: Float, _ radius_rg: Float, _ viscosity_alpha: Float, _ aspect_ratio: Float) throws -> Float {
        let result: Double = try accretion_disc_viscous_time_yr(settings, Double(mass_msun), Double(radius_rg), Double(viscosity_alpha), Double(aspect_ratio))
        return Float(result)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a standard deviation.
    public static func accretion_disc_viscous_time_yr_u(_ mass_msun: Measured, _ radius_rg: Measured, _ viscosity_alpha: Measured, _ aspect_ratio: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_disc_viscous_time_yr_u(nil, Support.measured(mass_msun), Support.measured(radius_rg), Support.measured(viscosity_alpha), Support.measured(aspect_ratio), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a standard deviation.
    public static func accretion_disc_viscous_time_yr_u(_ settings: Settings, _ mass_msun: Measured, _ radius_rg: Measured, _ viscosity_alpha: Measured, _ aspect_ratio: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_disc_viscous_time_yr_u(settings.pointer, Support.measured(mass_msun), Support.measured(radius_rg), Support.measured(viscosity_alpha), Support.measured(aspect_ratio), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a matrix of correlation.
    public static func accretion_disc_viscous_time_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_disc_viscous_time_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// t = R^2 / nu = 1 / (alpha (H/R)^2 Omega), Omega = sqrt(G M / R^3). Units: mass in solar masses; radius in G M / c^2; result in Julian years. With a matrix of correlation.
    public static func accretion_disc_viscous_time_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_disc_viscous_time_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
    public static func accretion_eddington_accretion_rate_msun_yr(_ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_accretion_rate_msun_yr(mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_eddington_accretion_rate_msun_yr(_ mass_msun: Float) throws -> Float {
        let result: Double = try accretion_eddington_accretion_rate_msun_yr(Double(mass_msun))
        return Float(result)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year.
    public static func accretion_eddington_accretion_rate_msun_yr(_ settings: Settings, _ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_accretion_rate_msun_yr_with(settings.pointer, mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_eddington_accretion_rate_msun_yr(_ settings: Settings, _ mass_msun: Float) throws -> Float {
        let result: Double = try accretion_eddington_accretion_rate_msun_yr(settings, Double(mass_msun))
        return Float(result)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a standard deviation.
    public static func accretion_eddington_accretion_rate_msun_yr_u(_ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(nil, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a standard deviation.
    public static func accretion_eddington_accretion_rate_msun_yr_u(_ settings: Settings, _ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_accretion_rate_msun_yr_u(settings.pointer, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_eddington_accretion_rate_msun_yr_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Mdot = L_Edd / (eta c^2), in solar masses for each Julian year. Units: mass in solar masses; result in solar masses for each year. With a matrix of correlation.
    public static func accretion_eddington_accretion_rate_msun_yr_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_eddington_accretion_rate_msun_yr_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
    public static func accretion_eddington_luminosity_erg_s(_ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_luminosity_erg_s(mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_eddington_luminosity_erg_s(_ mass_msun: Float) throws -> Float {
        let result: Double = try accretion_eddington_luminosity_erg_s(Double(mass_msun))
        return Float(result)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s.
    public static func accretion_eddington_luminosity_erg_s(_ settings: Settings, _ mass_msun: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_luminosity_erg_s_with(settings.pointer, mass_msun, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_eddington_luminosity_erg_s(_ settings: Settings, _ mass_msun: Float) throws -> Float {
        let result: Double = try accretion_eddington_luminosity_erg_s(settings, Double(mass_msun))
        return Float(result)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a standard deviation.
    public static func accretion_eddington_luminosity_erg_s_u(_ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_luminosity_erg_s_u(nil, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a standard deviation.
    public static func accretion_eddington_luminosity_erg_s_u(_ settings: Settings, _ mass_msun: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_eddington_luminosity_erg_s_u(settings.pointer, Support.measured(mass_msun), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a matrix of correlation.
    public static func accretion_eddington_luminosity_erg_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_eddington_luminosity_erg_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// L = 4 pi G M m_p c mu_e / sigma_T, times 1e7 for erg/s. Units: mass in solar masses; result in erg/s. With a matrix of correlation.
    public static func accretion_eddington_luminosity_erg_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 1)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 1)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_eddington_luminosity_erg_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
    public static func accretion_thin_disc_flux(_ mass_msun: Double, _ accretion_rate_msun_yr: Double, _ radius_rg: Double, _ inner_radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_flux(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_thin_disc_flux(_ mass_msun: Float, _ accretion_rate_msun_yr: Float, _ radius_rg: Float, _ inner_radius_rg: Float) throws -> Float {
        let result: Double = try accretion_thin_disc_flux(Double(mass_msun), Double(accretion_rate_msun_yr), Double(radius_rg), Double(inner_radius_rg))
        return Float(result)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2.
    public static func accretion_thin_disc_flux(_ settings: Settings, _ mass_msun: Double, _ accretion_rate_msun_yr: Double, _ radius_rg: Double, _ inner_radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_flux_with(settings.pointer, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_thin_disc_flux(_ settings: Settings, _ mass_msun: Float, _ accretion_rate_msun_yr: Float, _ radius_rg: Float, _ inner_radius_rg: Float) throws -> Float {
        let result: Double = try accretion_thin_disc_flux(settings, Double(mass_msun), Double(accretion_rate_msun_yr), Double(radius_rg), Double(inner_radius_rg))
        return Float(result)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a standard deviation.
    public static func accretion_thin_disc_flux_u(_ mass_msun: Measured, _ accretion_rate_msun_yr: Measured, _ radius_rg: Measured, _ inner_radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_flux_u(nil, Support.measured(mass_msun), Support.measured(accretion_rate_msun_yr), Support.measured(radius_rg), Support.measured(inner_radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a standard deviation.
    public static func accretion_thin_disc_flux_u(_ settings: Settings, _ mass_msun: Measured, _ accretion_rate_msun_yr: Measured, _ radius_rg: Measured, _ inner_radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_flux_u(settings.pointer, Support.measured(mass_msun), Support.measured(accretion_rate_msun_yr), Support.measured(radius_rg), Support.measured(inner_radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a matrix of correlation.
    public static func accretion_thin_disc_flux_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_thin_disc_flux_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// F = 3 G M Mdot / (8 pi R^3) (1 - sqrt(r_in / r)), R = r G M / c^2. Units: mass in solar masses; rate in solar masses for each year; radii in G M / c^2; result in W/m^2. With a matrix of correlation.
    public static func accretion_thin_disc_flux_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_thin_disc_flux_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
    public static func accretion_thin_disc_temperature(_ mass_msun: Double, _ accretion_rate_msun_yr: Double, _ radius_rg: Double, _ inner_radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_temperature(mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_thin_disc_temperature(_ mass_msun: Float, _ accretion_rate_msun_yr: Float, _ radius_rg: Float, _ inner_radius_rg: Float) throws -> Float {
        let result: Double = try accretion_thin_disc_temperature(Double(mass_msun), Double(accretion_rate_msun_yr), Double(radius_rg), Double(inner_radius_rg))
        return Float(result)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K.
    public static func accretion_thin_disc_temperature(_ settings: Settings, _ mass_msun: Double, _ accretion_rate_msun_yr: Double, _ radius_rg: Double, _ inner_radius_rg: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_temperature_with(settings.pointer, mass_msun, accretion_rate_msun_yr, radius_rg, inner_radius_rg, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_thin_disc_temperature(_ settings: Settings, _ mass_msun: Float, _ accretion_rate_msun_yr: Float, _ radius_rg: Float, _ inner_radius_rg: Float) throws -> Float {
        let result: Double = try accretion_thin_disc_temperature(settings, Double(mass_msun), Double(accretion_rate_msun_yr), Double(radius_rg), Double(inner_radius_rg))
        return Float(result)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a standard deviation.
    public static func accretion_thin_disc_temperature_u(_ mass_msun: Measured, _ accretion_rate_msun_yr: Measured, _ radius_rg: Measured, _ inner_radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_temperature_u(nil, Support.measured(mass_msun), Support.measured(accretion_rate_msun_yr), Support.measured(radius_rg), Support.measured(inner_radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a standard deviation.
    public static func accretion_thin_disc_temperature_u(_ settings: Settings, _ mass_msun: Measured, _ accretion_rate_msun_yr: Measured, _ radius_rg: Measured, _ inner_radius_rg: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_thin_disc_temperature_u(settings.pointer, Support.measured(mass_msun), Support.measured(accretion_rate_msun_yr), Support.measured(radius_rg), Support.measured(inner_radius_rg), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a matrix of correlation.
    public static func accretion_thin_disc_temperature_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_thin_disc_temperature_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// T = (F / sigma_SB)^(1/4), no colour correction. Units: as thin_disc_flux; result in K. With a matrix of correlation.
    public static func accretion_thin_disc_temperature_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_thin_disc_temperature_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
    public static func accretion_toomre_q_gas(_ sound_speed: Double, _ epicyclic_frequency: Double, _ surface_density: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_toomre_q_gas(sound_speed, epicyclic_frequency, surface_density, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_toomre_q_gas(_ sound_speed: Float, _ epicyclic_frequency: Float, _ surface_density: Float) throws -> Float {
        let result: Double = try accretion_toomre_q_gas(Double(sound_speed), Double(epicyclic_frequency), Double(surface_density))
        return Float(result)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit.
    public static func accretion_toomre_q_gas(_ settings: Settings, _ sound_speed: Double, _ epicyclic_frequency: Double, _ surface_density: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_toomre_q_gas_with(settings.pointer, sound_speed, epicyclic_frequency, surface_density, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func accretion_toomre_q_gas(_ settings: Settings, _ sound_speed: Float, _ epicyclic_frequency: Float, _ surface_density: Float) throws -> Float {
        let result: Double = try accretion_toomre_q_gas(settings, Double(sound_speed), Double(epicyclic_frequency), Double(surface_density))
        return Float(result)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a standard deviation.
    public static func accretion_toomre_q_gas_u(_ sound_speed: Measured, _ epicyclic_frequency: Measured, _ surface_density: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_toomre_q_gas_u(nil, Support.measured(sound_speed), Support.measured(epicyclic_frequency), Support.measured(surface_density), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a standard deviation.
    public static func accretion_toomre_q_gas_u(_ settings: Settings, _ sound_speed: Measured, _ epicyclic_frequency: Measured, _ surface_density: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_accretion_toomre_q_gas_u(settings.pointer, Support.measured(sound_speed), Support.measured(epicyclic_frequency), Support.measured(surface_density), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a matrix of correlation.
    public static func accretion_toomre_q_gas_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_toomre_q_gas_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// Q = c_s kappa / (pi G Sigma). Units: sound speed in m/s; kappa in rad/s; Sigma in kg/m^2; no unit. With a matrix of correlation.
    public static func accretion_toomre_q_gas_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_accretion_toomre_q_gas_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
