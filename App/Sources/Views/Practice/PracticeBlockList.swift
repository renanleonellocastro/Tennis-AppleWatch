import SwiftUI
import TennisCore
import TennisKit

/// The total of a practice and a line for each block: `2  8/10  80%`.
struct PracticeBlockList: View {
    let log: PracticeLog

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            BlockLine(label: Text(.practiceTotal), block: log.total).font(.headline)
            ForEach(Array(log.blocks.enumerated()), id: \.offset) { index, block in
                BlockLine(label: Text("\(index + 1)"), block: block).font(.footnote)
            }
        }
    }
}
