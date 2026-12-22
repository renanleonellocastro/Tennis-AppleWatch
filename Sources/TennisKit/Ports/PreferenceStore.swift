import TennisCore

/// The last choices of the player, so the next match starts with them.
public protocol PreferenceStore: Sendable {
    var setup: MatchSetup { get nonmutating set }
    var tags: MatchTags { get nonmutating set }
    var usesLocation: Bool { get nonmutating set }
}
