import SwiftUI
import TennisCore
import TennisKit

/// The title of a question and the player it is about, with a back button.
struct ChoiceHeader: View {
    let title: TextKey
    let named: Player
    let back: () -> Void

    var body: some View {
        HStack {
            Button(action: back) { Image(systemName: "chevron.backward") }
                .buttonStyle(.plain).accessibilityIdentifier("ending.back")
            Text(title).font(.headline)
            Text(OptionText.of(named)).font(.headline).foregroundStyle(Theme.color(of: named))
            Spacer(minLength: 0)
        }
    }
}
