/// When the first and the last point were played on the match clock.
struct PointTimes: Equatable, Sendable {
    private(set) var count = 0
    private(set) var firstSeconds = 0
    private(set) var lastSeconds = 0

    mutating func note(_ clockSeconds: Int) {
        if count == 0 {
            firstSeconds = clockSeconds
        }
        lastSeconds = clockSeconds
        count += 1
    }
}
