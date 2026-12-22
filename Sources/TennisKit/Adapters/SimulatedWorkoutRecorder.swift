import Foundation
import TennisShare

/// A recorder with made up but steady readings, for the simulator, the user
/// interface tests and the screenshots, where Apple Health is not at hand.
@MainActor
public final class SimulatedWorkoutRecorder: WorkoutRecorder {
    private static let start = Date(timeIntervalSince1970: 1_766_412_000)

    public private(set) var isRunning = false
    public private(set) var laps = 0
    public private(set) var savedMetadata: [String: String]?
    public private(set) var usesLocation = false
    public let heartRate: Int?

    public init(heartRate: Int? = 132) {
        self.heartRate = heartRate
    }

    public var motion: Motion {
        Motion(steps: 1_000 * (laps + 1), distanceMeters: 600 * (laps + 1))
    }

    public func start(usesLocation: Bool) async throws {
        self.usesLocation = usesLocation
        isRunning = true
    }

    public func pause() {
        isRunning = false
    }

    public func resume() {
        isRunning = true
    }

    public func markLap() {
        laps += 1
    }

    public func finish(metadata: [String: String]) async -> RecordedWorkout {
        savedMetadata = metadata
        isRunning = false
        let heart = HeartSummary(average: 132, maximum: 171, minimum: 88)
        let totals = ActivityTotals(start: Self.start, elapsedSeconds: 4_200, timerSeconds: 4_000, calories: 520,
                                    motion: motion, heart: heart)
        let series = (0..<60).map { HeartSample(secondsSinceStart: $0 * 60, beatsPerMinute: 110 + $0 % 40) }
        return RecordedWorkout(totals: totals, heartSeries: series, route: usesLocation ? SimulatedRoute.points : [])
    }

    public func discard() async {
        isRunning = false
    }
}
