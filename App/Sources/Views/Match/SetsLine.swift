import SwiftUI
import TennisCore

/// The games of every set in small digits: `6-3 2-1`.
struct SetsLine: View {
    let sets: [PlayerPair<Int>]

    var body: some View {
        Text(sets.map { "\($0.me)-\($0.opponent)" }.joined(separator: "  "))
            .font(.caption2.monospacedDigit()).foregroundStyle(Theme.quiet)
            .accessibilityIdentifier("score.sets")
    }
}
