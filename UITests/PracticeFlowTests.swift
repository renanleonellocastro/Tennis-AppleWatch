import XCTest

/// A practice: count, move to the next block, end and save.
@MainActor
final class PracticeFlowTests: XCTestCase {
    private let tennis = TennisApp()

    override func setUp() async throws {
        continueAfterFailure = false
    }

    func testCountsHitsAndMissesAndSaves() {
        tennis.launch()
        tennis.tap("home.practice")
        tennis.tap("practice.hit")
        tennis.tap("practice.hit")
        tennis.tap("practice.miss")
        XCTAssertEqual(tennis.text(of: "practice.rate"), "67%")
        tennis.tap("practice.next")
        tennis.openControls()
        tennis.confirm("practice.end")
        tennis.tap("final.save")
        XCTAssertTrue(tennis.exists("final.saved"))
    }
}
