import TennisCore

/// What a finished match hands to the share link.
public struct MatchRecord: Sendable {
    public let setup: MatchSetup
    public let tags: MatchTags
    public let log: [PointEntry]
    public let setMotions: [Motion]

    public init(setup: MatchSetup, tags: MatchTags, log: [PointEntry], setMotions: [Motion]) {
        self.setup = setup
        self.tags = tags
        self.log = log
        self.setMotions = setMotions
    }
}
