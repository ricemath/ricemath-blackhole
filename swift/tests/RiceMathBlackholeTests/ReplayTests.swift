import Foundation
import RiceMathBlackhole
import XCTest

final class ReplayTests: XCTestCase {
    /// The tolerance of the Java replay test: 1e-6 of the larger of the reference and 1.
    static func agrees(_ got: Double, _ reference: Double) -> Bool {
        abs(got - reference) <= 1e-6 * max(abs(reference), 1.0)
    }

    static let floatLimit = 3.0e38

    func replay(float: Bool) throws -> (rows: Int, skipped: Int, seen: Set<String>) {
        var rows = 0
        var skipped = 0
        var seen = Set<String>()
        for file in try Root.files("tests/data", ending: ".tsv") {
            for line in try Root.read("tests/data/\(file)").split(separator: "\n") {
                let cells = line.split(separator: "\t", omittingEmptySubsequences: false).map(String.init)
                if cells[0] == "function" || cells[0].hasPrefix("check_") { continue }
                let parts = cells[0].split(separator: ":", maxSplits: 1).map(String.init)
                guard let call = ReplayTable.calls[parts[0]] else { continue }
                let n = call.inputs
                guard cells.count > n + 1, !cells[n + 1].isEmpty else { continue }
                let inputs = try (1...n).map { try XCTUnwrap(Double(cells[$0]), "\(cells[0]) input") }
                let reference = try XCTUnwrap(Double(cells[n + 1]), "\(cells[0]) reference")
                if float && (inputs + [reference]).contains(where: { abs($0) > Self.floatLimit }) {
                    skipped += 1
                    continue
                }
                let mode = parts.count > 1 ? parts[1] : ""
                let got = try (float ? call.float : call.double)(mode, inputs)
                if reference.isFinite {
                    XCTAssertTrue(Self.agrees(got, reference), "\(cells[0]) \(inputs): got \(got), reference \(reference)")
                }
                rows += 1
                seen.insert(parts[0])
            }
        }
        return (rows, skipped, seen)
    }

    func testReplayDouble() throws {
        let result = try replay(float: false)
        XCTAssertGreaterThan(result.rows, 500, "too few reference rows replayed")
        for name in ReplayTable.calls.keys.sorted() where !result.seen.contains(name) {
            print("no replay data: \(name): no row with a reference value in tests/data")
        }
        print("replay double: \(result.rows) rows")
    }

    func testReplayFloat() throws {
        let result = try replay(float: true)
        XCTAssertGreaterThan(result.rows, 400, "too few reference rows replayed in float")
        print("replay float: \(result.rows) rows, \(result.skipped) rows skipped (outside the range of Float)")
    }
}
