import Foundation
import SwiftUI
import TennisKit

/// Saved: the link of the web report, ready to send from the watch.
struct ShareView: View {
    let link: URL?
    let done: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                Label { Text(.saved) } icon: { Image(systemName: "checkmark.circle.fill").foregroundStyle(.green) }
                    .font(.headline).accessibilityIdentifier("final.saved")
                ShareLinkButton(link: link)
                BigButton(key: .done, color: Theme.quiet, action: done)
            }
        }
    }
}
