import Foundation
import TennisKit

/// The real wall clock.
@MainActor
final class SystemTime: TimeSource {
    var now: Date {
        Date()
    }
}
