/// A finished set: the games of each player, the points of each player in
/// its last game and who won it.
public struct SetScore: Equatable, Sendable {
    public let games: PlayerPair<Int>
    public let lastGamePoints: PlayerPair<Int>
    public let winner: Player

    /// A set won by two clear games had no tie break.
    public var isDecidedByTieBreak: Bool {
        abs(games.me - games.opponent) < GameRules.twoClear
    }

    /// The points of the tie break that decided the set, or nil.
    public var tieBreakPoints: PlayerPair<Int>? {
        isDecidedByTieBreak ? lastGamePoints : nil
    }
}
