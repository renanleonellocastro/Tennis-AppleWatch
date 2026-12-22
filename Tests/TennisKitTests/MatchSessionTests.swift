import Foundation
import Testing
import TennisCore
@testable import TennisKit

@MainActor
struct MatchSessionTests {
    private let harness = SessionHarness()

    @Test func simpleModeScoresWithOneTap() async throws {
        let session = try await harness.match()
        harness.play("mmo", on: session)
        #expect(session.scoreboard.points == PlayerPair(me: "30", opponent: "15"))
        #expect(harness.store.saved?.log.count == 3)
        #expect(harness.haptics.played == [.point, .point, .point])
        #expect(session.engine.log.last?.moment == EntryMoment(clockSeconds: 30, elapsedSeconds: 30))
        #expect(session.heartRate == 132)
    }

    @Test func detailedModeAsksHowAndWhere() async throws {
        let session = try await harness.match(.detailed)
        session.scorePoint(for: .me)
        #expect(session.phase == .choosingEnding(.me))
        session.chooseEnding(.errorOut)
        #expect(session.phase == .choosingOutSide(.me))
        session.goBack()
        #expect(session.phase == .choosingEnding(.me))
        session.chooseEnding(.errorOut)
        session.chooseOutSide(.wideRight)
        #expect(session.engine.log.last?.outSide == .wideRight)
        #expect(session.phase == .playing)
    }

    @Test func detailedModeLogsOtherEndingsAndCanCancel() async throws {
        let session = try await harness.match(.detailed)
        session.scorePoint(for: .opponent)
        session.goBack()
        #expect(session.phase == .playing && session.engine.log.isEmpty)
        session.goBack()
        session.chooseEnding(.ace)
        session.chooseOutSide(.long)
        session.scorePoint(for: .me)
        session.chooseEnding(.ace)
        #expect(session.engine.log.last?.ending == .ace)
    }

    @Test func faultsAndNoticesFollowTheScore() async throws {
        let session = try await harness.match()
        harness.play("ff", on: session)
        #expect(harness.haptics.played == [.fault, .point])
        harness.play("ooo", on: session)
        #expect(session.notice == .changeEnds)
        harness.play("mmmm", on: session)
        #expect(session.notice == .game)
        #expect(session.scoreboard.pressure == nil)
    }

    @Test func setsCloseALapAndKeepTheirMotion() async throws {
        let session = try await harness.match()
        harness.play(String(repeating: "mmmm", count: 6), on: session)
        #expect(harness.recorder.laps == 1)
        #expect(harness.store.saved?.setMotions == [StoredMotion(.init(steps: 2_000, distanceMeters: 1_200))])
        #expect(harness.haptics.played.last == .set)
        session.undo()
        #expect(harness.store.saved?.setMotions.isEmpty == true)
    }

    @Test func correctionsReplayTheLog() async throws {
        let session = try await harness.match()
        harness.play("mmoo", on: session)
        session.undoGame()
        #expect(session.engine.log.isEmpty)
        session.undo()
        #expect(harness.haptics.played.filter { $0 == .undo }.count == 1)
        session.awardGame(to: .opponent)
        #expect(session.scoreboard.sets.last == PlayerPair(me: 0, opponent: 1))
        #expect(harness.haptics.played.last == .undo)
    }

    @Test func pauseStopsTheClockAndTheTaps() async throws {
        let session = try await harness.match()
        session.pause()
        harness.time.advance(100)
        harness.play("mf", on: session)
        #expect(session.engine.log.isEmpty)
        session.resume()
        harness.play("m", on: session)
        #expect(session.engine.log.last?.moment == EntryMoment(clockSeconds: 10, elapsedSeconds: 130))
        #expect(harness.recorder.isRunning)
    }

    @Test func aDecidedMatchFinishesAndReopensWithoutItsLastPoint() async throws {
        let session = try await harness.match(format: .tieBreakOnly)
        harness.play("mmmmmmm", on: session)
        #expect(session.phase == .finished && harness.haptics.played.last == .matchOver)
        session.reopen()
        #expect(session.phase == .playing && session.engine.log.count == 6)
        session.end()
        #expect(session.phase == .finished)
        session.reopen()
        #expect(session.engine.log.count == 6)
    }

    @Test func savingBuildsTheShareLink() async throws {
        let session = try await harness.match()
        harness.play("mmmm", on: session)
        let link = await session.save(tags: MatchTags(surface: .hard), names: ["Ana", "Bia"], language: "en")
        #expect(link?.absoluteString.hasPrefix(TennisShareAddress.prefix) == true)
        #expect(harness.recorder.savedMetadata == ["TennisFinalScore": "1-0"])
        #expect(harness.store.saved == nil)
    }

    @Test func discardingForgetsTheMatch() async throws {
        let session = try await harness.match()
        harness.play("m", on: session)
        await session.discard()
        #expect(harness.store.saved == nil && !harness.recorder.isRunning)
    }

    @Test func aStoredMatchResumesWhereItStopped() async throws {
        let session = try await harness.match()
        harness.play("mmmmo", on: session)
        let saved = try #require(harness.store.saved)
        let resumed = MatchSession(setup: saved.setup, resuming: saved, services: harness.services)
        #expect(resumed.scoreboard.points == PlayerPair(me: "0", opponent: "15"))
        #expect(resumed.moment.clockSeconds == 50)
        let finished = SavedMatch(setup: saved.setup, log: [], setMotions: [])
        #expect(MatchSession(setup: saved.setup, resuming: finished, services: harness.services).phase == .playing)
    }
}
