import SwiftUI
import TennisKit

/// A match: the score page, the controls one swipe to the left, the ending
/// questions in detailed mode and the final score at the end.
struct MatchView: View {
    @ObservedObject var session: MatchSession
    let environment: AppEnvironment
    @State private var page = MatchPage.score

    var body: some View {
        if session.phase == .finished {
            FinalView(session: session, environment: environment)
        } else {
            TabView(selection: $page) {
                MatchControlsView(session: session) { page = .score }.tag(MatchPage.controls)
                MatchPhaseView(session: session).tag(MatchPage.score)
            }
        }
    }
}
