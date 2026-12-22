/// The counters kept for each player, in the order of the shared data format.
public enum Statistic: Int, CaseIterable, Sendable {
    case servicePoints = 0
    case firstServesIn
    case firstServePointsWon
    case secondServePointsWon
    case doubleFaults
    case serviceGamesPlayed
    case serviceGamesWon
    case breakPointChances
    case breakPointsWon
    case pointsWon
    case longestRun
    case winners
    case aces
    case errorsNet
    case errorsOut

    /// The counter of a point ending, nil for a point with no ending.
    public static func counting(_ ending: Ending) -> Statistic? {
        switch ending {
        case .none: return nil
        case .winner: return .winners
        case .ace: return .aces
        case .errorNet: return .errorsNet
        case .errorOut: return .errorsOut
        }
    }
}
