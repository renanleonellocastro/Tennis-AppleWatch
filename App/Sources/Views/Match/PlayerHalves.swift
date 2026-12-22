import SwiftUI
import TennisCore
import TennisKit

/// The two halves of the screen: me on the left, the opponent on the right.
/// A tap on a half gives that player the point.
struct PlayerHalves: View {
    let board: Scoreboard
    let isPaused: Bool
    let score: (Player) -> Void

    var body: some View {
        HStack(spacing: 4) {
            half(.me)
            MiniCourt(board: board).frame(width: 18, height: 34)
            half(.opponent)
        }
    }

    private func half(_ player: Player) -> some View {
        PlayerHalf(player: player, board: board, isPaused: isPaused) { score(player) }
    }
}
