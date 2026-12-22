import HealthKit
import TennisShare

/// The totals of a live workout, read from the statistics of its builder.
struct WorkoutStatistics {
    let builder: HKLiveWorkoutBuilder

    var heartRate: Int? {
        let statistics = builder.statistics(for: HKQuantityType(.heartRate))
        return statistics?.mostRecentQuantity().map(Self.beatsPerMinute)
    }

    var motion: Motion {
        Motion(steps: sum(.stepCount, .count()), distanceMeters: sum(.distanceWalkingRunning, .meter()))
    }

    var calories: Int? {
        sum(.activeEnergyBurned, .kilocalorie())
    }

    var heart: HeartSummary? {
        guard let statistics = builder.statistics(for: HKQuantityType(.heartRate)),
              let average = statistics.averageQuantity(), let maximum = statistics.maximumQuantity(),
              let minimum = statistics.minimumQuantity() else { return nil }
        return HeartSummary(average: Self.beatsPerMinute(average), maximum: Self.beatsPerMinute(maximum),
                            minimum: Self.beatsPerMinute(minimum))
    }

    private func sum(_ identifier: HKQuantityTypeIdentifier, _ unit: HKUnit) -> Int? {
        builder.statistics(for: HKQuantityType(identifier))?.sumQuantity().map { Int($0.doubleValue(for: unit).rounded()) }
    }

    static func beatsPerMinute(_ quantity: HKQuantity) -> Int {
        Int(quantity.doubleValue(for: HKUnit.count().unitDivided(by: .minute())).rounded())
    }
}
