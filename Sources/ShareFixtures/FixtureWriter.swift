import Foundation
import TennisCore
import TennisShare

/// Writes the fixtures of the viewer test: matches in every format and a
/// practice, each as a share link with the expected report values.
struct FixtureWriter {
    private let encoder = ShareLinkEncoder()
    private let heartSeries = (0..<40).map { HeartSample(secondsSinceStart: $0 * 5, beatsPerMinute: 110 + $0 % 30) }
    private let activity = ActivityTotals(
        start: Date(timeIntervalSince1970: 1_766_412_000), elapsedSeconds: 5_400, timerSeconds: 5_100,
        calories: 640, motion: Motion(steps: 7_200, distanceMeters: 3_100),
        heart: HeartSummary(average: 138, maximum: 181, minimum: 92))

    func matchCase(_ config: MatchConfig, detail: DetailLevel, seed: UInt64) throws -> FixtureCase {
        var match = FixtureMatch(config: config, seed: seed)
        let engine = match.play()
        let route = FixtureRoute(seed: seed).points
        let snapshot = matchSnapshot(engine, detail: detail, route: route)
        let fragment = try encoder.fragment(for: snapshot, names: ["Ana", "Bia"], language: "pt")
        return FixtureCase(
            name: "\(config.format)-\(seed)", fragment: fragment, names: ["Ana", "Bia"], language: "pt", kind: "match",
            score: ScoreText.of(engine.state), winner: engine.state.winner == .me ? "me" : "opponent",
            statistics: engine.statistics.allCounts, entries: engine.log.count, heartSeries: rows(), blocks: nil,
            route: route.map { [Double($0.secondsSinceStart), $0.latitude, $0.longitude] })
    }

    func practiceCase() throws -> FixtureCase {
        let blocks = [PracticeBlock(hits: 8, misses: 2), PracticeBlock(hits: 5, misses: 5)].enumerated().map {
            PracticeBlockRecord(block: $0.element, durationSeconds: 300 + $0.offset, motion: .unknown)
        }
        let snapshot = ShareSnapshot.practice(blocks, activity: activity, heartSeries: heartSeries)
        let fragment = try encoder.fragment(for: snapshot, names: ["Me", "Coach"], language: "en")
        return FixtureCase(
            name: "practice", fragment: fragment, names: ["Me", "Coach"], language: "en", kind: "practice",
            score: nil, winner: nil, statistics: nil, entries: nil, heartSeries: rows(),
            blocks: [[8, 2, 300], [5, 5, 301]], route: nil)
    }

    private func matchSnapshot(_ engine: MatchEngine, detail: DetailLevel, route: [RoutePoint]) -> ShareSnapshot {
        ShareSnapshot.match(record(engine, detail: detail), activity: activity, heartSeries: heartSeries, route: route)
    }

    private func record(_ engine: MatchEngine, detail: DetailLevel) -> MatchRecord {
        let setup = MatchSetup(config: engine.config, detail: detail)
        let motions = [Motion(steps: 3_000, distanceMeters: 1_200), .unknown]
        return MatchRecord(setup: setup, tags: MatchTags(surface: .clay, kind: .friendly), log: engine.log, setMotions: motions)
    }

    private func rows() -> [[Int]] {
        heartSeries.map { [$0.secondsSinceStart, $0.beatsPerMinute] }
    }
}
