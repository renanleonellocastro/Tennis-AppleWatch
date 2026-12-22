import SwiftUI
import TennisKit

/// The fault button between the clock and the heart rate.
struct ScoreFooter: View {
    @ObservedObject var session: MatchSession

    var body: some View {
        HStack {
            ClockLabel { session.moment.clockSeconds }
            Button { session.fault() } label: {
                Text(.fault).font(.caption.bold()).frame(maxWidth: .infinity, minHeight: 30)
            }
            .tint(Theme.accent).modifier(PrimaryActionShortcut()).accessibilityIdentifier("control.fault")
            HeartRateText(beatsPerMinute: session.heartRate)
        }
    }
}
