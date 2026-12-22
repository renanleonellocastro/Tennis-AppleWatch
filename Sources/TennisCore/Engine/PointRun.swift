/// The run of points in a row in progress.
struct PointRun: Equatable, Sendable {
    private(set) var player: Player?
    private(set) var length = 0

    mutating func extend(with winner: Player) {
        length = winner == player ? length + 1 : 1
        player = winner
    }
}
