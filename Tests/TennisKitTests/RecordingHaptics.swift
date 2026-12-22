import TennisKit

/// Keeps every vibration asked for.
@MainActor
final class RecordingHaptics: HapticPlayer {
    private(set) var played: [Haptic] = []

    func play(_ haptic: Haptic) {
        played.append(haptic)
    }
}
