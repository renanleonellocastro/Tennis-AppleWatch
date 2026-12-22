import SwiftUI

/// The entry point of the watch app.
@main
struct TennisApp: App {
    @State private var environment = AppEnvironment.make()

    var body: some Scene {
        WindowGroup {
            RootView(environment: environment)
        }
    }
}
