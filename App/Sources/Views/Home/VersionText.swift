import Foundation
import SwiftUI
import TennisKit

/// The name and version of the app at the foot of the home screen, as the
/// About entry of the Garmin version shows them.
struct VersionText: View {
    private var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }

    var body: some View {
        (Text(.appName) + Text(" \(version)")).font(.footnote).foregroundStyle(Theme.quiet)
            .accessibilityIdentifier("home.version")
    }
}
