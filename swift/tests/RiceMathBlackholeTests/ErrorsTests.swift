import Foundation
import RiceMathBlackhole
import XCTest

final class ErrorsTests: XCTestCase {
    func kind(_ body: () throws -> Void) -> BlackholeError? {
        do {
            try body()
        } catch let error as BlackholeError {
            return error
        } catch {
            XCTFail("another error: \(error)")
        }
        return nil
    }

    func testOutOfRange() {
        let error = kind { _ = try Blackhole.kerr_isco_radius_rg(2.0) }
        XCTAssertEqual(error?.kind, .outOfRange)
        XCTAssertEqual(error?.argument, "spin")
        XCTAssertFalse(error?.reason.isEmpty ?? true)
    }

    func testNotFinite() {
        XCTAssertNotNil(kind { _ = try Blackhole.kerr_isco_radius_rg(Double.nan) })
        XCTAssertNotNil(kind { _ = try Blackhole.kerr_isco_radius_rg(Float.nan) })
        XCTAssertNotNil(kind { _ = try Blackhole.kerr_isco_radius_rg(Double.infinity) })
    }

    func testFailedCallThenGoodCall() throws {
        _ = kind { _ = try Blackhole.kerr_isco_radius_rg(2.0) }
        XCTAssertEqual(try Blackhole.kerr_isco_radius_rg(0.5), 4.233002529530825)
    }

    func testBadStandardDeviation() {
        let error = kind { _ = try Blackhole.kerr_isco_radius_rg_u(Measured(0.5, stdDev: -1)) }
        XCTAssertEqual(error?.kind, .badStdDev)
    }

    func testUncertainAndPropagate() throws {
        let u = try Blackhole.kerr_isco_radius_rg_u(Measured(0.5, stdDev: 0.01))
        XCTAssertEqual(u.value, try Blackhole.kerr_isco_radius_rg(0.5))
        XCTAssertGreaterThan(u.stdDev, 0)
        XCTAssertEqual(u.measured.value, u.value)
        let p = try Blackhole.kerr_isco_radius_rg_propagate([0.5], [0.01])
        XCTAssertEqual(p.gradient.count, 1)
        XCTAssertEqual(p.result.stdDev, u.stdDev, accuracy: 1e-12)
        let wrong = kind { _ = try Blackhole.kerr_isco_radius_rg_propagate([0.5, 0.1], [0.01]) }
        XCTAssertEqual(wrong?.kind, .badArgument)
        XCTAssertEqual(wrong?.argument, "values")
    }

    func testWarningNote() throws {
        let u = try Blackhole.kerr_isco_radius_rg_u(Measured(0.999, stdDev: 0.0005))
        if let warning = u.warning { XCTAssertFalse(warning.input.isEmpty) }
    }

    func testModeKey() throws {
        let bad = kind { _ = try Blackhole.remnant_qnm_quality_factor("no such mode", 0.7) }
        XCTAssertNotNil(bad)
    }

    func testBatchLengthAndValues() throws {
        let spins = [0.0, 0.5, 0.9]
        let got = try Blackhole.batch_isco_radius_rg(spins)
        XCTAssertEqual(got, try spins.map { try Blackhole.kerr_isco_radius_rg($0) })
        let wrong = kind { _ = try Blackhole.batch_isco_radius_rg([0.5, 2.0]) }
        XCTAssertEqual(wrong?.kind, .outOfRange)
    }

    func testBatchWithSettingsLengthMismatch() throws {
        let settings = try Settings.defaults()
        let error = kind {
            _ = try Blackhole.batch_orbital_frequency_hz(settings, [10.0, 20.0], [0.5], [6.0, 7.0])
        }
        XCTAssertEqual(error?.kind, .badArgument)
        XCTAssertEqual(error?.argument, "spin")
    }

    func testSettings() throws {
        let settings = try Settings.defaults()
        XCTAssertGreaterThan(try Settings.infoCount(), 0)
        let info = try Settings.info(0)
        XCTAssertFalse(info.key.isEmpty)
        XCTAssertEqual(try settings.get("constants.speed_of_light").value, 299_792_458.0)
        XCTAssertEqual(kind { _ = try settings.get(info.key + ".no") }?.kind, .configUnknownKey)
        XCTAssertFalse(try settings.yaml().isEmpty)
        try settings.validate()
        let first = try Blackhole.kerr_gravitational_radius(10.0)
        XCTAssertEqual(try Blackhole.kerr_gravitational_radius(settings, 10.0), first)
        XCTAssertEqual(try settings.fingerprint(), try Settings.defaults().fingerprint())
        XCTAssertEqual(kind { _ = try settings.get("no_such_key") }?.kind, .configUnknownKey)
        XCTAssertNotNil(kind { try settings.applyYaml("blackhole: [") })
    }

    func testFourThreads() async throws {
        let expected = try Blackhole.kerr_isco_radius_rg(0.5)
        let settings = try Settings.defaults()
        let sums = try await withThrowingTaskGroup(of: Double.self) { group in
            for _ in 0..<4 {
                group.addTask {
                    var sum = 0.0
                    for _ in 0..<2000 {
                        sum += try Blackhole.kerr_isco_radius_rg(0.5)
                        sum += try Blackhole.kerr_gravitational_radius(settings, 10.0)
                    }
                    return sum
                }
            }
            var all: [Double] = []
            for try await sum in group { all.append(sum) }
            return all
        }
        XCTAssertEqual(sums.count, 4)
        XCTAssertEqual(Set(sums).count, 1, "the four threads gave different sums")
        XCTAssertGreaterThan(sums[0], expected)
    }
}
