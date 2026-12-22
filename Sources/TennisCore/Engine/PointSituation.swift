/// What was at stake right before an entry that ends a point.
struct PointSituation: Sendable {
    let server: Player
    let winner: Player
    let wasSecondServe: Bool
    let wasTieBreak: Bool
    let breakPointHolder: Player?
    let decidingHeartRate: Int?

    init(state: MatchState, entry: PointEntry) {
        server = state.server
        winner = state.pointWinner(of: entry)
        wasSecondServe = state.isSecondServe
        wasTieBreak = state.isTieBreak
        let receiver = state.receiver
        breakPointHolder = !state.isTieBreak && state.hasGamePoint(receiver) ? receiver : nil
        decidingHeartRate = state.isDecidingPoint ? entry.heartRate : nil
    }
}
