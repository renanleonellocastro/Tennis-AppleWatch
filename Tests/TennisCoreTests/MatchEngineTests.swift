import Testing
@testable import TennisCore

struct MatchEngineTests {
    private let moment = EntryMoment(clockSeconds: 5, elapsedSeconds: 6)

    @Test func refusesAnAceForTheReceiver() {
        var engine = MatchEngine(config: MatchSetup.standard.config)
        let receiverAce = engine.point(PointClaim(winner: .opponent, ending: .ace), heartRate: nil, moment: moment)
        #expect(receiverAce == nil)
        let serverAce = engine.point(PointClaim(winner: .me, ending: .ace), heartRate: nil, moment: moment)
        #expect(serverAce == .point)
    }

    @Test func refusesEntriesAfterTheMatch() {
        var match = ScriptedMatch(MatchConfig(format: .tieBreakOnly, isNoAdvantage: false, firstServer: .me))
        match.play("mmmmmmm")
        var engine = match.engine
        let lateFault = engine.fault(heartRate: nil, moment: moment)
        #expect(lateFault == nil)
        let isLateGameAwarded = engine.awardGame(to: .me, moment: moment)
        #expect(isLateGameAwarded == false)
    }

    @Test func undoReplaysTheLog() {
        var match = ScriptedMatch()
        match.play("mmmm")
        var engine = match.engine
        let isUndone = engine.undo()
        #expect(isUndone)
        #expect(engine.state.points.me == 3 && engine.state.games.me == 0)
        #expect(engine.log.count == 3)
        var fresh = MatchEngine(config: engine.config)
        let isEmptyUndone = fresh.undo()
        #expect(!isEmptyUndone)
    }

    @Test func truncateRefusesSizesThatRemoveNothing() {
        var match = ScriptedMatch()
        match.play("mo")
        var engine = match.engine
        let isTruncatedToSameSize = engine.truncate(to: 2)
        #expect(!isTruncatedToSameSize)
        let isTruncatedBelowZero = engine.truncate(to: -1)
        #expect(!isTruncatedBelowZero)
        let isTruncatedToZero = engine.truncate(to: 0)
        #expect(isTruncatedToZero)
        #expect(engine.log.isEmpty)
    }

    @Test func undoGameRemovesTheGameInProgressOrTheOneBefore() {
        var match = ScriptedMatch()
        match.play("mmmmoo")
        var engine = match.engine
        let isOpenGameUndone = engine.undoGame()
        #expect(isOpenGameUndone)
        #expect(engine.log.count == 4 && engine.state.games.me == 1)
        let isClosedGameUndone = engine.undoGame()
        #expect(isClosedGameUndone)
        #expect(engine.log.isEmpty)
        let isEmptyGameUndone = engine.undoGame()
        #expect(!isEmptyGameUndone)
    }

    @Test func awardGameLogsPlainPointsUntilTheGameCloses() {
        var match = ScriptedMatch()
        match.play("oo")
        var engine = match.engine
        let isAwarded = engine.awardGame(to: .me, moment: moment)
        #expect(isAwarded)
        #expect(engine.state.games == PlayerPair(me: 1, opponent: 0))
        #expect(engine.log.count == 6)
    }

    @Test func replayIgnoresEntriesPastTheEnd() {
        var match = ScriptedMatch(MatchConfig(format: .tieBreakOnly, isNoAdvantage: false, firstServer: .me))
        match.play("mmmmmmm")
        let extra = match.engine.log + [PointEntry.fault(heartRate: nil, moment: moment)]
        #expect(MatchEngine(config: match.engine.config, log: extra).log.count == 7)
    }
}
