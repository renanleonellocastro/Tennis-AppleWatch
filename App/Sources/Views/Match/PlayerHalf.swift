import SwiftUI
import TennisCore
import TennisKit

/// The half of one player: label, serve ball and the points in large digits.
struct PlayerHalf: View {
    let player: Player
    let board: Scoreboard
    let isPaused: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                PlayerLabel(player: player, board: board)
                Text(board.points[player]).font(.system(size: 44, weight: .bold, design: .rounded).monospacedDigit())
                    .foregroundStyle(isPaused ? Theme.paused : .white).minimumScaleFactor(0.6)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(HalfButtonStyle(color: Theme.color(of: player))).accessibilityIdentifier(identifier)
    }

    private var identifier: String {
        player == .me ? "score.me" : "score.opponent"
    }
}
