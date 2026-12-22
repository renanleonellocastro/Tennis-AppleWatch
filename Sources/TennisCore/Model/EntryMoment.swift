/// When an entry was marked: the match clock, which stops during a pause,
/// and the seconds since the activity started, which do not.
public struct EntryMoment: Equatable, Codable, Sendable {
    public let clockSeconds: Int
    public let elapsedSeconds: Int

    public init(clockSeconds: Int, elapsedSeconds: Int) {
        self.clockSeconds = clockSeconds
        self.elapsedSeconds = elapsedSeconds
    }

    public static let start = EntryMoment(clockSeconds: 0, elapsedSeconds: 0)
}
