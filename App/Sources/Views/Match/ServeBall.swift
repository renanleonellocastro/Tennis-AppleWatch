import SwiftUI

/// The yellow ball of the server, with a 2 on a second serve.
struct ServeBall: View {
    let isSecondServe: Bool

    var body: some View {
        ZStack {
            Circle().fill(Theme.ball).frame(width: 11, height: 11)
            if isSecondServe {
                Text("2").font(.system(size: 8, weight: .heavy)).foregroundStyle(.black)
            }
        }
        .accessibilityIdentifier(isSecondServe ? "score.secondServe" : "score.serveBall")
    }
}
