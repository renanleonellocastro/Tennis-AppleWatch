import SwiftUI
import TennisKit

/// The match clock, redrawn every second.
struct ClockLabel: View {
    let seconds: () -> Int

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { _ in
            Text(ClockText.of(seconds())).font(.footnote.monospacedDigit()).foregroundStyle(Theme.quiet)
        }
    }
}
