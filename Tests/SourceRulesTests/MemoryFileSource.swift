import Foundation
import SourceRules

/// Files kept in memory, by path.
struct MemoryFileSource: FileSource {
    let files: [String: String]

    func swiftFiles(under folder: String) throws -> [String] {
        files.keys.filter { $0.hasPrefix(folder + "/") && $0.hasSuffix(".swift") }.sorted()
    }

    func read(_ path: String) throws -> String {
        guard let text = files[path] else { throw CocoaError(.fileNoSuchFile) }
        return text
    }
}
