import SwiftUI
import TennisKit

/// A practice: counters on one page, controls one swipe away, and the
/// summary when it ends.
struct PracticeView: View {
    @ObservedObject var session: PracticeSession
    let environment: AppEnvironment
    @State private var page = MatchPage.score

    var body: some View {
        if session.isEnded {
            PracticeSummaryView(session: session, environment: environment)
        } else {
            TabView(selection: $page) {
                PracticeControlsView(session: session) { page = .score }.tag(MatchPage.controls)
                PracticeCounterView(session: session).tag(MatchPage.score)
            }
        }
    }
}
