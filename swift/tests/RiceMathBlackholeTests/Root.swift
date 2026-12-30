import Foundation

/// The folders of the repository, found from the path of this file.
enum Root {
    static let repository: URL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent()
        .deletingLastPathComponent().deletingLastPathComponent()

    static func read(_ relative: String) throws -> String {
        try String(contentsOf: repository.appendingPathComponent(relative), encoding: .utf8)
    }

    static func files(_ relative: String, ending: String) throws -> [String] {
        let folder = repository.appendingPathComponent(relative)
        let names = try FileManager.default.contentsOfDirectory(atPath: folder.path)
        return names.filter { $0.hasSuffix(ending) }.sorted()
    }
}
