import SwiftUI
import TennisKit

/// The next block button between the clock and the heart rate.
struct PracticeFooter: View {
    @ObservedObject var session: PracticeSession

    var body: some View {
        HStack {
            ClockLabel { session.clockSeconds }
            Button(action: session.nextBlock) {
                Text(.practiceNext).font(.caption.bold()).frame(maxWidth: .infinity, minHeight: 30)
            }
            .tint(Theme.accent).modifier(PrimaryActionShortcut()).accessibilityIdentifier(TextKey.practiceNext.rawValue)
            HeartRateText(beatsPerMinute: session.heartRate)
        }
    }
}
