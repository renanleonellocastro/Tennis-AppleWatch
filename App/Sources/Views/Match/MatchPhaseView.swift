import SwiftUI
import TennisKit

/// The score, or the question of the ending screen while one is open.
struct MatchPhaseView: View {
    @ObservedObject var session: MatchSession

    var body: some View {
        switch session.phase {
        case .choosingEnding(let winner): EndingView(session: session, winner: winner)
        case .choosingOutSide(let winner): OutSideView(session: session, winner: winner)
        default: ScoreView(session: session)
        }
    }
}
