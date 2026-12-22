/// Plays a vibration, so entries can be logged without looking.
@MainActor
public protocol HapticPlayer: AnyObject {
    func play(_ haptic: Haptic)
}
