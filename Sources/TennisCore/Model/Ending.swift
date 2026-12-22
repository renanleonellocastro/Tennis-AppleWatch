/// How a point ended, logged in detailed mode only. The codes are the ones of
/// the shared data format, so the web report reads them as they are.
public enum Ending: Int, CaseIterable, Codable, Sendable {
    case none = 0
    case winner = 1
    case ace = 2
    case errorNet = 3
    case errorOut = 4

    /// An error belongs to the player who lost the point.
    public var isError: Bool {
        self == .errorNet || self == .errorOut
    }
}
