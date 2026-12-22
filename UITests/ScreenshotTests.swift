import XCTest

/// Takes the screenshots of the README and the store. It runs only when
/// `make screenshots` passes a folder and a language.
@MainActor
final class ScreenshotTests: XCTestCase {
    private let tennis = TennisApp()

    func testTakesScreenshots() throws {
        let environment = ProcessInfo.processInfo.environment
        guard let folder = environment["SCREENSHOT_DIR"], let language = environment["SCREENSHOT_LANG"],
              let prefix = environment["SCREENSHOT_PREFIX"] else { throw XCTSkip("no screenshot folder") }
        let shooter = ScreenShooter(tennis: tennis, folder: folder, prefix: prefix, language: language)
        ["match", "breakPoint", "ending", "outSide", "final", "practice"].forEach(shooter.shootScene)
        shooter.shootReport()
        shooter.shootHome()
    }
}
