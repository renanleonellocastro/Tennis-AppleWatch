import SwiftUI
import TennisKit

/// Corrections beyond the last entry: take back the game, or give it to a
/// player.
struct FixScoreView: View {
    @ObservedObject var session: MatchSession
    let done: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                BigButton(key: .undoGame) { fix(session.undoGame) }
                BigButton(key: .gameForMe, color: Theme.me) { fix { session.awardGame(to: .me) } }
                BigButton(key: .gameForOpponent, color: Theme.opponent) { fix { session.awardGame(to: .opponent) } }
            }
        }
    }

    private func fix(_ change: () -> Void) {
        change()
        dismiss()
        done()
    }
}
