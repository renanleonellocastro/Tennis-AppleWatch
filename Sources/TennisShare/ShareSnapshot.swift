import TennisCore

/// The few numbers the web report needs, small enough to travel inside a
/// share link. A GPS route travels as court positions only, never as
/// coordinates.
public struct ShareSnapshot: Sendable {
    static let version = 1

    let activity: ActivityTotals
    let heartSeries: [HeartSample]
    let route: [RoutePoint]
    let body: any SnapshotBody

    public static func match(
        _ record: MatchRecord, activity: ActivityTotals, heartSeries: [HeartSample], route: [RoutePoint] = []
    ) -> ShareSnapshot {
        ShareSnapshot(activity: activity, heartSeries: heartSeries, route: route, body: MatchBody(record: record))
    }

    public static func practice(
        _ blocks: [PracticeBlockRecord], activity: ActivityTotals, heartSeries: [HeartSample], route: [RoutePoint] = []
    ) -> ShareSnapshot {
        ShareSnapshot(activity: activity, heartSeries: heartSeries, route: route, body: PracticeBody(blocks: blocks))
    }
}
