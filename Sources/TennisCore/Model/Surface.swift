/// The surface tag of a saved match, with the codes of the shared data format.
public enum Surface: Int, CaseIterable, Codable, Sendable {
    case notSet = 0
    case clay = 1
    case hard = 2
    case grass = 3
}
