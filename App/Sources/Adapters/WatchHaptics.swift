import TennisKit
import WatchKit

/// The vibrations of the watch: a light tap for a point, stronger ones for a
/// game, a set and the end of the match.
@MainActor
final class WatchHaptics: HapticPlayer {
    private static let patterns: [Haptic: WKHapticType] = [
        .point: .click, .fault: .directionDown, .undo: .retry, .game: .success,
        .set: .notification, .changeEnds: .notification, .matchOver: .success, .pause: .start,
    ]

    func play(_ haptic: Haptic) {
        WKInterfaceDevice.current().play(Self.patterns[haptic] ?? .click)
    }
}
