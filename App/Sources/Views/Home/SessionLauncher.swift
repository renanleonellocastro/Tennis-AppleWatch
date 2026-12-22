import Foundation
import TennisCore
import TennisKit

/// Starts sessions and puts them on screen.
@MainActor
struct SessionLauncher {
    let environment: AppEnvironment

    var storedMatch: SavedMatch? {
        environment.services.store.load()
    }

    func startMatch(_ setup: MatchSetup, usesLocation: Bool) async {
        let session = MatchSession(setup: setup, services: environment.services)
        try? await session.start(usesLocation: usesLocation)
        environment.route = .match(session)
    }

    func resume(_ saved: SavedMatch) async {
        let session = MatchSession(setup: saved.setup, resuming: saved, services: environment.services)
        try? await session.start(usesLocation: environment.preferences.usesLocation)
        environment.route = .match(session)
    }

    func startPractice() async {
        let session = PracticeSession(services: environment.services)
        try? await session.start()
        environment.route = .practice(session)
    }

    func forgetStoredMatch() {
        environment.services.store.clear()
        environment.route = .home
    }
}
