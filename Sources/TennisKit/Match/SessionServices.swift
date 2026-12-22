/// The edges a session talks to, handed in by the composition root.
@MainActor
public struct SessionServices {
    public let recorder: any WorkoutRecorder
    public let store: any MatchStore
    public let haptics: any HapticPlayer
    public let time: any TimeSource

    public init(recorder: any WorkoutRecorder, store: any MatchStore, haptics: any HapticPlayer, time: any TimeSource) {
        self.recorder = recorder
        self.store = store
        self.haptics = haptics
        self.time = time
    }
}
