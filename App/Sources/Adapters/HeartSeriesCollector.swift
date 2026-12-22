import TennisShare

/// The heart rate readings of a workout, one at most every few seconds so
/// the share link stays short.
struct HeartSeriesCollector {
    private static let spacingSeconds = 5

    private(set) var samples: [HeartSample] = []

    mutating func add(_ beatsPerMinute: Int, secondsSinceStart: Int) {
        if let last = samples.last, secondsSinceStart - last.secondsSinceStart < Self.spacingSeconds {
            return
        }
        samples.append(HeartSample(secondsSinceStart: secondsSinceStart, beatsPerMinute: beatsPerMinute))
    }
}
