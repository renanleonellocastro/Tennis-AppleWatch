/// The score of a match, built by applying the log entries in order. It knows
/// the rules of tennis and nothing about the clock, the screen or storage.
public struct MatchState: Equatable, Sendable {
    /// Shown in place of 40 for the player one point from the game after deuce.
    public static let displayAdvantage = 50
    private static let deucePoints = 3
    private static let displayPointStep = 15
    private static let displayForty = 40
    private static let tieBreakPointsPerEnd = 6

    public let config: MatchConfig
    public private(set) var points = PlayerPair(both: 0)
    public private(set) var games = PlayerPair(both: 0)
    public private(set) var sets = PlayerPair(both: 0)
    public private(set) var setScores: [SetScore] = []
    public private(set) var isSecondServe = false
    public private(set) var isChangeOfEndsDue = false
    public private(set) var winner: Player?
    private var serviceTurn = 0
    private var endChanges = 0
    private var game = GameRules(isTieBreak: false, target: GameRules.regularGamePoints, margin: GameRules.twoClear)

    public init(config: MatchConfig) {
        self.config = config
        startGame()
    }

    /// Applies one log entry and returns what it did.
    public mutating func apply(_ entry: PointEntry) -> Outcome {
        isChangeOfEndsDue = false
        if entry.isFault && !isSecondServe {
            isSecondServe = true
            return []
        }
        return awardPoint(to: pointWinner(of: entry))
    }

    /// Who takes the point when this entry ends one. A fault ends a point
    /// only as a double fault, which goes to the receiver.
    public func pointWinner(of entry: PointEntry) -> Player {
        switch entry.result {
        case .fault: return receiver
        case .point(let winner): return winner
        }
    }

    private mutating func awardPoint(to winner: Player) -> Outcome {
        isSecondServe = false
        points[winner] += 1
        guard game.isWon(points: points[winner], lead: lead(of: winner, in: points)) else {
            changeEndsEverySixTieBreakPoints()
            return .point
        }
        let closed = closeGame(wonBy: winner)
        startGame()
        return closed.union(.point)
    }

    private mutating func closeGame(wonBy winner: Player) -> Outcome {
        let isSetOver = wouldWinSet(winner)
        games[winner] += 1
        serviceTurn += 1
        changeEndsAfterOddGame()
        if isSetOver {
            return closeSet(wonBy: winner).union(.game)
        }
        points = PlayerPair(both: 0)
        return .game
    }

    private mutating func closeSet(wonBy winner: Player) -> Outcome {
        sets[winner] += 1
        setScores.append(SetScore(games: games, lastGamePoints: points, winner: winner))
        games = PlayerPair(both: 0)
        points = PlayerPair(both: 0)
        guard sets[winner] >= config.rules.setsToWin else { return .set }
        self.winner = winner
        isChangeOfEndsDue = false
        return [.set, .match]
    }

    private func lead(of player: Player, in pair: PlayerPair<Int>) -> Int {
        pair[player] - pair[player.opponent]
    }

    private var pointsPlayed: Int {
        points.me + points.opponent
    }

    // MARK: Rules of the game in progress

    public var isTieBreak: Bool {
        game.isTieBreak
    }

    private var isMatchTieBreak: Bool {
        let setsBeforeDecider = config.rules.setsToWin - 1
        return config.rules.matchTieBreakPoints > 0 && sets == PlayerPair(both: setsBeforeDecider)
    }

    private mutating func startGame() {
        let rules = config.rules
        let isDecider = isMatchTieBreak
        let isTieBreak = isDecider || games == PlayerPair(both: rules.gamesPerSet)
        let tieBreakTarget = isDecider ? rules.matchTieBreakPoints : rules.tieBreakPoints
        game = GameRules(
            isTieBreak: isTieBreak,
            target: isTieBreak ? tieBreakTarget : GameRules.regularGamePoints,
            margin: isTieBreak ? GameRules.twoClear : config.gameWinMargin)
    }

    private func wouldWinSet(_ player: Player) -> Bool {
        let isAhead = lead(of: player, in: games) + 1 >= GameRules.twoClear
        return isTieBreak || (games[player] + 1 >= config.rules.gamesPerSet && isAhead)
    }

    // MARK: Ends

    private mutating func changeEndsAfterOddGame() {
        if (games.me + games.opponent) % 2 == 1 {
            changeEnds()
        }
    }

    private mutating func changeEndsEverySixTieBreakPoints() {
        if isTieBreak && pointsPlayed % Self.tieBreakPointsPerEnd == 0 {
            changeEnds()
        }
    }

    private mutating func changeEnds() {
        endChanges += 1
        isChangeOfEndsDue = true
    }

    public func end(of player: Player) -> CourtEnd {
        (endChanges + player.rawValue) % 2 == 0 ? .near : .far
    }

    // MARK: Serve

    public var server: Player {
        config.server(atTurn: serviceTurn + tieBreakServeTurns)
    }

    public var receiver: Player {
        server.opponent
    }

    /// Inside a tie break the serve passes after the first point and then
    /// after every two.
    private var tieBreakServeTurns: Int {
        isTieBreak ? (pointsPlayed + 1) / 2 : 0
    }

    public var serveSide: ServeSide {
        pointsPlayed % 2 == 0 ? .deuce : .ad
    }

    // MARK: Score

    /// 0, 15, 30, 40 or the advantage mark in a regular game; the plain
    /// count in a tie break.
    public func displayPoints(of player: Player) -> Int {
        let count = points[player]
        if isTieBreak {
            return count
        }
        if count < Self.deucePoints {
            return count * Self.displayPointStep
        }
        let hasAdvantage = lead(of: player, in: points) > 0 && count > Self.deucePoints
        return hasAdvantage ? Self.displayAdvantage : Self.displayForty
    }

    public var isFinished: Bool {
        winner != nil
    }

    /// Games closed since the first point, over every set.
    public var gamesPlayed: Int {
        setScores.reduce(games.me + games.opponent) { $0 + $1.games.me + $1.games.opponent }
    }

    // MARK: Pressure

    public func hasGamePoint(_ player: Player) -> Bool {
        !isFinished && game.isWon(points: points[player] + 1, lead: lead(of: player, in: points) + 1)
    }

    public func hasBreakPoint(_ player: Player) -> Bool {
        !isTieBreak && player == receiver && hasGamePoint(player)
    }

    public func hasSetPoint(_ player: Player) -> Bool {
        hasGamePoint(player) && wouldWinSet(player)
    }

    public func hasMatchPoint(_ player: Player) -> Bool {
        hasSetPoint(player) && sets[player] + 1 >= config.rules.setsToWin
    }

    /// A break, set or match point for either player.
    public var isDecidingPoint: Bool {
        hasBreakPoint(receiver) || hasSetPoint(.me) || hasSetPoint(.opponent)
    }
}
