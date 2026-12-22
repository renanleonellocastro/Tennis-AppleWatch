import TennisCore

/// The choices of the ending screen, most common first: most club points end
/// with a ball out. An ace is offered only when the winner served.
public enum EndingMenu {
    public static func endings(winner: Player, server: Player) -> [Ending] {
        let common: [Ending] = [.errorOut, .errorNet, .winner]
        return winner == server ? common + [.ace] : common
    }

    /// Where a ball out went, seen by the player who hit it.
    public static let outSides: [OutSide] = [.long, .wideLeft, .wideRight, .ownSide]

    /// The player who hit the last ball: the winner for a winner or an ace,
    /// the other player for an error.
    public static func author(of ending: Ending, winner: Player) -> Player {
        ending.isError ? winner.opponent : winner
    }
}
