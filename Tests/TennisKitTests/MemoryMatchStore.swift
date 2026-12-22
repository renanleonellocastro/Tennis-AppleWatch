import Foundation
import TennisKit

/// A match store in memory.
final class MemoryMatchStore: MatchStore, @unchecked Sendable {
    private(set) var saved: SavedMatch?

    func save(_ match: SavedMatch) throws {
        saved = match
    }

    func load() -> SavedMatch? {
        saved
    }

    func clear() {
        saved = nil
    }
}
