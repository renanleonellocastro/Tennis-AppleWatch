import SwiftUI
import TennisKit

/// The name of the app with a tennis ball.
struct AppTitle: View {
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "tennisball.fill").foregroundStyle(Theme.ball)
            Text(.appName).font(.title3.bold())
        }
        .accessibilityElement(children: .combine)
    }
}
