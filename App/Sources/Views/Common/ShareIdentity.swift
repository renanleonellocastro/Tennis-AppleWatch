import Foundation
import TennisKit

/// The names and the language a share link carries.
enum ShareIdentity {
    static var names: [String] {
        [TextKey.playerMe.localized, TextKey.playerOpponent.localized]
    }

    static var language: String {
        Locale.current.language.languageCode?.identifier ?? "en"
    }
}
