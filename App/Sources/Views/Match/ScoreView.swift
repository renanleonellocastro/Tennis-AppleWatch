import SwiftUI
import TennisCore
import TennisKit

/// The live score: sets on top, the line of what matters now, a big half of
/// the screen for each player, and the fault button with clock and heart
/// rate at the bottom.
struct ScoreView: View {
    @ObservedObject var session: MatchSession

    var body: some View {
        let board = session.scoreboard
        VStack(spacing: 2) {
            SetsLine(sets: board.sets)
            StatusLine(board: board, notice: session.notice, isPaused: session.clock.isPaused)
            PlayerHalves(board: board, isPaused: session.clock.isPaused) { session.scorePoint(for: $0) }
            ScoreFooter(session: session)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}
