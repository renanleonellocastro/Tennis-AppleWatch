import XCTest

/// Opens each scene in one language and writes its screenshot as a PNG.
@MainActor
struct ScreenShooter {
    let tennis: TennisApp
    let folder: String
    let prefix: String
    let language: String

    private var languageArguments: [String] {
        ["-AppleLanguages", "(\(language))", "-AppleLocale", language]
    }

    func shootScene(_ scene: String) {
        tennis.launch(["-demo", scene] + languageArguments)
        _ = tennis.app.buttons.firstMatch.waitForExistence(timeout: 10)
        write(scene)
    }

    func shootReport() {
        tennis.launch(["-demo", "final"] + languageArguments)
        tennis.tap("final.statistics")
        write("report")
    }

    func shootHome() {
        tennis.launch(languageArguments)
        tennis.tap("home.startMatch")
        write("setup")
    }

    private func write(_ name: String) {
        sleep(1)
        let path = "\(folder)/\(prefix)-\(name).png"
        XCTAssertNoThrow(try XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: path)))
    }
}
