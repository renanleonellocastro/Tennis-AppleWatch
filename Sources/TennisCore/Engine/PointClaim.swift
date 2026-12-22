/// A point as the player reports it: who won it and how it ended.
public struct PointClaim: Equatable, Sendable {
    public let winner: Player
    public let ending: Ending
    public let outSide: OutSide

    public init(winner: Player, ending: Ending, outSide: OutSide = .unknown) {
        self.winner = winner
        self.ending = ending
        self.outSide = outSide
    }

    /// A point with no ending, as simple mode logs it.
    public static func plain(_ winner: Player) -> PointClaim {
        PointClaim(winner: winner, ending: .none)
    }

    func entry(heartRate: Int?, moment: EntryMoment) -> PointEntry {
        PointEntry(result: .point(winner), ending: ending, outSide: outSide, heartRate: heartRate, moment: moment)
    }
}
