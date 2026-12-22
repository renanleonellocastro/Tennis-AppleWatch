import XCTest

/// A match from the home screen to the share link, on the simulated recorder.
@MainActor
final class MatchFlowTests: XCTestCase {
    private let tennis = TennisApp()

    override func setUp() async throws {
        continueAfterFailure = false
    }

    func testScoresAPointWithItsEnding() {
        startDetailedMatch()
        tennis.tap("score.me")
        tennis.tap("ending.winner")
        XCTAssertEqual(tennis.text(of: "score.me"), "ME, 15")
    }

    func testFaultShowsTheSecondServeAndUndoTakesItBack() {
        startDetailedMatch()
        tennis.tap("control.fault")
        XCTAssertTrue(tennis.exists("score.secondServe"))
        tennis.openControls()
        tennis.tap("control.undo")
        XCTAssertTrue(tennis.exists("score.serveBall"))
    }

    func testAnOutAsksWhereTheBallWent() {
        startDetailedMatch()
        tennis.tap("score.opponent")
        tennis.tap("ending.out")
        tennis.tap("out.long")
        XCTAssertEqual(tennis.text(of: "score.opponent"), "OPP, 15")
    }

    func testEndingAMatchSavesItAndOffersTheLink() {
        startDetailedMatch()
        tennis.openControls()
        tennis.confirm("menu.endMatch")
        XCTAssertEqual(tennis.text(of: "final.result"), "Match ended")
        tennis.tap("final.save")
        tennis.tap("final.save")
        XCTAssertTrue(tennis.exists("final.saved"))
        XCTAssertTrue(tennis.exists("final.shareReport"))
    }

    private func startDetailedMatch() {
        tennis.launch()
        tennis.open("home.startMatch", showing: "setup.start")
        tennis.open("setup.start", showing: "score.me")
        XCTAssertTrue(tennis.exists("score.me"))
    }
}
