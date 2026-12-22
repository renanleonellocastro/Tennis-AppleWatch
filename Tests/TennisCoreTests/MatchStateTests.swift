import Testing
@testable import TennisCore

struct MatchStateTests {
    @Test func countsPointsLikeATennisScoreboard() {
        var match = ScriptedMatch()
        match.play("mmo")
        #expect(match.state.displayPoints(of: .me) == 30)
        #expect(match.state.displayPoints(of: .opponent) == 15)
        match.play("oom")
        #expect(match.state.displayPoints(of: .me) == 40)
        match.play("m")
        #expect(match.state.displayPoints(of: .me) == MatchState.displayAdvantage)
        #expect(match.state.displayPoints(of: .opponent) == 40)
        match.play("m")
        #expect(match.state.games == PlayerPair(me: 1, opponent: 0))
    }

    @Test func noAdvantageDecidesAtDeuce() {
        var match = ScriptedMatch(MatchConfig(format: .oneSet, isNoAdvantage: true, firstServer: .me))
        match.play("mmmooo")
        #expect(match.state.hasGamePoint(.me) && match.state.hasGamePoint(.opponent))
        match.play("o")
        #expect(match.state.games == PlayerPair(me: 0, opponent: 1))
    }

    @Test func firstFaultIsASecondServeAndTheSecondADoubleFault() {
        var match = ScriptedMatch()
        match.play("f")
        #expect(match.state.isSecondServe)
        match.play("f")
        #expect(!match.state.isSecondServe)
        #expect(match.state.points == PlayerPair(me: 0, opponent: 1))
    }

    @Test func serveAlternatesEveryGameAndChangesEndsAfterOddGames() {
        var match = ScriptedMatch()
        #expect(match.state.server == .me && match.state.receiver == .opponent)
        #expect(match.state.serveSide == .deuce)
        match.games(1, for: .me)
        #expect(match.state.server == .opponent)
        #expect(match.state.isChangeOfEndsDue)
        #expect(match.state.end(of: .me) == .far && match.state.end(of: .opponent) == .near)
        match.play("m")
        #expect(!match.state.isChangeOfEndsDue)
        #expect(match.state.serveSide == .ad)
    }

    @Test func setGoesToTieBreakAtSixAll() {
        var match = ScriptedMatch()
        for _ in 0..<6 {
            match.games(1, for: .me)
            match.games(1, for: .opponent)
        }
        #expect(match.state.isTieBreak)
        #expect(match.state.hasSetPoint(.me) == false)
        match.play("m")
        #expect(match.state.server == .opponent)
        #expect(match.state.displayPoints(of: .me) == 1)
        match.play("mmmmm")
        #expect(match.state.isChangeOfEndsDue)
        match.play("ooooom")
        #expect(match.state.setScores.first?.tieBreakPoints == PlayerPair(me: 7, opponent: 5))
        #expect(ScoreText.setText(match.state.setScores[0]) == "7-6(7-5)")
    }

    @Test func setNeedsTwoClearGames() {
        var match = ScriptedMatch()
        match.games(5, for: .me)
        match.games(5, for: .opponent)
        match.games(1, for: .me)
        #expect(match.state.sets == PlayerPair(both: 0))
        match.games(1, for: .me)
        #expect(match.state.sets == PlayerPair(me: 1, opponent: 0))
        #expect(match.state.setScores[0].tieBreakPoints == nil)
    }

    @Test func matchEndsWithTheWinner() {
        var match = ScriptedMatch()
        match.games(6, for: .me)
        match.games(5, for: .me)
        #expect(match.state.hasMatchPoint(.me) == false)
        match.play("mmm")
        #expect(match.state.hasMatchPoint(.me))
        match.play("m")
        #expect(match.state.isFinished && match.state.winner == .me)
        #expect(!match.state.hasGamePoint(.me))
        #expect(!match.state.isChangeOfEndsDue)
    }

    @Test func matchTieBreakReplacesTheThirdSet() {
        var match = ScriptedMatch(MatchConfig(format: .bestOfThreeMatchTieBreak, isNoAdvantage: false, firstServer: .me))
        match.games(6, for: .me)
        match.games(6, for: .opponent)
        #expect(match.state.isTieBreak)
        match.play(String(repeating: "m", count: 9))
        #expect(!match.state.isFinished)
        match.play("m")
        #expect(match.state.winner == .me)
        #expect(ScoreText.of(match.state) == "6-0 0-6 1-0(10-0)")
    }

    @Test func pressureFlagsNameBreakAndSetPoints() {
        var match = ScriptedMatch()
        match.play("ooo")
        #expect(match.state.hasBreakPoint(.opponent))
        #expect(!match.state.hasBreakPoint(.me))
        #expect(match.state.isDecidingPoint)
        var setPoint = ScriptedMatch()
        setPoint.games(5, for: .me)
        setPoint.play("mmm")
        #expect(setPoint.state.hasSetPoint(.me) && setPoint.state.isDecidingPoint)
        #expect(!ScriptedMatch().state.isDecidingPoint)
    }

    @Test func tieBreakOnlyIsOneTieBreakToSeven() {
        var match = ScriptedMatch(MatchConfig(format: .tieBreakOnly, isNoAdvantage: false, firstServer: .opponent))
        #expect(match.state.isTieBreak)
        #expect(!match.state.hasBreakPoint(.me))
        match.play("ooooooo")
        #expect(match.state.winner == .opponent)
        #expect(match.state.gamesPlayed == 1)
    }
}
