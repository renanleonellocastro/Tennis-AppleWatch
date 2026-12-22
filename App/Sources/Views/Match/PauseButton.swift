import SwiftUI
import TennisKit

/// Pause, or resume when the match is paused.
struct PauseButton: View {
    @ObservedObject var session: MatchSession
    let after: () -> Void

    var body: some View {
        if session.clock.isPaused {
            BigButton(key: .resume, color: .green) { session.resume(); after() }
        } else {
            BigButton(key: .pause, color: Theme.paused) { session.pause(); after() }
        }
    }
}
