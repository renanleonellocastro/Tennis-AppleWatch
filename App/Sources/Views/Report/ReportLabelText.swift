import SwiftUI
import TennisKit

/// The label of a report row: a text of the catalog, or "Set 2".
struct ReportLabelText: View {
    let label: ReportLabel

    var body: some View {
        switch label {
        case .text(let key): Text(key)
        case .set(let number): Text(.reportSet) + Text(" \(number)")
        }
    }
}
