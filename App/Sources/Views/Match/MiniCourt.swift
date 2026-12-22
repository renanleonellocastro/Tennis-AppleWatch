import SwiftUI
import TennisCore
import TennisKit

/// The court from above, my end at the bottom when I am on the near end: the
/// quarter the server stands in is lit.
struct MiniCourt: View {
    let board: Scoreboard

    var body: some View {
        GeometryReader { size in
            ZStack(alignment: .topLeading) {
                Rectangle().stroke(Theme.ball.opacity(0.7), lineWidth: 1)
                Rectangle().fill(Theme.ball.opacity(0.35)).frame(width: size.size.width / 2, height: size.size.height / 2)
                    .offset(serveOffset(in: size.size))
                Rectangle().fill(.white).frame(height: 1).offset(y: size.size.height / 2)
            }
        }
        .accessibilityHidden(true)
    }

    /// The server stands behind the baseline of his end; deuce is his right.
    private func serveOffset(in size: CGSize) -> CGSize {
        let isNear = board.nearPlayer == board.server
        let isRight = (board.serveSide == .deuce) == isNear
        return CGSize(width: isRight ? size.width / 2 : 0, height: isNear ? size.height / 2 : 0)
    }
}
