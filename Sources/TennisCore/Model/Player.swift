/// The two competitors of a singles match. Every score, flag and statistic is
/// kept per player, and the serve rotation is an ordered turn over them.
public enum Player: Int, CaseIterable, Codable, Sendable {
    case me = 0
    case opponent = 1

    public var opponent: Player {
        self == .me ? .opponent : .me
    }
}
