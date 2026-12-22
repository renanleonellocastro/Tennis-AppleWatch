import SwiftUI
import TennisKit

/// One page: its title, then a column for me and one for the opponent, or a
/// single column of values.
struct ReportPageView: View {
    let page: ReportPage

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(page.title).font(.headline).foregroundStyle(Theme.accent).accessibilityIdentifier("report.title")
            ForEach(Array(page.rows.enumerated()), id: \.offset) { _, row in
                ReportRowView(row: row)
            }
            Spacer(minLength: 0)
        }
        .padding(.trailing, 14)
    }
}
