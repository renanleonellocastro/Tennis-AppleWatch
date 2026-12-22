/// The rules of the game in progress, worked out once when it starts.
struct GameRules: Equatable, Sendable {
    static let regularGamePoints = 4
    static let twoClear = 2

    let isTieBreak: Bool
    let target: Int
    let margin: Int

    func isWon(points: Int, lead: Int) -> Bool {
        points >= target && lead >= margin
    }
}
