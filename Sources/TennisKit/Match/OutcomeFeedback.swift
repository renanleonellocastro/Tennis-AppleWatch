import TennisCore

/// The vibration and the notice that follow an entry.
struct OutcomeFeedback: Equatable {
    let haptic: Haptic
    let notice: MatchNotice?

    init(outcome: Outcome, state: MatchState) {
        if outcome.contains(.match) {
            (haptic, notice) = (.matchOver, nil)
        } else if state.isChangeOfEndsDue {
            (haptic, notice) = (.changeEnds, .changeEnds)
        } else if outcome.contains(.set) {
            (haptic, notice) = (.set, .set)
        } else {
            (haptic, notice) = Self.plain(outcome)
        }
    }

    private static func plain(_ outcome: Outcome) -> (Haptic, MatchNotice?) {
        if outcome.contains(.game) { return (.game, .game) }
        return outcome.contains(.point) ? (.point, nil) : (.fault, nil)
    }
}
