/// Where a ball out went, seen by the player who hit it. Unknown is every
/// other entry.
public enum OutSide: Int, CaseIterable, Codable, Sendable {
    case unknown = 0
    case long = 1
    case wideLeft = 2
    case wideRight = 3
    case ownSide = 4
}
