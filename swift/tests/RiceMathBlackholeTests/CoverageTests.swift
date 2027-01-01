import Foundation
import XCTest

final class CoverageTests: XCTestCase {
    /// The C functions that have no call in the sources and no reason in the list.
    static func missing(names: [String], sources: String, reasons: String) -> [String] {
        var listed = Set<String>()
        for line in reasons.split(separator: "\n") {
            let cells = line.split(separator: "\t", maxSplits: 1, omittingEmptySubsequences: false)
            if cells.count == 2, !cells[1].trimmingCharacters(in: .whitespaces).isEmpty {
                listed.insert(String(cells[0]))
            }
        }
        return names.filter { !sources.contains("rm_blackhole_\($0)(") && !listed.contains("rm_blackhole_\($0)") }
    }

    static func headerNames() throws -> [String] {
        let header = try Root.read("capi/include/ricemath_blackhole.h")
        let regex = try NSRegularExpression(pattern: "^int32_t rm_blackhole_(\\w+)\\(", options: [.anchorsMatchLines])
        let range = NSRange(header.startIndex..., in: header)
        return regex.matches(in: header, range: range).compactMap { match in
            Range(match.range(at: 1), in: header).map { String(header[$0]) }
        }
    }

    static func sources() throws -> String {
        let folder = "swift/Sources/RiceMathBlackhole"
        return try Root.files(folder, ending: ".swift").map { try Root.read("\(folder)/\($0)") }.joined()
    }

    func testEveryHeaderFunctionHasACallOrAReason() throws {
        let all = try Self.headerNames()
        let forms = ["_f32", "_ratio", "_i64"]
        // The C number forms come with the own task of this language.
        let names = all.filter { n in !forms.contains { n.hasSuffix($0) && all.contains(String(n.dropLast($0.count))) } }
        XCTAssertFalse(names.isEmpty, "no function found in the C headers")
        let reasons = try Root.read("swift/not-in-this-package.tsv")
        let gone = Self.missing(names: names, sources: try Self.sources(), reasons: reasons)
        XCTAssertEqual(gone, [], "no Swift call and no line in swift/not-in-this-package.tsv for: \(gone)")
    }

    func testMissingFunctionIsNamed() throws {
        let names = try Self.headerNames()
        let victim = "kerr_isco_radius_rg_propagate"
        XCTAssertTrue(names.contains(victim))
        let sources = try Self.sources().replacingOccurrences(of: "rm_blackhole_\(victim)(", with: "rm_other(")
        let reasons = try Root.read("swift/not-in-this-package.tsv")
        XCTAssertEqual(Self.missing(names: names, sources: sources, reasons: reasons), [victim])
        let listed = reasons + "rm_blackhole_\(victim)\tbecause of a test\n"
        XCTAssertEqual(Self.missing(names: names, sources: sources, reasons: listed), [])
    }

    func testEveryReasonNamesAHeaderFunction() throws {
        let names = Set(try Self.headerNames().map { "rm_blackhole_\($0)" })
        for line in try Root.read("swift/not-in-this-package.tsv").split(separator: "\n") {
            let cells = line.split(separator: "\t", omittingEmptySubsequences: false)
            XCTAssertEqual(cells.count, 2, "a line has a function, a tab and a reason: \(line)")
            XCTAssertTrue(names.contains(String(cells[0])), "unknown function in the list: \(cells[0])")
        }
    }
}
