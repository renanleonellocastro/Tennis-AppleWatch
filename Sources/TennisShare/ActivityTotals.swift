import Foundation

/// The totals of the recorded activity, as the report shows them.
public struct ActivityTotals: Equatable, Sendable {
    public let start: Date?
    public let elapsedSeconds: Int
    public let timerSeconds: Int
    public let calories: Int?
    public let motion: Motion
    public let heart: HeartSummary?

    public init(start: Date?, elapsedSeconds: Int, timerSeconds: Int, calories: Int?, motion: Motion, heart: HeartSummary?) {
        self.start = start
        self.elapsedSeconds = elapsedSeconds
        self.timerSeconds = timerSeconds
        self.calories = calories
        self.motion = motion
        self.heart = heart
    }

    /// In the order of the snapshot: elapsed, timer, calories, steps, meters.
    var totals: [Int?] {
        [elapsedSeconds, timerSeconds, calories, motion.steps, motion.distanceMeters]
    }

    var heartTriple: [Int]? {
        heart.map { [$0.average, $0.maximum, $0.minimum] }
    }
}
