/// The snapshot with the two names and the language, laid out as the web
/// report decodes it: the snapshot keys, with the heart rate series packed
/// and the court track packed into columns of differences.
struct SharePayload: Encodable {
    private static let heartColumns = 2
    private static let trackColumns = 3

    let snapshot: ShareSnapshot
    let names: [String]
    let language: String

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: ShareKey.self)
        try container.encode(ShareSnapshot.version, forKey: .version)
        try container.encode(snapshot.body.kind, forKey: .kind)
        try encodeActivity(into: &container)
        try snapshot.body.encode(into: &container)
        try encodeSeries(into: &container)
        try container.encode(names, forKey: .names)
        try container.encode(language, forKey: .language)
    }

    private func encodeActivity(into container: inout KeyedEncodingContainer<ShareKey>) throws {
        let activity = snapshot.activity
        try container.encode(activity.start.map(StartTimeText.of), forKey: .start)
        try container.encode(activity.totals, forKey: .totals)
        try container.encode(activity.heartTriple, forKey: .heart)
    }

    private func encodeSeries(into container: inout KeyedEncodingContainer<ShareKey>) throws {
        let rows = snapshot.heartSeries.map { [$0.secondsSinceStart, $0.beatsPerMinute] }
        try container.encode(DeltaColumns.of(rows, width: Self.heartColumns), forKey: .heartSeries)
        let track = CourtFit.track(of: snapshot.route).map { DeltaColumns.of($0, width: Self.trackColumns) }
        try container.encode(track, forKey: .track)
    }
}
