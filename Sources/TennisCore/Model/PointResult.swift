/// What one log entry says: a missed serve, or a point won by a player.
public enum PointResult: Equatable, Codable, Sendable {
    case fault
    case point(Player)

    /// The code of the shared data format: 0 fault, 1 point for me, 2 point
    /// for the opponent.
    public var code: Int {
        switch self {
        case .fault: return 0
        case .point(let winner): return winner.rawValue + 1
        }
    }
}
