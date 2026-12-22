import Testing
import TennisCore
import TennisShare
@testable import TennisKit

@MainActor
struct PresentationTests {
    private func state(_ script: String, format: MatchFormat = .bestOfThree) -> MatchState {
        var engine = MatchEngine(config: MatchConfig(format: format, isNoAdvantage: false, firstServer: .me))
        for letter in script {
            _ = engine.point(.plain(letter == "m" ? .me : .opponent), heartRate: nil, moment: .start)
        }
        return engine.state
    }

    @Test func pressureNamesTheBiggestPoint() {
        #expect(PressureLabel.of(state("ooo")) == PressureLabel(kind: .breakPoint, holder: .opponent))
        #expect(PressureLabel.of(state(String(repeating: "m", count: 23))) == PressureLabel(kind: .setPoint, holder: .me))
        #expect(PressureLabel.of(state("mmmmmm", format: .tieBreakOnly)) == PressureLabel(kind: .matchPoint, holder: .me))
        #expect(PressureLabel.of(state("")) == nil)
    }

    @Test func scoreboardShowsAdvantageAndTheEnds() {
        let board = Scoreboard(state: state("mmmooom"))
        #expect(board.points == PlayerPair(me: "AD", opponent: "40"))
        #expect(board.sets == [PlayerPair(both: 0)])
        #expect(board.server == .me && !board.isSecondServe && board.serveSide == .ad && board.nearPlayer == .me)
        let finished = Scoreboard(state: state("mmmmmmm", format: .tieBreakOnly))
        #expect(finished.sets == [PlayerPair(me: 1, opponent: 0)])
        #expect(Scoreboard(state: state("mmmm")).nearPlayer == .opponent)
    }

    @Test func endingMenuOffersTheAceOnlyToTheServer() {
        #expect(EndingMenu.endings(winner: .me, server: .me) == [.errorOut, .errorNet, .winner, .ace])
        #expect(EndingMenu.endings(winner: .me, server: .opponent) == [.errorOut, .errorNet, .winner])
        #expect(EndingMenu.author(of: .errorNet, winner: .me) == .opponent)
        #expect(EndingMenu.author(of: .ace, winner: .me) == .me)
        #expect(EndingMenu.outSides.count == 4)
    }

    @Test func optionTextsCoverEveryChoice() {
        #expect(MatchFormat.allCases.map(OptionText.of) == [.formatBestOfThree, .formatMatchTieBreak, .formatOneSet,
                                                             .formatProSet, .formatTieBreakOnly])
        #expect(OptionText.of(DetailLevel.simple) == .detailSimple && OptionText.of(DetailLevel.detailed) == .detailDetailed)
        #expect(OptionText.of(Player.me) == .playerMe && OptionText.of(Player.opponent) == .playerOpponent)
        #expect(Surface.allCases.map(OptionText.of).count == 4 && MatchKind.allCases.map(OptionText.of).count == 3)
        #expect(Ending.allCases.map(OptionText.of).last == .endingOut && OutSide.allCases.map(OptionText.of).last == .outOwnSide)
        #expect([PressureLabel.Kind.breakPoint, .setPoint, .matchPoint].map(OptionText.of) == [.breakPoint, .setPoint, .matchPoint])
        #expect([MatchNotice.game, .set, .changeEnds].map(OptionText.of) == [.noticeGame, .noticeSet, .noticeChangeEnds])
    }

    @Test func clockTextShowsHoursOnlyWhenNeeded() {
        #expect(ClockText.of(309) == "5:09")
        #expect(ClockText.of(3_909) == "1:05:09")
    }
}
