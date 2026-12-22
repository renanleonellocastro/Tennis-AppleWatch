/// How long the games took on the match clock.
struct GameTimes: Equatable, Sendable {
    private(set) var count = 0
    private(set) var totalSeconds = 0
    private(set) var longestSeconds = 0
    private var currentStart = 0

    mutating func closeGame(at clockSeconds: Int) {
        let seconds = clockSeconds - currentStart
        currentStart = clockSeconds
        count += 1
        totalSeconds += seconds
        longestSeconds = max(longestSeconds, seconds)
    }
}
