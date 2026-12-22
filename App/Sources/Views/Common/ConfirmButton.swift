import SwiftUI
import TennisKit

/// A button that asks before it acts, for the steps that cannot be undone.
struct ConfirmButton: View {
    let key: TextKey
    let question: TextKey
    let action: () -> Void
    @State private var isAsking = false

    var body: some View {
        BigButton(key: key, color: .red) { isAsking = true }
            .confirmationDialog(Text(question), isPresented: $isAsking) {
                Button(role: .destructive, action: action) { Text(key) }
            }
    }
}
