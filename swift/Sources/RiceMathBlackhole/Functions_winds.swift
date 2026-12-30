// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole { // module winds
    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
    public static func winds_energy_driven_outflow_speed_km_s(_ velocity_dispersion_km_s: Double, _ eddington_ratio: Double, _ gas_fraction_ratio: Double, _ adiabatic_index: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_outflow_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_energy_driven_outflow_speed_km_s(_ velocity_dispersion_km_s: Float, _ eddington_ratio: Float, _ gas_fraction_ratio: Float, _ adiabatic_index: Float) throws -> Float {
        let result: Double = try winds_energy_driven_outflow_speed_km_s(Double(velocity_dispersion_km_s), Double(eddington_ratio), Double(gas_fraction_ratio), Double(adiabatic_index))
        return Float(result)
    }

    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s.
    public static func winds_energy_driven_outflow_speed_km_s(_ settings: Settings, _ velocity_dispersion_km_s: Double, _ eddington_ratio: Double, _ gas_fraction_ratio: Double, _ adiabatic_index: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_outflow_speed_km_s_with(settings.pointer, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, adiabatic_index, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_energy_driven_outflow_speed_km_s(_ settings: Settings, _ velocity_dispersion_km_s: Float, _ eddington_ratio: Float, _ gas_fraction_ratio: Float, _ adiabatic_index: Float) throws -> Float {
        let result: Double = try winds_energy_driven_outflow_speed_km_s(settings, Double(velocity_dispersion_km_s), Double(eddington_ratio), Double(gas_fraction_ratio), Double(adiabatic_index))
        return Float(result)
    }

    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a standard deviation.
    public static func winds_energy_driven_outflow_speed_km_s_u(_ velocity_dispersion_km_s: Measured, _ eddington_ratio: Measured, _ gas_fraction_ratio: Measured, _ adiabatic_index: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(nil, Support.measured(velocity_dispersion_km_s), Support.measured(eddington_ratio), Support.measured(gas_fraction_ratio), Support.measured(adiabatic_index), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a standard deviation.
    public static func winds_energy_driven_outflow_speed_km_s_u(_ settings: Settings, _ velocity_dispersion_km_s: Measured, _ eddington_ratio: Measured, _ gas_fraction_ratio: Measured, _ adiabatic_index: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_outflow_speed_km_s_u(settings.pointer, Support.measured(velocity_dispersion_km_s), Support.measured(eddington_ratio), Support.measured(gas_fraction_ratio), Support.measured(adiabatic_index), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a matrix of correlation.
    public static func winds_energy_driven_outflow_speed_km_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// v_out = (gamma + 1)/2 times the shell speed. Units: sigma in km/s; result in km/s. With a matrix of correlation.
    public static func winds_energy_driven_outflow_speed_km_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 4)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 4)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_energy_driven_outflow_speed_km_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
    public static func winds_energy_driven_shell_speed_km_s(_ velocity_dispersion_km_s: Double, _ eddington_ratio: Double, _ gas_fraction_ratio: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_shell_speed_km_s(velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_energy_driven_shell_speed_km_s(_ velocity_dispersion_km_s: Float, _ eddington_ratio: Float, _ gas_fraction_ratio: Float) throws -> Float {
        let result: Double = try winds_energy_driven_shell_speed_km_s(Double(velocity_dispersion_km_s), Double(eddington_ratio), Double(gas_fraction_ratio))
        return Float(result)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s.
    public static func winds_energy_driven_shell_speed_km_s(_ settings: Settings, _ velocity_dispersion_km_s: Double, _ eddington_ratio: Double, _ gas_fraction_ratio: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_shell_speed_km_s_with(settings.pointer, velocity_dispersion_km_s, eddington_ratio, gas_fraction_ratio, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_energy_driven_shell_speed_km_s(_ settings: Settings, _ velocity_dispersion_km_s: Float, _ eddington_ratio: Float, _ gas_fraction_ratio: Float) throws -> Float {
        let result: Double = try winds_energy_driven_shell_speed_km_s(settings, Double(velocity_dispersion_km_s), Double(eddington_ratio), Double(gas_fraction_ratio))
        return Float(result)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a standard deviation.
    public static func winds_energy_driven_shell_speed_km_s_u(_ velocity_dispersion_km_s: Measured, _ eddington_ratio: Measured, _ gas_fraction_ratio: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_shell_speed_km_s_u(nil, Support.measured(velocity_dispersion_km_s), Support.measured(eddington_ratio), Support.measured(gas_fraction_ratio), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a standard deviation.
    public static func winds_energy_driven_shell_speed_km_s_u(_ settings: Settings, _ velocity_dispersion_km_s: Measured, _ eddington_ratio: Measured, _ gas_fraction_ratio: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_energy_driven_shell_speed_km_s_u(settings.pointer, Support.measured(velocity_dispersion_km_s), Support.measured(eddington_ratio), Support.measured(gas_fraction_ratio), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a matrix of correlation.
    public static func winds_energy_driven_shell_speed_km_s_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// v = (2 eta l q sigma^2 c / 3)^(1/3), q = f_c / f_g. Units: sigma in km/s; result in km/s. With a matrix of correlation.
    public static func winds_energy_driven_shell_speed_km_s_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 3)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 3)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_energy_driven_shell_speed_km_s_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
    public static func winds_momentum_driven_critical_mass_msun(_ velocity_dispersion_km_s: Double, _ gas_fraction: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_momentum_driven_critical_mass_msun(velocity_dispersion_km_s, gas_fraction, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_momentum_driven_critical_mass_msun(_ velocity_dispersion_km_s: Float, _ gas_fraction: Float) throws -> Float {
        let result: Double = try winds_momentum_driven_critical_mass_msun(Double(velocity_dispersion_km_s), Double(gas_fraction))
        return Float(result)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses.
    public static func winds_momentum_driven_critical_mass_msun(_ settings: Settings, _ velocity_dispersion_km_s: Double, _ gas_fraction: Double) throws -> Double {
        var out = 0.0
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_momentum_driven_critical_mass_msun_with(settings.pointer, velocity_dispersion_km_s, gas_fraction, &out, &detail)
        try Support.check(status, detail)
        return out
    }

    public static func winds_momentum_driven_critical_mass_msun(_ settings: Settings, _ velocity_dispersion_km_s: Float, _ gas_fraction: Float) throws -> Float {
        let result: Double = try winds_momentum_driven_critical_mass_msun(settings, Double(velocity_dispersion_km_s), Double(gas_fraction))
        return Float(result)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a standard deviation.
    public static func winds_momentum_driven_critical_mass_msun_u(_ velocity_dispersion_km_s: Measured, _ gas_fraction: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_momentum_driven_critical_mass_msun_u(nil, Support.measured(velocity_dispersion_km_s), Support.measured(gas_fraction), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a standard deviation.
    public static func winds_momentum_driven_critical_mass_msun_u(_ settings: Settings, _ velocity_dispersion_km_s: Measured, _ gas_fraction: Measured) throws -> Uncertain {
        var out = rm_blackhole_uncertain()
        var detail = rm_blackhole_detail()
        let status = rm_blackhole_winds_momentum_driven_critical_mass_msun_u(settings.pointer, Support.measured(velocity_dispersion_km_s), Support.measured(gas_fraction), &out, &detail)
        try Support.check(status, detail)
        return Support.uncertain(out)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a matrix of correlation.
    public static func winds_momentum_driven_critical_mass_msun_propagate(_ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate(nil, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

    /// M_sigma = f_g kappa sigma^4 / (pi G^2), kappa = sigma_T / (m_p mu_e). Units: sigma in km/s; result in solar masses. With a matrix of correlation.
    public static func winds_momentum_driven_critical_mass_msun_propagate(_ settings: Settings, _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]? = nil) throws -> Propagated {
        try Support.checkPropagate(values, stdDevs, correlation, count: 2)
        var out = rm_blackhole_uncertain()
        var gradient = [Double](repeating: 0, count: 2)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([values, stdDevs, correlation]) { p in
            gradient.withUnsafeMutableBufferPointer { g in rm_blackhole_winds_momentum_driven_critical_mass_msun_propagate(settings.pointer, p[0], p[1], p[2], g.baseAddress, &out, &detail) }
        }
        try Support.check(status, detail)
        return Propagated(result: Support.uncertain(out), gradient: gradient)
    }

}
