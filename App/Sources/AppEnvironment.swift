import Combine
import Foundation
import TennisKit

/// The composition root: it picks the real edges on a watch and the
/// simulated recorder for the user interface tests, then builds sessions.
@MainActor
final class AppEnvironment: ObservableObject {
    let services: SessionServices
    let preferences: any PreferenceStore
    let launch: LaunchOptions
    @Published var route = Route.home

    init(services: SessionServices, preferences: any PreferenceStore, launch: LaunchOptions) {
        self.services = services
        self.preferences = preferences
        self.launch = launch
    }

    static func make(arguments: [String] = ProcessInfo.processInfo.arguments) -> AppEnvironment {
        let launch = LaunchOptions(arguments: arguments)
        let folder = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let store = FileMatchStore(file: folder.appendingPathComponent(launch.storeName))
        let services = SessionServices(recorder: launch.makeRecorder(), store: store, haptics: WatchHaptics(),
                                       time: SystemTime())
        return AppEnvironment(services: services, preferences: launch.makePreferences(), launch: launch)
    }
}
