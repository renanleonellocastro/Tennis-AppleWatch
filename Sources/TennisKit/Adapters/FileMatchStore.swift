import Foundation

/// Keeps the match in progress as a JSON file.
public struct FileMatchStore: MatchStore {
    private let file: URL

    public init(file: URL) {
        self.file = file
    }

    public func save(_ match: SavedMatch) throws {
        let folder = file.deletingLastPathComponent()
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try JSONEncoder().encode(match).write(to: file, options: .atomic)
    }

    /// Nil when there is no match or the file cannot be read.
    public func load() -> SavedMatch? {
        guard let data = try? Data(contentsOf: file) else { return nil }
        return try? JSONDecoder().decode(SavedMatch.self, from: data)
    }

    public func clear() {
        try? FileManager.default.removeItem(at: file)
    }
}
