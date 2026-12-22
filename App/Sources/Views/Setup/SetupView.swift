import SwiftUI
import TennisCore
import TennisKit

/// The setup of a match: format, scoring of deuce, detail, first server and
/// GPS. It opens with the last choices, so the next match is one tap away.
struct SetupView: View {
    @ObservedObject var environment: AppEnvironment
    @State private var setup = MatchSetup.standard
    @State private var usesLocation = false

    var body: some View {
        NavigationStack {
            Form {
                BigButton(key: .setupStart, color: .green, action: start)
                SetupFields(setup: $setup, usesLocation: $usesLocation)
            }
            .toolbar { CancelToolbar { environment.route = .home } }
        }
        .onAppear(perform: loadPreferences)
    }

    private func loadPreferences() {
        setup = environment.preferences.setup
        usesLocation = environment.preferences.usesLocation
    }

    private func start() {
        environment.preferences.setup = setup
        environment.preferences.usesLocation = usesLocation
        Task { await SessionLauncher(environment: environment).startMatch(setup, usesLocation: usesLocation) }
    }
}
