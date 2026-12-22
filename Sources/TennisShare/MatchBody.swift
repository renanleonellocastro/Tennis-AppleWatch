import TennisCore

/// The match part of a snapshot: the packed entries the report replays, the
/// side of every ball out, when each entry was marked and the motion of each
/// set.
struct MatchBody: SnapshotBody {
    let setup: UInt32
    let entries: [UInt32]
    let outs: [Int]
    let times: [Int]
    let sets: [Motion]

    var kind: String {
        "match"
    }

    init(record: MatchRecord) {
        setup = SetupWord.pack(record.setup, tags: record.tags)
        entries = record.log.map(EntryWord.pack)
        outs = record.log.map(\.outSide.rawValue)
        times = record.log.map(\.moment.elapsedSeconds)
        sets = record.setMotions
    }

    func encode(into container: inout KeyedEncodingContainer<ShareKey>) throws {
        try container.encode(setup, forKey: .setup)
        try container.encode(entries, forKey: .entries)
        try container.encode(outs, forKey: .outs)
        try container.encode(times, forKey: .times)
        try container.encode(sets.map { [$0.steps, $0.distanceMeters] }, forKey: .sets)
        let recovered = entries.count
        try container.encode([recovered, recovered, 0], forKey: .log)
    }
}
