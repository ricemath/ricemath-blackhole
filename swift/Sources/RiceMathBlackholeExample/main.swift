import RiceMathBlackhole

print(try Blackhole.kerr_isco_radius_rg(0.5))
let r = try Blackhole.kerr_isco_radius_rg_u(Measured(0.5, stdDev: 0.01))
print("\(r.value) +- \(r.stdDev)")
do {
    _ = try Blackhole.kerr_isco_radius_rg(2.0)
} catch let error as BlackholeError {
    print("\(error.kind) \(error.argument)")
}
