/// One heart rate reading, in seconds since the activity started.
public struct HeartSample: Equatable, Sendable {
    public let secondsSinceStart: Int
    public let beatsPerMinute: Int

    public init(secondsSinceStart: Int, beatsPerMinute: Int) {
        self.secondsSinceStart = secondsSinceStart
        self.beatsPerMinute = beatsPerMinute
    }
}
