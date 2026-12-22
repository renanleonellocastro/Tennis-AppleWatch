import TennisKit

/// The screen on display. A match and a practice carry their session.
enum Route {
    case home
    case setup
    case match(MatchSession)
    case practice(PracticeSession)
}
