import SwiftUI
import TennisCore
import TennisKit

/// How the point ended: one big tile for each ending, most common first.
/// Under each one, who hit the last ball.
struct EndingView: View {
    @ObservedObject var session: MatchSession
    let winner: Player

    var body: some View {
        ChoiceGrid(title: .endingTitle, named: winner, back: session.goBack) {
            ForEach(EndingMenu.endings(winner: winner, server: session.scoreboard.server), id: \.self) { ending in
                ChoiceTile(key: OptionText.of(ending), author: EndingMenu.author(of: ending, winner: winner)) {
                    session.chooseEnding(ending)
                }
            }
        }
    }
}
