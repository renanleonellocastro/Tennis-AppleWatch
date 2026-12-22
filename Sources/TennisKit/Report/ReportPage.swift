/// One page of the report on the watch.
public struct ReportPage: Equatable, Sendable {
    public let title: TextKey
    public let rows: [ReportRow]
    /// True when each row has a value for each player.
    public let comparesPlayers: Bool
}
