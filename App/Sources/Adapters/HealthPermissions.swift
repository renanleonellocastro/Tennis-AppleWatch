import HealthKit

/// What the app reads from and writes to Apple Health.
enum HealthPermissions {
    static let read: Set<HKObjectType> = [
        HKQuantityType(.heartRate), HKQuantityType(.activeEnergyBurned), HKQuantityType(.stepCount),
        HKQuantityType(.distanceWalkingRunning), HKObjectType.workoutType(),
    ]

    static let share: Set<HKSampleType> = [HKObjectType.workoutType(), HKSeriesType.workoutRoute()]
}
