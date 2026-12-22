import XCTest

/// The app under test with the steps the tests share. It starts with the
/// simulated workout recorder and a clean slate.
@MainActor
struct TennisApp {
    let app = XCUIApplication()

    func launch(_ arguments: [String] = []) {
        app.launchArguments = ["-uiTesting"] + arguments
        app.launch()
    }

    func tap(_ identifier: String) {
        let element = app.descendants(matching: .any)[identifier].firstMatch
        XCTAssertTrue(element.waitForExistence(timeout: 10), "missing \(identifier)")
        element.tap()
    }

    func text(of identifier: String) -> String {
        let element = app.descendants(matching: .any)[identifier].firstMatch
        XCTAssertTrue(element.waitForExistence(timeout: 10), "missing \(identifier)")
        return element.label
    }

    func exists(_ identifier: String) -> Bool {
        app.descendants(matching: .any)[identifier].firstMatch.waitForExistence(timeout: 10)
    }

    /// Opens the controls page, one swipe right of the score.
    func openControls() {
        app.swipeRight()
    }

    /// Answers yes to the question the button asks first.
    func confirm(_ identifier: String) {
        tap(identifier)
        let button = app.tables.buttons.firstMatch
        XCTAssertTrue(button.waitForExistence(timeout: 10), "no confirmation for \(identifier)")
        button.tap()
    }
}
