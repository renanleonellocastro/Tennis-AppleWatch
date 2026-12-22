/// The match presets, with the codes of the shared data format.
public enum MatchFormat: Int, CaseIterable, Codable, Sendable {
    case bestOfThree = 0
    case bestOfThreeMatchTieBreak = 1
    case oneSet = 2
    case proSet = 3
    case tieBreakOnly = 4

    public var rules: MatchRules {
        switch self {
        case .bestOfThree: return MatchRules(setsToWin: 2, gamesPerSet: 6, tieBreakPoints: 7, matchTieBreakPoints: 0)
        case .bestOfThreeMatchTieBreak: return MatchRules(setsToWin: 2, gamesPerSet: 6, tieBreakPoints: 7, matchTieBreakPoints: 10)
        case .oneSet: return MatchRules(setsToWin: 1, gamesPerSet: 6, tieBreakPoints: 7, matchTieBreakPoints: 0)
        case .proSet: return MatchRules(setsToWin: 1, gamesPerSet: 8, tieBreakPoints: 7, matchTieBreakPoints: 0)
        case .tieBreakOnly: return MatchRules(setsToWin: 1, gamesPerSet: 0, tieBreakPoints: 7, matchTieBreakPoints: 0)
        }
    }
}
