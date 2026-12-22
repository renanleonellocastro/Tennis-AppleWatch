import SwiftUI

/// The entry point of the watch app.
@main
struct TennisApp: App {
    @StateObject private var environment = AppEnvironment.make()

    var body: some Scene {
        WindowGroup {
            RootView(environment: environment)
        }
    }
}
