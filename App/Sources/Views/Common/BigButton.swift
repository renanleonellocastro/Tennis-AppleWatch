import SwiftUI
import TennisKit

/// A wide, tall button with one text, easy to hit during a rally.
struct BigButton: View {
    let key: TextKey
    var color: Color = Theme.accent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(key).font(.headline).frame(maxWidth: .infinity, minHeight: 34)
        }
        .tint(color)
        .accessibilityIdentifier(key.rawValue)
    }
}
