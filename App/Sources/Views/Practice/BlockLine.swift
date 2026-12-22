import SwiftUI
import TennisCore

/// One block: label, hits out of shots and the success rate.
struct BlockLine: View {
    let label: Text
    let block: PracticeBlock

    var body: some View {
        HStack {
            label
            Spacer()
            Text("\(block.hits)/\(block.shots)").monospacedDigit()
            Text(block.successPercent.map { "\($0)%" } ?? "--").monospacedDigit().foregroundStyle(Theme.ball)
        }
    }
}
