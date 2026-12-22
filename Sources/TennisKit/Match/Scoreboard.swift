import TennisCore

/// What the match screen shows, worked out from the score.
public struct Scoreboard: Equatable, Sendable {
    public let points: PlayerPair<String>
    /// Games of each closed set, then of the set in progress.
    public let sets: [PlayerPair<Int>]
    public let server: Player
    public let isSecondServe: Bool
    public let serveSide: ServeSide
    public let nearPlayer: Player
    public let pressure: PressureLabel?

    public init(state: MatchState) {
        points = PlayerPair(me: Self.pointsText(state, .me), opponent: Self.pointsText(state, .opponent))
        sets = state.setScores.map(\.games) + (state.isFinished ? [] : [state.games])
        server = state.server
        isSecondServe = state.isSecondServe
        serveSide = state.serveSide
        nearPlayer = state.end(of: .me) == .near ? .me : .opponent
        pressure = PressureLabel.of(state)
    }

    /// "AD" marks the advantage, as on a scoreboard.
    static func pointsText(_ state: MatchState, _ player: Player) -> String {
        let points = state.displayPoints(of: player)
        return points == MatchState.displayAdvantage ? "AD" : "\(points)"
    }
}
