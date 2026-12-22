import SwiftUI
import TennisKit

/// Save, discard or go on with the practice.
struct PracticeSummaryActions: View {
    @ObservedObject var session: PracticeSession
    let environment: AppEnvironment
    @Binding var step: FinalStep

    var body: some View {
        BigButton(key: .save, color: .green) { save() }
        ConfirmButton(key: .discard, question: .discardQuestion) { discard() }
        BigButton(key: .backToMatch, color: Theme.quiet) { session.reopen() }
    }

    private func save() {
        Task { step = .shared(await session.save(names: ShareIdentity.names, language: ShareIdentity.language)) }
    }

    private func discard() {
        Task {
            await session.discard()
            environment.route = .home
        }
    }
}
