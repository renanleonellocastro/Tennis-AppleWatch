import SwiftUI
import TennisCore
import TennisKit

/// The result with its actions.
struct FinalSummary: View {
    @ObservedObject var session: MatchSession
    let environment: AppEnvironment
    @Binding var step: FinalStep

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 6) {
                    FinalHeadline(state: session.engine.state, clockSeconds: session.moment.clockSeconds)
                    FinalActions(session: session, environment: environment, step: $step)
                }
            }
        }
    }
}
