import Foundation
import Testing
import TennisCore
import TennisShare
@testable import TennisKit

@MainActor
struct EdgeCaseTests {
    private let harness = SessionHarness()

    @Test func clockStandsStillDuringAPause() {
        var clock = MatchClock()
        let start = Date(timeIntervalSince1970: 0)
        clock.start(at: start)
        clock.pause(at: start.addingTimeInterval(10))
        #expect(clock.moment(at: start.addingTimeInterval(25)) == EntryMoment(clockSeconds: 10, elapsedSeconds: 25))
        clock.resume(at: start.addingTimeInterval(30))
        clock.resume(at: start.addingTimeInterval(31))
        #expect(clock.moment(at: start.addingTimeInterval(40)).clockSeconds == 20)
    }

    @Test func aRefusedAceLogsNothing() async throws {
        let session = try await harness.match(.detailed)
        session.scorePoint(for: .opponent)
        session.chooseEnding(.ace)
        #expect(session.engine.log.isEmpty && harness.haptics.played.isEmpty)
    }

    @Test func aFinishedStoredMatchOpensOnTheFinalScore() async throws {
        let session = try await harness.match(format: .tieBreakOnly)
        harness.play("mmmmmm", on: session)
        session.awardGame(to: .me)
        #expect(session.phase == .finished)
        let config = MatchConfig(format: .oneSet, isNoAdvantage: false, firstServer: .me)
        var engine = MatchEngine(config: config)
        for _ in 0..<24 { _ = engine.point(.plain(.me), heartRate: nil, moment: .start) }
        let saved = SavedMatch(setup: MatchSetup(config: config, detail: .simple), log: engine.log,
                               setMotions: [StoredMotion(Motion(steps: 5, distanceMeters: 6))])
        let resumed = MatchSession(setup: saved.setup, resuming: saved, services: harness.services)
        #expect(resumed.phase == .finished)
        let link = await resumed.save(tags: MatchTags(), names: ["A", "B"], language: "en")
        #expect(link != nil)
    }

    @Test func motionWithoutStepsStaysUnknown() {
        var tracker = SetMotionTracker(sets: [])
        tracker.closeSet(total: Motion(steps: nil, distanceMeters: 30))
        #expect(tracker.sets == [Motion(steps: nil, distanceMeters: 30)])
    }

    @Test func reportOfAFinishedMatchHasNoOpenSet() {
        var engine = MatchEngine(config: MatchConfig(format: .oneSet, isNoAdvantage: false, firstServer: .me))
        for _ in 0..<24 { _ = engine.point(.plain(.opponent), heartRate: nil, moment: .start) }
        let body = BodyReading(averageHeartRate: nil, maxHeartRate: nil, calories: nil)
        let pages = ReportBuilder(engine: engine, clockSeconds: 0, body: body).pages(isDetailed: false)
        #expect(pages[0].rows.first == ReportRow(.set(1), ["0", "6"]))
        #expect(pages[0].rows.count == 2)
    }
}
