import SwiftUI
import TennisCore
import TennisKit

/// One big answer of a question, with who hit the ball under it.
struct ChoiceTile: View {
    let key: TextKey
    let author: Player?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 1) {
                Text(key).font(.headline).minimumScaleFactor(0.7).lineLimit(1)
                if let author {
                    Text(OptionText.of(author)).font(.caption2).foregroundStyle(Theme.color(of: author))
                }
            }
            .frame(maxWidth: .infinity, minHeight: 54)
        }
        .accessibilityIdentifier(key.rawValue)
    }
}
