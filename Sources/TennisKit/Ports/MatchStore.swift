/// Keeps the match in progress, so it survives the app closing.
public protocol MatchStore: Sendable {
    func save(_ match: SavedMatch) throws
    func load() -> SavedMatch?
    func clear()
}
