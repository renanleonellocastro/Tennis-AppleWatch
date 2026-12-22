import Foundation
import TennisKit

/// A wall clock that moves only when a test moves it.
@MainActor
final class SteppingTime: TimeSource {
    var now = Date(timeIntervalSince1970: 1_000)

    func advance(_ seconds: TimeInterval) {
        now = now.addingTimeInterval(seconds)
    }
}
