import TennisCore

/// The match configuration and tags packed as the `match_setup` word of the
/// shared data format, version 1.
enum SetupWord {
    static let formatVersion = 1
    private static let version = BitField(shift: 0, width: 4)
    private static let format = BitField(shift: 4, width: 3)
    private static let noAdvantage = BitField(shift: 7, width: 1)
    private static let detailed = BitField(shift: 8, width: 1)
    private static let firstServer = BitField(shift: 9, width: 1)
    private static let surface = BitField(shift: 10, width: 2)
    private static let kind = BitField(shift: 12, width: 2)

    static func pack(_ setup: MatchSetup, tags: MatchTags) -> UInt32 {
        version.place(formatVersion) | configBits(setup.config)
            | detailed.place(setup.detail.rawValue)
            | surface.place(tags.surface.rawValue) | kind.place(tags.kind.rawValue)
    }

    private static func configBits(_ config: MatchConfig) -> UInt32 {
        format.place(config.format.rawValue)
            | noAdvantage.place(config.isNoAdvantage ? 1 : 0)
            | firstServer.place(config.firstServer.rawValue)
    }
}
