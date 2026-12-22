import TennisShare

/// What the recorder measured over a whole activity.
public struct RecordedWorkout: Equatable, Sendable {
    public let totals: ActivityTotals
    public let heartSeries: [HeartSample]

    public init(totals: ActivityTotals, heartSeries: [HeartSample]) {
        self.totals = totals
        self.heartSeries = heartSeries
    }
}
