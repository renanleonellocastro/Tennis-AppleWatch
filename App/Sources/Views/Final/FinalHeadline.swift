import SwiftUI
import TennisCore
import TennisKit

/// You won, you lost or match ended, with the sets and the time played.
struct FinalHeadline: View {
    let state: MatchState
    let clockSeconds: Int

    var body: some View {
        VStack(spacing: 2) {
            Text(result).font(.title3.bold()).foregroundStyle(state.winner == .me ? Theme.ball : .white)
                .accessibilityIdentifier("final.result")
            Text(ScoreText.of(state)).font(.headline.monospacedDigit())
            Text(ClockText.of(clockSeconds)).font(.footnote.monospacedDigit()).foregroundStyle(Theme.quiet)
        }
    }

    private var result: TextKey {
        switch state.winner {
        case .me: return .finalYouWon
        case .opponent: return .finalYouLost
        case nil: return .finalMatchEnded
        }
    }
}
