import SwiftUI
import TennisCore
import TennisKit

/// The block number and its success rate, or paused.
struct PracticeHeader: View {
    let number: Int
    let block: PracticeBlock
    let isPaused: Bool

    var body: some View {
        HStack {
            Text(.practiceBlock) + Text(" \(number)")
            Spacer()
            if isPaused {
                Text(.paused).foregroundStyle(Theme.paused)
            } else {
                Text(block.successPercent.map { "\($0)%" } ?? "--").accessibilityIdentifier("practice.rate")
            }
        }
        .font(.caption.bold())
    }
}
