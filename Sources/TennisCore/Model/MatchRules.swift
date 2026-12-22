/// The rules of a preset. A set reaches its tie break at `gamesPerSet` games
/// all, so zero means the set is nothing but a tie break. A
/// `matchTieBreakPoints` of zero plays the deciding set out in full.
public struct MatchRules: Equatable, Sendable {
    public let setsToWin: Int
    public let gamesPerSet: Int
    public let tieBreakPoints: Int
    public let matchTieBreakPoints: Int
}
