import SwiftUI
import TennisKit

/// Save, statistics, discard and back to the match.
struct FinalActions: View {
    @ObservedObject var session: MatchSession
    let environment: AppEnvironment
    @Binding var step: FinalStep

    var body: some View {
        BigButton(key: .save, color: .green) { step = .tags }
        NavigationLink { ReportView(pages: pages) } label: { Text(.statistics) }
            .accessibilityIdentifier(TextKey.statistics.rawValue)
        ConfirmButton(key: .discard, question: .discardQuestion) { discard() }
        BigButton(key: .backToMatch, color: Theme.quiet) { session.reopen() }
    }

    private var pages: [ReportPage] {
        ReportPageSource(session: session, recorder: environment.services.recorder).pages
    }

    private func discard() {
        Task {
            await session.discard()
            environment.route = .home
        }
    }
}
