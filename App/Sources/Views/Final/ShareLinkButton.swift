import Foundation
import SwiftUI
import TennisKit

/// Sends the link of the report through the share sheet of the watch.
struct ShareLinkButton: View {
    let link: URL?

    var body: some View {
        if let link {
            ShareLink(item: link) {
                Label { Text(.shareReport) } icon: { Image(systemName: "square.and.arrow.up") }
                    .frame(maxWidth: .infinity)
            }
            .tint(Theme.accent).accessibilityIdentifier(TextKey.shareReport.rawValue)
        }
    }
}
