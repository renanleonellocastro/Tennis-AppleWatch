/// The choices made before the first point that the score depends on: the
/// preset, the scoring of deuce and who serves first.
public struct MatchConfig: Equatable, Codable, Sendable {
    private static let advantageMargin = 2
    private static let decidingPointMargin = 1

    public let format: MatchFormat
    public let isNoAdvantage: Bool
    public let firstServer: Player

    public init(format: MatchFormat, isNoAdvantage: Bool, firstServer: Player) {
        self.format = format
        self.isNoAdvantage = isNoAdvantage
        self.firstServer = firstServer
    }

    public var rules: MatchRules {
        format.rules
    }

    /// Lead needed to win a regular game: one with the deciding point at 40
    /// all, two with advantage scoring.
    public var gameWinMargin: Int {
        isNoAdvantage ? Self.decidingPointMargin : Self.advantageMargin
    }

    /// The player who serves on a service turn: one game, or one point pair
    /// inside a tie break.
    public func server(atTurn turn: Int) -> Player {
        turn % Player.allCases.count == 0 ? firstServer : firstServer.opponent
    }
}
