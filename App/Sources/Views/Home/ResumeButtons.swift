import SwiftUI
import TennisKit

/// Resume or discard a match that the app was closed in, when there is one.
struct ResumeButtons: View {
    let launcher: SessionLauncher

    var body: some View {
        if let saved = launcher.storedMatch {
            BigButton(key: .resumeMatch, color: .green) { Task { await launcher.resume(saved) } }
            ConfirmButton(key: .discardMatch, question: .discardQuestion) { launcher.forgetStoredMatch() }
        }
    }
}
