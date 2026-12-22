import SwiftUI
import TennisCore
import TennisKit

/// The tags of a saved match, then the save itself.
struct TagsView: View {
    @ObservedObject var session: MatchSession
    let environment: AppEnvironment
    @Binding var step: FinalStep
    @State private var tags = MatchTags()

    var body: some View {
        Form {
            BigButton(key: .save, color: .green, action: save)
            OptionPicker(title: .tagSurface, options: Surface.allCases, selection: $tags.surface, text: OptionText.of)
            OptionPicker(title: .tagKind, options: MatchKind.allCases, selection: $tags.kind, text: OptionText.of)
        }
        .onAppear { tags = environment.preferences.tags }
    }

    private func save() {
        environment.preferences.tags = tags
        Task {
            let link = await session.save(tags: tags, names: ShareIdentity.names, language: ShareIdentity.language)
            step = .shared(link)
        }
    }
}
