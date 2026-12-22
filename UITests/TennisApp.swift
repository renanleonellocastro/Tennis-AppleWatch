import XCTest

/// The app under test with the steps the tests share. It starts with the
/// simulated workout recorder and a clean slate.
@MainActor
struct TennisApp {
    /// Generous, because the first launch on a slow CI runner takes a while.
    private static let timeout: TimeInterval = 30

    let app = XCUIApplication()

    func launch(_ arguments: [String] = []) {
        app.launchArguments = ["-uiTesting"] + arguments
        app.launch()
    }

    func tap(_ identifier: String) {
        let element = app.descendants(matching: .any)[identifier].firstMatch
        XCTAssertTrue(element.waitForExistence(timeout: Self.timeout), "missing \(identifier)")
        element.tap()
    }

    /// Taps a button that opens a new screen, once more if a slow runner
    /// swallowed the first tap while the screen was still settling.
    func open(_ identifier: String, showing next: String) {
        tap(identifier)
        let screen = app.descendants(matching: .any)[next].firstMatch
        if !screen.waitForExistence(timeout: Self.timeout / 2) {
            tap(identifier)
        }
    }

    func text(of identifier: String) -> String {
        let element = app.descendants(matching: .any)[identifier].firstMatch
        XCTAssertTrue(element.waitForExistence(timeout: Self.timeout), "missing \(identifier)")
        return element.label
    }

    func exists(_ identifier: String) -> Bool {
        app.descendants(matching: .any)[identifier].firstMatch.waitForExistence(timeout: Self.timeout)
    }

    /// Opens the controls page, one swipe right of the score.
    func openControls() {
        app.swipeRight()
    }

    /// Answers yes to the question the button asks first.
    func confirm(_ identifier: String) {
        tap(identifier)
        let button = app.tables.buttons.firstMatch
        XCTAssertTrue(button.waitForExistence(timeout: Self.timeout), "no confirmation for \(identifier)")
        button.tap()
    }
}
