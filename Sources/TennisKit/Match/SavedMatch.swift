import TennisCore
import TennisShare

/// A match in progress as it is stored: the setup, the point log and the
/// motion of the sets already closed. The score is always rebuilt from the
/// log.
public struct SavedMatch: Equatable, Codable, Sendable {
    public let setup: MatchSetup
    public let log: [PointEntry]
    public let setMotions: [StoredMotion]

    public init(setup: MatchSetup, log: [PointEntry], setMotions: [StoredMotion]) {
        self.setup = setup
        self.log = log
        self.setMotions = setMotions
    }
}
