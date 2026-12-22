import SwiftUI
import TennisCore
import TennisKit

/// The total and one line for each block, then save or discard.
struct PracticeSummaryView: View {
    @ObservedObject var session: PracticeSession
    let environment: AppEnvironment
    @State private var step = FinalStep.summary

    var body: some View {
        if case .shared(let link) = step {
            ShareView(link: link) { environment.route = .home }
        } else {
            ScrollView {
                PracticeBlockList(log: session.log)
                PracticeSummaryActions(session: session, environment: environment, step: $step)
            }
        }
    }
}
