import TennisCore

/// A break, set or match point and the player who holds it.
public struct PressureLabel: Equatable, Sendable {
    public enum Kind: Sendable {
        case breakPoint
        case setPoint
        case matchPoint
    }

    public let kind: Kind
    public let holder: Player

    /// The biggest point at stake now, if any.
    public static func of(_ state: MatchState) -> PressureLabel? {
        for player in Player.allCases where state.hasMatchPoint(player) {
            return PressureLabel(kind: .matchPoint, holder: player)
        }
        for player in Player.allCases where state.hasSetPoint(player) {
            return PressureLabel(kind: .setPoint, holder: player)
        }
        return state.hasBreakPoint(state.receiver) ? PressureLabel(kind: .breakPoint, holder: state.receiver) : nil
    }
}
