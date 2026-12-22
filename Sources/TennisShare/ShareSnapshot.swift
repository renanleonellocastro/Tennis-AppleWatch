import TennisCore

/// The few numbers the web report needs, small enough to travel inside a
/// share link. Court positions are left out (`track` is null): the watch
/// keeps its route in Apple Health.
public struct ShareSnapshot: Sendable {
    static let version = 1

    let activity: ActivityTotals
    let heartSeries: [HeartSample]
    let body: any SnapshotBody

    public static func match(_ record: MatchRecord, activity: ActivityTotals, heartSeries: [HeartSample]) -> ShareSnapshot {
        ShareSnapshot(activity: activity, heartSeries: heartSeries, body: MatchBody(record: record))
    }

    public static func practice(
        _ blocks: [PracticeBlockRecord], activity: ActivityTotals, heartSeries: [HeartSample]
    ) -> ShareSnapshot {
        ShareSnapshot(activity: activity, heartSeries: heartSeries, body: PracticeBody(blocks: blocks))
    }
}
