import SwiftUI
import TennisKit

extension Text {
    /// The text of a catalog key, in the language of the watch.
    init(_ key: TextKey) {
        self.init(LocalizedStringKey(key.rawValue))
    }
}
