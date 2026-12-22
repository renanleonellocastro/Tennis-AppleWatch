import SwiftUI
import TennisCore
import TennisKit

/// Where a ball out went, seen by the player who hit it.
struct OutSideView: View {
    @ObservedObject var session: MatchSession
    let winner: Player

    var body: some View {
        ChoiceGrid(title: .endingOut, named: winner.opponent, back: session.goBack) {
            ForEach(EndingMenu.outSides, id: \.self) { side in
                ChoiceTile(key: OptionText.of(side), author: nil) { session.chooseOutSide(side) }
            }
        }
    }
}
