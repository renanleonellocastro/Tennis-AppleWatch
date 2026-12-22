import TennisCore

/// Builds the pages of the report from a match: score, serve, point endings
/// (detailed mode only), pressure, time and body.
public struct ReportBuilder {
    public static let missing = "--"

    private let engine: MatchEngine
    private let clockSeconds: Int
    private let body: BodyReading

    public init(engine: MatchEngine, clockSeconds: Int, body: BodyReading) {
        self.engine = engine
        self.clockSeconds = clockSeconds
        self.body = body
    }

    public func pages(isDetailed: Bool) -> [ReportPage] {
        let endings = isDetailed ? [compare(.reportEndings, endingRows)] : []
        return [scorePage, compare(.reportServe, serveRows)] + endings
            + [compare(.reportPressure, pressureRows), timePage, bodyPage]
    }

    private func compare(_ title: TextKey, _ rows: (PlayerValues) -> [(TextKey, String)]) -> ReportPage {
        let mine = rows(values(.me))
        let theirs = rows(values(.opponent))
        let merged = zip(mine, theirs).map { ReportRow(.text($0.0), [$0.1, $1.1]) }
        return ReportPage(title: title, rows: merged, comparesPlayers: true)
    }

    private func values(_ player: Player) -> PlayerValues {
        PlayerValues(statistics: engine.statistics, player: player)
    }

    private func serveRows(_ values: PlayerValues) -> [(TextKey, String)] {
        [(.reportFirstIn, values.firstIn), (.reportFirstWon, values.ratio(.firstServePointsWon, of: .firstServesIn)),
         (.reportSecondWon, values.secondWon), (.reportDoubleFaults, values.count(.doubleFaults))]
    }

    private func endingRows(_ values: PlayerValues) -> [(TextKey, String)] {
        [(.reportAces, values.count(.aces)), (.reportWinners, values.count(.winners)),
         (.reportNetErrors, values.count(.errorsNet)), (.reportOutErrors, values.count(.errorsOut))]
    }

    private func pressureRows(_ values: PlayerValues) -> [(TextKey, String)] {
        [(.reportBreaks, values.ratio(.breakPointsWon, of: .breakPointChances)), (.reportSaved, values.saved),
         (.reportHolds, values.ratio(.serviceGamesWon, of: .serviceGamesPlayed)),
         (.reportBestRun, values.count(.longestRun))]
    }

    private var scorePage: ReportPage {
        let state = engine.state
        let open = ScoreText.hasOpenSet(state) ? [SetCell.open(state.games)] : []
        let cells = state.setScores.map(SetCell.closed) + open
        let sets = cells.enumerated().map { ReportRow(.set($0.offset + 1), $0.element.texts) }
        let points = ReportRow(.text(.reportPoints), [.me, .opponent].map { values($0).count(.pointsWon) })
        return ReportPage(title: .reportScore, rows: sets + [points], comparesPlayers: true)
    }

    private var timePage: ReportPage {
        let statistics = engine.statistics
        let perPoint = statistics.averageSecondsBetweenPoints.map { Int($0.rounded()) }
        let rows = [(TextKey.reportMatchTime, Optional(clockSeconds)), (.reportAverageGame, statistics.averageGameSeconds),
                    (.reportLongestGame, statistics.longestGameSeconds), (.reportPerPoint, perPoint)]
        return single(.reportTime, rows.map { ($0.0, $0.1.map(ClockText.of)) })
    }

    private var bodyPage: ReportPage {
        let rows = [(TextKey.reportAverageHeartRate, body.averageHeartRate), (.reportMaxHeartRate, body.maxHeartRate),
                    (.reportKeyPointsHeartRate, engine.statistics.averageDecidingHeartRate), (.reportCalories, body.calories)]
        return single(.reportBody, rows.map { ($0.0, $0.1.map { "\($0)" }) })
    }

    private func single(_ title: TextKey, _ rows: [(TextKey, String?)]) -> ReportPage {
        let built = rows.map { ReportRow(.text($0.0), [$0.1 ?? Self.missing]) }
        return ReportPage(title: title, rows: built, comparesPlayers: false)
    }
}
