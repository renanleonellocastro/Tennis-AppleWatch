import SwiftUI

/// A close button at the top left of a screen.
struct CancelToolbar: ToolbarContent {
    let action: () -> Void

    var body: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button(action: action) { Image(systemName: "xmark") }.accessibilityIdentifier("toolbar.close")
        }
    }
}
