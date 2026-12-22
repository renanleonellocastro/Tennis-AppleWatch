/// What the player says about a match when saving it.
public struct MatchTags: Equatable, Codable, Sendable {
    public var surface: Surface
    public var kind: MatchKind

    public init(surface: Surface = .notSet, kind: MatchKind = .notSet) {
        self.surface = surface
        self.kind = kind
    }
}
