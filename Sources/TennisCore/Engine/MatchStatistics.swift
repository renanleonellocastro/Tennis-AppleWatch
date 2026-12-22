/// The numbers of a match for both players. The collector fills them in
/// entry by entry; the report only reads them.
public struct MatchStatistics: Equatable, Sendable {
    private static let percent = 100

    private var counts = Array(repeating: PlayerPair(both: 0), count: Statistic.allCases.count)
    private var run = PointRun()
    private var gameTimes = GameTimes()
    private var pointTimes = PointTimes()
    private var decidingHeartRateSum = 0
    private var decidingHeartRateSamples = 0

    public init() {}

    // MARK: Filled in by the collector

    mutating func add(_ statistic: Statistic, for player: Player) {
        counts[statistic.rawValue][player] += 1
    }

    mutating func noteRun(wonBy winner: Player) {
        run.extend(with: winner)
        let longest = counts[Statistic.longestRun.rawValue][winner]
        counts[Statistic.longestRun.rawValue][winner] = max(longest, run.length)
    }

    mutating func closeGame(at clockSeconds: Int) {
        gameTimes.closeGame(at: clockSeconds)
    }

    mutating func notePointTime(_ clockSeconds: Int) {
        pointTimes.note(clockSeconds)
    }

    mutating func addDecidingHeartRate(_ beatsPerMinute: Int) {
        decidingHeartRateSum += beatsPerMinute
        decidingHeartRateSamples += 1
    }

    // MARK: Read by the report

    public func count(_ statistic: Statistic, for player: Player) -> Int {
        counts[statistic.rawValue][player]
    }

    /// Every counter in the order of the shared data format: statistic by
    /// statistic, me and then the opponent.
    public var allCounts: [Int] {
        counts.flatMap { [$0.me, $0.opponent] }
    }

    /// Rounded to a whole percent; nil before the player has served.
    public func firstServePercent(of player: Player) -> Int? {
        let served = count(.servicePoints, for: player)
        return RoundedAverage.of(count(.firstServesIn, for: player) * Self.percent, over: served)
    }

    public func secondServePoints(of player: Player) -> Int {
        count(.servicePoints, for: player) - count(.firstServesIn, for: player)
    }

    public func breakPointsFaced(by player: Player) -> Int {
        count(.breakPointChances, for: player.opponent)
    }

    public func breakPointsSaved(by player: Player) -> Int {
        breakPointsFaced(by: player) - count(.breakPointsWon, for: player.opponent)
    }

    /// Rounded average of the finished games, tie breaks included.
    public var averageGameSeconds: Int? {
        RoundedAverage.of(gameTimes.totalSeconds, over: gameTimes.count)
    }

    public var longestGameSeconds: Int? {
        gameTimes.count == 0 ? nil : gameTimes.longestSeconds
    }

    /// Nil until two points were played.
    public var averageSecondsBetweenPoints: Double? {
        guard pointTimes.count >= 2 else { return nil }
        return Double(pointTimes.lastSeconds - pointTimes.firstSeconds) / Double(pointTimes.count - 1)
    }

    /// Average over the break, set and match points that carried a heart
    /// rate; nil when none did.
    public var averageDecidingHeartRate: Int? {
        RoundedAverage.of(decidingHeartRateSum, over: decidingHeartRateSamples)
    }
}
