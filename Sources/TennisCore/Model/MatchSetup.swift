/// Everything chosen on the setup screen that travels with the match.
public struct MatchSetup: Equatable, Codable, Sendable {
    public var config: MatchConfig
    public var detail: DetailLevel

    public init(config: MatchConfig, detail: DetailLevel) {
        self.config = config
        self.detail = detail
    }

    public static let standard = MatchSetup(
        config: MatchConfig(format: .bestOfThree, isNoAdvantage: false, firstServer: .me),
        detail: .detailed)
}
