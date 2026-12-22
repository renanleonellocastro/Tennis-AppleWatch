import SwiftUI
import TennisKit

/// One short line for what matters now: paused, a notice after an entry, or
/// a break, set or match point in the color of its holder.
struct StatusLine: View {
    let board: Scoreboard
    let notice: MatchNotice?
    let isPaused: Bool

    var body: some View {
        Group {
            if isPaused {
                Text(.paused).foregroundStyle(Theme.paused)
            } else if let notice {
                Text(OptionText.of(notice)).foregroundStyle(.white)
            } else if let pressure = board.pressure {
                Text(OptionText.of(pressure.kind)).foregroundStyle(Theme.color(of: pressure.holder))
            }
        }
        .font(.caption.bold()).frame(height: 16).accessibilityIdentifier("score.status")
    }
}
