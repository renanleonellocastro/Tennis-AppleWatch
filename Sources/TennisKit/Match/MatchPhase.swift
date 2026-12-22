import TennisCore

/// Where the match screen stands.
public enum MatchPhase: Equatable, Sendable {
    case playing
    /// Detailed mode, after the winner of the point is known.
    case choosingEnding(Player)
    /// Detailed mode, after a ball out.
    case choosingOutSide(Player)
    case finished
}
