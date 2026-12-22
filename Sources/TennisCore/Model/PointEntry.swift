/// One thing the player marked: a point won by either player or a serve
/// fault, with the moment it happened. The ordered list of entries is the
/// single source of truth of a match.
public struct PointEntry: Equatable, Codable, Sendable {
    public let result: PointResult
    public let ending: Ending
    public let outSide: OutSide
    public let heartRate: Int?
    public let moment: EntryMoment

    public init(result: PointResult, ending: Ending, outSide: OutSide, heartRate: Int?, moment: EntryMoment) {
        self.result = result
        self.ending = ending
        self.outSide = ending == .errorOut ? outSide : .unknown
        self.heartRate = heartRate
        self.moment = moment
    }

    public static func fault(heartRate: Int?, moment: EntryMoment) -> PointEntry {
        PointEntry(result: .fault, ending: .none, outSide: .unknown, heartRate: heartRate, moment: moment)
    }

    public var isFault: Bool {
        result == .fault
    }
}
