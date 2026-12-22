/// How much the player logs per point: only who won it, or also how it ended.
public enum DetailLevel: Int, CaseIterable, Codable, Sendable {
    case simple = 0
    case detailed = 1
}
