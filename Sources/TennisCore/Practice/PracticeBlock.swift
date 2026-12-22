/// The hits and misses counted in one block of a practice.
public struct PracticeBlock: Equatable, Codable, Sendable {
    private static let percent = 100

    public let hits: Int
    public let misses: Int

    public init(hits: Int, misses: Int) {
        self.hits = hits
        self.misses = misses
    }

    public var shots: Int {
        hits + misses
    }

    /// Rounded to a whole percent; nil for a block with no shot.
    public var successPercent: Int? {
        shots == 0 ? nil : (hits * Self.percent + shots / 2) / shots
    }
}
