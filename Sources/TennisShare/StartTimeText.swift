import Foundation

/// The start of an activity as the report reads it: UTC, whole seconds,
/// for example `2026-12-22T14:05:09+00:00`.
enum StartTimeText {
    static func of(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss'+00:00'"
        return formatter.string(from: date)
    }
}
