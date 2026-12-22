import SwiftUI
import TennisKit

/// The controls one swipe away from the score: undo, pause, fix the score
/// and end the match.
struct MatchControlsView: View {
    @ObservedObject var session: MatchSession
    let returnToScore: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                BigButton(key: .undo) { act(session.undo) }
                PauseButton(session: session, after: returnToScore)
                NavigationLink { FixScoreView(session: session, done: returnToScore) } label: { Text(.fixScore) }
                    .accessibilityIdentifier(TextKey.fixScore.rawValue)
                ConfirmButton(key: .endMatch, question: .endMatchQuestion) { session.end() }
            }
        }
    }

    private func act(_ action: () -> Void) {
        action()
        returnToScore()
    }
}
