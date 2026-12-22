import SwiftUI

/// Shows the screen of the current route.
struct RootView: View {
    @ObservedObject var environment: AppEnvironment

    var body: some View {
        Group {
            switch environment.route {
            case .home: HomeView(environment: environment)
            case .setup: SetupView(environment: environment)
            case .match(let session): MatchView(session: session, environment: environment)
            case .practice(let session): PracticeView(session: session, environment: environment)
            }
        }
        .task { DemoLoader(environment: environment).load() }
    }
}
