// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.
import CRiceMathBlackhole

extension Blackhole {
    /// Batch call of kerr_horizon_radius_rg: one result for each row of the arrays.
    public static func batch_horizon_radius_rg(_ spin: [Double]) throws -> [Double] {
        try Support.checkBatch(["spin"], [spin])
        let count = spin.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([spin]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_horizon_radius_rg(p[0], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of kerr_isco_radius_rg: one result for each row of the arrays.
    public static func batch_isco_radius_rg(_ spin: [Double]) throws -> [Double] {
        try Support.checkBatch(["spin"], [spin])
        let count = spin.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([spin]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_isco_radius_rg(p[0], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of kerr_photon_orbit_radius_rg: one result for each row of the arrays.
    public static func batch_photon_orbit_radius_rg(_ spin: [Double]) throws -> [Double] {
        try Support.checkBatch(["spin"], [spin])
        let count = spin.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([spin]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_photon_orbit_radius_rg(p[0], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of kerr_isco_efficiency: one result for each row of the arrays.
    public static func batch_isco_efficiency(_ spin: [Double]) throws -> [Double] {
        try Support.checkBatch(["spin"], [spin])
        let count = spin.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([spin]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_isco_efficiency(p[0], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of kerr_orbital_frequency_hz: one result for each row of the arrays.
    public static func batch_orbital_frequency_hz(_ settings: Settings, _ mass_msun: [Double], _ spin: [Double], _ radius_rg: [Double]) throws -> [Double] {
        try Support.checkBatch(["mass_msun", "spin", "radius_rg"], [mass_msun, spin, radius_rg])
        let count = mass_msun.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([mass_msun, spin, radius_rg]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_orbital_frequency_hz_with(settings.pointer, p[0], p[1], p[2], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of gw_gw_frequency_hz: one result for each row of the arrays.
    public static func batch_gw_frequency_hz(_ settings: Settings, _ orbital_period_yr: [Double], _ redshift: [Double]) throws -> [Double] {
        try Support.checkBatch(["orbital_period_yr", "redshift"], [orbital_period_yr, redshift])
        let count = orbital_period_yr.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([orbital_period_yr, redshift]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_gw_frequency_hz_with(settings.pointer, p[0], p[1], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

    /// Batch call of gw_strain_amplitude_face_on: one result for each row of the arrays.
    public static func batch_strain_amplitude_face_on(_ settings: Settings, _ chirp_mass_msun: [Double], _ gw_frequency_hz: [Double], _ distance_mpc: [Double]) throws -> [Double] {
        try Support.checkBatch(["chirp_mass_msun", "gw_frequency_hz", "distance_mpc"], [chirp_mass_msun, gw_frequency_hz, distance_mpc])
        let count = chirp_mass_msun.count
        var out = [Double](repeating: 0, count: count)
        var detail = rm_blackhole_detail()
        let status = Support.withArrays([chirp_mass_msun, gw_frequency_hz, distance_mpc]) { p in
            out.withUnsafeMutableBufferPointer { o in rm_blackhole_batch_strain_amplitude_face_on_with(settings.pointer, p[0], p[1], p[2], count, o.baseAddress, count, &detail) }
        }
        try Support.check(status, detail)
        return out
    }

}
