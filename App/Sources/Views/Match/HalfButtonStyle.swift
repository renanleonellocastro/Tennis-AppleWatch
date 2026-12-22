import SwiftUI

/// A dark rounded panel that lights up in the color of its player when
/// pressed.
struct HalfButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(RoundedRectangle(cornerRadius: 14).fill(color.opacity(configuration.isPressed ? 0.45 : 0.16)))
    }
}
