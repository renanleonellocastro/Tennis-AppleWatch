import TennisCore

/// A point log entry packed as the shared data format carries it
/// (docs/DATA_FORMAT.md of the Garmin app): result, ending, heart rate and
/// match clock. The side of a ball out travels on its own.
enum EntryWord {
    private static let result = BitField(shift: 0, width: 2)
    private static let ending = BitField(shift: 2, width: 3)
    private static let heartRate = BitField(shift: 5, width: 8)
    private static let clock = BitField(shift: 13, width: 18)

    static func pack(_ entry: PointEntry) -> UInt32 {
        result.place(entry.result.code)
            | ending.place(entry.ending.rawValue)
            | heartRate.place(entry.heartRate ?? 0)
            | clock.place(entry.moment.clockSeconds)
    }
}
