import SwiftUI
import TennisKit

/// One big counter of a practice.
struct CounterHalf: View {
    let key: TextKey
    let count: Int
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                Text(key).font(.caption2.bold()).foregroundStyle(color)
                Text("\(count)").font(.system(size: 44, weight: .bold, design: .rounded).monospacedDigit())
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(HalfButtonStyle(color: color)).accessibilityIdentifier(key.rawValue)
    }
}
