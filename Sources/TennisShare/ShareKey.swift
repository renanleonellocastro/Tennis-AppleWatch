/// The keys of the snapshot inside a share link, as the web report reads
/// them (viewer/js/report/snapshot.js and share.js of the Garmin app).
enum ShareKey: String, CodingKey {
    case version = "v"
    case kind
    case start
    case totals
    case heart
    case setup
    case entries
    case outs
    case times
    case sets
    case log
    case blocks
    case heartSeries = "hr"
    case track
    case names
    case language = "lang"
}
