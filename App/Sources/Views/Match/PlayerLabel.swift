import SwiftUI
import TennisCore
import TennisKit

/// ME or OPP, with the serve ball next to the server. The ball carries a 2
/// on a second serve.
struct PlayerLabel: View {
    let player: Player
    let board: Scoreboard

    var body: some View {
        HStack(spacing: 3) {
            Text(player == .me ? .labelMe : .labelOpponent).font(.caption2.bold()).foregroundStyle(Theme.color(of: player))
            if board.server == player {
                ServeBall(isSecondServe: board.isSecondServe)
            }
        }
    }
}
