/// The scoring engine: it appends entries to the point log, removes the last
/// ones on undo and keeps the score and the statistics the log adds up to.
/// The caller hands in the moment and the heart rate, so the engine never
/// touches a sensor, the screen or storage.
public struct MatchEngine: Sendable {
    public let config: MatchConfig
    public private(set) var log: [PointEntry] = []
    public private(set) var state: MatchState
    private var collector = StatisticsCollector()
    private var gameStart = 0
    private var previousGameStart = 0

    /// A log that already has entries resumes that match. Entries past the
    /// end of the match are ignored, so a damaged log cannot push the score
    /// beyond the final result.
    public init(config: MatchConfig, log: [PointEntry] = []) {
        self.config = config
        state = MatchState(config: config)
        replay(log)
    }

    public var statistics: MatchStatistics {
        collector.statistics
    }

    /// Logs a missed serve. The second one in a row is a double fault and
    /// gives the point to the receiver. Nil when the match is over.
    public mutating func fault(heartRate: Int?, moment: EntryMoment) -> Outcome? {
        record(.fault(heartRate: heartRate, moment: moment))
    }

    /// Logs a played point. Nil when the match is over or when an ace is
    /// claimed for the player who is not serving.
    public mutating func point(_ claim: PointClaim, heartRate: Int?, moment: EntryMoment) -> Outcome? {
        if claim.ending == .ace && claim.winner != state.server {
            return nil
        }
        return record(claim.entry(heartRate: heartRate, moment: moment))
    }

    private mutating func record(_ entry: PointEntry) -> Outcome? {
        guard !state.isFinished else { return nil }
        log.append(entry)
        return apply(entry)
    }

    private mutating func apply(_ entry: PointEntry) -> Outcome {
        let outcome = collector.record(entry, on: &state)
        if outcome.contains(.game) {
            previousGameStart = gameStart
            gameStart = log.count
        }
        return outcome
    }

    private mutating func replay(_ entries: [PointEntry]) {
        for entry in entries where !state.isFinished {
            log.append(entry)
            _ = apply(entry)
        }
    }

    /// Removes the last entry. False when the log is empty.
    @discardableResult
    public mutating func undo() -> Bool {
        truncate(to: log.count - 1)
    }

    /// Cuts the log back to its first entries. False when that would remove
    /// nothing.
    @discardableResult
    public mutating func truncate(to size: Int) -> Bool {
        guard size >= 0 && size < log.count else { return false }
        let kept = Array(log.prefix(size))
        self = MatchEngine(config: config, log: kept)
        return true
    }

    /// Removes the game in progress, or the game before it when the game in
    /// progress has no entry yet. False when the log is empty.
    @discardableResult
    public mutating func undoGame() -> Bool {
        truncate(to: gameStart == log.count ? previousGameStart : gameStart)
    }

    /// Gives the game in progress to a player by logging plain points for
    /// that player until it closes. False when the match is already over.
    @discardableResult
    public mutating func awardGame(to player: Player, moment: EntryMoment) -> Bool {
        let gamesBefore = state.gamesPlayed
        var isLogged = false
        while !isGameClosed(since: gamesBefore), point(.plain(player), heartRate: nil, moment: moment) != nil {
            isLogged = true
        }
        return isLogged
    }

    private func isGameClosed(since gamesBefore: Int) -> Bool {
        state.gamesPlayed != gamesBefore
    }
}
