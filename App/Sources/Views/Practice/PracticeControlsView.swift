import SwiftUI
import TennisKit

/// Undo, pause and end of a practice.
struct PracticeControlsView: View {
    @ObservedObject var session: PracticeSession
    let returnToCounters: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                BigButton(key: .undo) { session.undo(); returnToCounters() }
                PracticePauseButton(session: session, after: returnToCounters)
                ConfirmButton(key: .practiceEnd, question: .practiceEnd) { session.end() }
            }
        }
    }
}
