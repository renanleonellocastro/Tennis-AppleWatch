import SwiftUI
import TennisKit

/// The statistics of the match, one page at a time; the Digital Crown turns
/// the pages.
struct ReportView: View {
    let pages: [ReportPage]

    var body: some View {
        TabView {
            ForEach(Array(pages.enumerated()), id: \.offset) { _, page in
                ReportPageView(page: page)
            }
        }
        .tabViewStyle(.verticalPage)
    }
}
