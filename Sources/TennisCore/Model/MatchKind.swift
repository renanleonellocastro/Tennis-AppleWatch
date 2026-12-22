/// Whether a saved match counted, with the codes of the shared data format.
public enum MatchKind: Int, CaseIterable, Codable, Sendable {
    case notSet = 0
    case match = 1
    case friendly = 2
}
