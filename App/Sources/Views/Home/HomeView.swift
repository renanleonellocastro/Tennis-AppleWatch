import SwiftUI
import TennisKit

/// The first screen: start a match or a practice, or pick up the match
/// the app was closed in.
struct HomeView: View {
    @ObservedObject var environment: AppEnvironment

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                AppTitle()
                ResumeButtons(launcher: launcher)
                BigButton(key: .startMatch) { environment.route = .setup }
                BigButton(key: .practice, color: Theme.ball) { Task { await launcher.startPractice() } }
                VersionText()
            }
        }
    }

    private var launcher: SessionLauncher {
        SessionLauncher(environment: environment)
    }
}
