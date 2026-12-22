import Testing
@testable import TennisCore

struct ModelTests {
    @Test func playersKnowTheirOpponent() {
        #expect(Player.me.opponent == .opponent)
        #expect(Player.opponent.opponent == .me)
    }

    @Test func pairReadsAndWritesByPlayer() {
        var pair = PlayerPair(both: 0)
        pair[.me] = 3
        pair[.opponent] = 5
        #expect(pair == PlayerPair(me: 3, opponent: 5))
        #expect(pair[.me] == 3 && pair[.opponent] == 5)
    }

    @Test func onlyNetAndOutAreErrors() {
        #expect(Ending.allCases.filter(\.isError) == [.errorNet, .errorOut])
    }

    @Test func resultCodesFollowTheDataFormat() {
        #expect(PointResult.fault.code == 0)
        #expect(PointResult.point(.me).code == 1)
        #expect(PointResult.point(.opponent).code == 2)
    }

    @Test func outSideIsKeptOnlyForABallOut() {
        let out = PointEntry(result: .point(.me), ending: .errorOut, outSide: .long, heartRate: nil, moment: .start)
        let net = PointEntry(result: .point(.me), ending: .errorNet, outSide: .long, heartRate: nil, moment: .start)
        #expect(out.outSide == .long)
        #expect(net.outSide == .unknown)
        #expect(PointEntry.fault(heartRate: 120, moment: .start).isFault)
    }

    @Test func presetsCarryTheirRules() {
        #expect(MatchFormat.bestOfThree.rules == MatchRules(setsToWin: 2, gamesPerSet: 6, tieBreakPoints: 7, matchTieBreakPoints: 0))
        #expect(MatchFormat.bestOfThreeMatchTieBreak.rules.matchTieBreakPoints == 10)
        #expect(MatchFormat.oneSet.rules.setsToWin == 1)
        #expect(MatchFormat.proSet.rules.gamesPerSet == 8)
        #expect(MatchFormat.tieBreakOnly.rules.gamesPerSet == 0)
    }

    @Test func configRotatesTheServeAndSetsTheMargin() {
        let config = MatchConfig(format: .oneSet, isNoAdvantage: true, firstServer: .opponent)
        #expect(config.server(atTurn: 0) == .opponent)
        #expect(config.server(atTurn: 1) == .me)
        #expect(config.gameWinMargin == 1)
        #expect(MatchSetup.standard.config.gameWinMargin == 2)
        #expect(config.rules == MatchFormat.oneSet.rules)
    }

    @Test func tagsStartNotSet() {
        #expect(MatchTags() == MatchTags(surface: .notSet, kind: .notSet))
    }
}
