import TennisShare

/// What the recorder measured over a whole activity.
public struct RecordedWorkout: Equatable, Sendable {
    public let totals: ActivityTotals
    public let heartSeries: [HeartSample]
    public let route: [RoutePoint]

    public init(totals: ActivityTotals, heartSeries: [HeartSample], route: [RoutePoint] = []) {
        self.totals = totals
        self.heartSeries = heartSeries
        self.route = route
    }
}
