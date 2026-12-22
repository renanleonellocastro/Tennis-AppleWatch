import Foundation
import TennisKit

/// What the launch arguments ask for. `-uiTesting` swaps Apple Health for the
/// simulated recorder and starts from a clean slate; `-demo <scene>` opens a
/// made up match for the screenshots.
struct LaunchOptions {
    let isTesting: Bool
    let demoScene: DemoScene?

    init(arguments: [String]) {
        isTesting = arguments.contains("-uiTesting")
        let demoName = arguments.firstIndex(of: "-demo").flatMap { arguments.indices.contains($0 + 1) ? arguments[$0 + 1] : nil }
        demoScene = demoName.flatMap(DemoScene.init(rawValue:))
    }

    var isSimulated: Bool {
        isTesting || demoScene != nil
    }

    var storeName: String {
        isSimulated ? "test-match.json" : "match.json"
    }

    @MainActor
    func makeRecorder() -> any WorkoutRecorder {
        isSimulated ? SimulatedWorkoutRecorder() : HealthWorkoutRecorder()
    }

    func makePreferences() -> any PreferenceStore {
        guard isSimulated, let defaults = UserDefaults(suiteName: "tests") else { return DefaultsPreferenceStore() }
        defaults.removePersistentDomain(forName: "tests")
        return DefaultsPreferenceStore(defaults: defaults)
    }
}
