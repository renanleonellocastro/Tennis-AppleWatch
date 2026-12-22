import SwiftUI
import TennisCore
import TennisKit

/// A question with its tiles in two columns, the title naming a player in
/// his color, and a back button.
struct ChoiceGrid<Tiles: View>: View {
    let title: TextKey
    let named: Player
    let back: () -> Void
    @ViewBuilder let tiles: () -> Tiles

    var body: some View {
        VStack(spacing: 4) {
            ChoiceHeader(title: title, named: named, back: back)
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 4), GridItem(.flexible())], spacing: 4) {
                tiles()
            }
        }
    }
}
