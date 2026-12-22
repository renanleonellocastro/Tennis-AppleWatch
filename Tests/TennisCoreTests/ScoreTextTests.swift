import Testing
@testable import TennisCore

struct ScoreTextTests {
    @Test func showsTheGamesOfANewMatch() {
        #expect(ScoreText.of(ScriptedMatch().state) == "0-0")
    }

    @Test func showsClosedSetsAndTheOpenOne() {
        var match = ScriptedMatch()
        match.games(6, for: .me)
        #expect(ScoreText.of(match.state) == "6-0")
        match.play("m")
        #expect(ScoreText.of(match.state) == "6-0 0-0")
        match.play("mmm")
        #expect(ScoreText.of(match.state) == "6-0 1-0")
    }
}
