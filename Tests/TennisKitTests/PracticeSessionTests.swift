import Foundation
import Testing
import TennisCore
@testable import TennisKit

@MainActor
struct PracticeSessionTests {
    private let harness = SessionHarness()

    private func practice() async throws -> PracticeSession {
        let session = PracticeSession(services: harness.services)
        try await session.start()
        return session
    }

    @Test func countsBlocksOfHitsAndMisses() async throws {
        let session = try await practice()
        session.hit()
        session.miss()
        session.undo()
        session.undo()
        session.undo()
        session.hit()
        harness.time.advance(90)
        session.nextBlock()
        session.nextBlock()
        #expect(session.log.closedBlocks == [PracticeBlock(hits: 1, misses: 0)])
        #expect(harness.haptics.played == [.point, .point, .undo, .undo, .point, .game])
        #expect(session.heartRate == 132)
    }

    @Test func pauseStopsTheCounters() async throws {
        let session = try await practice()
        session.pause()
        session.hit()
        #expect(session.log.blocks.isEmpty)
        harness.time.advance(30)
        session.resume()
        harness.time.advance(5)
        #expect(session.clockSeconds == 5)
    }

    @Test func endingAndSavingClosesTheOpenBlock() async throws {
        let session = try await practice()
        session.hit()
        session.end()
        #expect(session.isEnded)
        session.reopen()
        #expect(!session.isEnded)
        harness.time.advance(60)
        let link = await session.save(names: ["Me", "Coach"], language: "pt")
        #expect(link?.absoluteString.hasPrefix(TennisShareAddress.prefix) == true)
        #expect(harness.recorder.laps == 1)
    }

    @Test func savingWithNothingOpenAndDiscarding() async throws {
        let session = try await practice()
        let link = await session.save(names: ["A", "B"], language: "en")
        #expect(link != nil && harness.recorder.laps == 0)
        await session.discard()
        #expect(!harness.recorder.isRunning)
    }
}
