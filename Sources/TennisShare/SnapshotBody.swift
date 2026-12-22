/// The part of a snapshot that depends on what was recorded: a match or a
/// practice.
protocol SnapshotBody: Sendable {
    var kind: String { get }

    func encode(into container: inout KeyedEncodingContainer<ShareKey>) throws
}
