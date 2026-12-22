import Testing
@testable import TennisCore

struct StatisticsTests {
    private func entry(_ winner: Player, _ ending: Ending, at seconds: Int) -> (PointClaim, EntryMoment) {
        (PointClaim(winner: winner, ending: ending), EntryMoment(clockSeconds: seconds, elapsedSeconds: seconds))
    }

    @Test func countsServeNumbers() {
        var match = ScriptedMatch()
        match.play("mfmffm")
        let statistics = match.engine.statistics
        #expect(statistics.count(.servicePoints, for: .me) == 4)
        #expect(statistics.count(.firstServesIn, for: .me) == 2)
        #expect(statistics.count(.secondServePointsWon, for: .me) == 1)
        #expect(statistics.count(.doubleFaults, for: .me) == 1)
        #expect(statistics.firstServePercent(of: .me) == 50)
        #expect(statistics.firstServePercent(of: .opponent) == nil)
        #expect(statistics.secondServePoints(of: .me) == 2)
    }

    @Test func creditsEndingsToTheirAuthor() {
        var engine = MatchEngine(config: MatchSetup.standard.config)
        for (claim, moment) in [entry(.me, .ace, at: 1), entry(.me, .errorOut, at: 2), entry(.opponent, .errorNet, at: 3),
                                entry(.opponent, .winner, at: 4), entry(.me, .none, at: 5)] {
            _ = engine.point(claim, heartRate: nil, moment: moment)
        }
        let statistics = engine.statistics
        #expect(statistics.count(.aces, for: .me) == 1)
        #expect(statistics.count(.errorsOut, for: .opponent) == 1)
        #expect(statistics.count(.errorsNet, for: .me) == 1)
        #expect(statistics.count(.winners, for: .opponent) == 1)
        #expect(Statistic.counting(.none) == nil)
    }

    @Test func countsBreakPointsHoldsAndRuns() {
        var match = ScriptedMatch()
        match.play("oooo")
        match.play("mmm")
        let statistics = match.engine.statistics
        #expect(statistics.count(.breakPointChances, for: .opponent) == 1)
        #expect(statistics.count(.breakPointsWon, for: .opponent) == 1)
        #expect(statistics.breakPointsFaced(by: .me) == 1)
        #expect(statistics.breakPointsSaved(by: .me) == 0)
        #expect(statistics.count(.serviceGamesPlayed, for: .me) == 1)
        #expect(statistics.count(.serviceGamesWon, for: .me) == 0)
        #expect(statistics.count(.longestRun, for: .opponent) == 4)
        #expect(statistics.count(.longestRun, for: .me) == 3)
        #expect(statistics.allCounts.count == 30)
    }

    @Test func countsHoldsButNotTieBreakGames() {
        var match = ScriptedMatch(MatchConfig(format: .tieBreakOnly, isNoAdvantage: false, firstServer: .me))
        match.play("mmmmmmm")
        #expect(match.engine.statistics.count(.serviceGamesPlayed, for: .me) == 0)
        var hold = ScriptedMatch()
        hold.games(1, for: .me)
        #expect(hold.engine.statistics.count(.serviceGamesWon, for: .me) == 1)
    }

    @Test func measuresTimesAndHeartRateOnKeyPoints() {
        var match = ScriptedMatch()
        #expect(match.engine.statistics.averageSecondsBetweenPoints == nil)
        #expect(match.engine.statistics.averageGameSeconds == nil)
        #expect(match.engine.statistics.longestGameSeconds == nil)
        match.play("ooo")
        match.play("m", heartRate: 150)
        match.play("o", heartRate: 170)
        let statistics = match.engine.statistics
        #expect(statistics.averageSecondsBetweenPoints == 10)
        #expect(statistics.averageGameSeconds == 50)
        #expect(statistics.longestGameSeconds == 50)
        #expect(statistics.averageDecidingHeartRate == 160)
    }
}
