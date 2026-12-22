import SwiftUI
import TennisCore

/// The look shared with the Garmin version: black background, one warm
/// accent, tennis ball yellow for the serve and the court.
enum Theme {
    static let accent = Color(red: 1.0, green: 0.36, blue: 0.0)
    static let ball = Color(red: 0.84, green: 1.0, blue: 0.1)
    static let me = Color(red: 0.35, green: 0.8, blue: 1.0)
    static let opponent = Color(red: 1.0, green: 0.62, blue: 0.2)
    static let paused = Color(red: 1.0, green: 0.75, blue: 0.0)
    static let quiet = Color.gray

    static func color(of player: Player) -> Color {
        player == .me ? me : opponent
    }
}
