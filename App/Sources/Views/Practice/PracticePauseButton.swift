import SwiftUI
import TennisKit

/// Pause the practice, or resume it when paused.
struct PracticePauseButton: View {
    @ObservedObject var session: PracticeSession
    let after: () -> Void

    var body: some View {
        if session.clock.isPaused {
            BigButton(key: .resume, color: .green) { session.resume(); after() }
        } else {
            BigButton(key: .pause, color: Theme.paused) { session.pause(); after() }
        }
    }
}
