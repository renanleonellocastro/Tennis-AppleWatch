import SwiftUI
import TennisCore
import TennisKit

/// A row of the report: its label and the values, in the colors of the
/// players when there are two.
struct ReportRowView: View {
    let row: ReportRow

    var body: some View {
        HStack {
            ReportLabelText(label: row.label).font(.footnote).foregroundStyle(Theme.quiet)
            Spacer()
            ForEach(Array(row.values.enumerated()), id: \.offset) { index, value in
                Text(value).font(.footnote.monospacedDigit().bold()).frame(minWidth: 34, alignment: .trailing)
                    .foregroundStyle(row.values.count == 2 ? Theme.color(of: index == 0 ? .me : .opponent) : .white)
            }
        }
    }
}
