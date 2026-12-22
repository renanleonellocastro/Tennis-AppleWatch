import SwiftUI
import TennisKit

/// A picker whose options are texts of the catalog.
struct OptionPicker<Option: Hashable>: View {
    let title: TextKey
    let options: [Option]
    @Binding var selection: Option
    let text: (Option) -> TextKey

    var body: some View {
        Picker(selection: $selection) {
            ForEach(options, id: \.self) { option in
                Text(text(option)).tag(option)
            }
        } label: {
            Text(title)
        }
        .accessibilityIdentifier(title.rawValue)
    }
}
