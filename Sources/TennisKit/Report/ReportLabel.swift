/// The label of a report row: a text of the catalog, or a set with its
/// number.
public enum ReportLabel: Equatable, Sendable {
    case text(TextKey)
    case set(Int)
}
