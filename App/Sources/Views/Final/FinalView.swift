import SwiftUI
import TennisKit

/// The end of a match: who won, the score and the time, then save, the
/// statistics, discard or back to the match.
struct FinalView: View {
    @ObservedObject var session: MatchSession
    let environment: AppEnvironment
    @State private var step = FinalStep.summary

    var body: some View {
        switch step {
        case .summary: FinalSummary(session: session, environment: environment, step: $step)
        case .tags: TagsView(session: session, environment: environment, step: $step)
        case .shared(let link): ShareView(link: link) { environment.route = .home }
        }
    }
}
