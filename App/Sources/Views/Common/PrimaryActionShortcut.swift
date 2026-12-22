import SwiftUI

/// Makes a button answer the double tap of the fingers, on the watches that
/// know the gesture.
struct PrimaryActionShortcut: ViewModifier {
    func body(content: Content) -> some View {
        if #available(watchOS 11.0, *) {
            content.handGestureShortcut(.primaryAction)
        } else {
            content
        }
    }
}
