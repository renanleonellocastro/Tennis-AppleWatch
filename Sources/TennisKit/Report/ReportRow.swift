/// One row of a report page: a label and the value of each player, or one
/// value for the match.
public struct ReportRow: Equatable, Sendable {
    public let label: ReportLabel
    public let values: [String]

    public init(_ label: ReportLabel, _ values: [String]) {
        self.label = label
        self.values = values
    }
}
