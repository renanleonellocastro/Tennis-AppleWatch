import Foundation
import TennisKit

extension TextKey {
    /// The text of the key as a plain string, for the share link.
    var localized: String {
        String(localized: String.LocalizationValue(rawValue))
    }
}
