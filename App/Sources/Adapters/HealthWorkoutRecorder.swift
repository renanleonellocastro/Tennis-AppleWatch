import Foundation
import HealthKit
import TennisKit
import TennisShare

/// Records a Tennis workout in Apple Health: heart rate, calories, steps,
/// distance, a lap at each set or block and, with GPS on, the route.
@MainActor
final class HealthWorkoutRecorder: NSObject, WorkoutRecorder {
    private let store = HKHealthStore()
    private var session: HKWorkoutSession?
    private var builder: HKLiveWorkoutBuilder?
    private var route: RouteRecorder?
    private var startDate: Date?
    private var heartSeries = HeartSeriesCollector()

    var heartRate: Int? {
        builder.flatMap { WorkoutStatistics(builder: $0).heartRate }
    }

    var motion: Motion {
        builder.map { WorkoutStatistics(builder: $0).motion } ?? .unknown
    }

    func start(usesLocation: Bool) async throws {
        try await store.requestAuthorization(toShare: HealthPermissions.share, read: HealthPermissions.read)
        let session = try HKWorkoutSession(healthStore: store, configuration: Self.configuration(usesLocation))
        let builder = session.associatedWorkoutBuilder()
        builder.dataSource = HKLiveWorkoutDataSource(healthStore: store, workoutConfiguration: session.workoutConfiguration)
        builder.delegate = self
        try await begin(session, builder, usesLocation: usesLocation)
    }

    private func begin(_ session: HKWorkoutSession, _ builder: HKLiveWorkoutBuilder, usesLocation: Bool) async throws {
        let date = Date()
        (self.session, self.builder, startDate) = (session, builder, date)
        route = usesLocation ? RouteRecorder(store: store) : nil
        route?.start()
        session.startActivity(with: date)
        try await builder.beginCollection(at: date)
    }

    private static func configuration(_ usesLocation: Bool) -> HKWorkoutConfiguration {
        let configuration = HKWorkoutConfiguration()
        configuration.activityType = .tennis
        configuration.locationType = usesLocation ? .outdoor : .unknown
        return configuration
    }

    func pause() {
        session?.pause()
    }

    func resume() {
        session?.resume()
    }

    func markLap() {
        let now = Date()
        let lap = HKWorkoutEvent(type: .lap, dateInterval: DateInterval(start: now, duration: 0), metadata: nil)
        builder?.addWorkoutEvents([lap]) { _, _ in }
    }

    func finish(metadata: [String: String]) async -> RecordedWorkout {
        let end = Date()
        session?.end()
        guard let builder else { return Self.empty }
        try? await builder.endCollection(at: end)
        try? await builder.addMetadata(metadata)
        let recorded = recorded(builder, end: end)
        if let workout = try? await builder.finishWorkout() {
            await route?.finish(with: workout)
        }
        return recorded
    }

    private func recorded(_ builder: HKLiveWorkoutBuilder, end: Date) -> RecordedWorkout {
        let statistics = WorkoutStatistics(builder: builder)
        let elapsed = startDate.map { Int(end.timeIntervalSince($0)) } ?? 0
        let totals = ActivityTotals(start: startDate, elapsedSeconds: elapsed, timerSeconds: Int(builder.elapsedTime),
                                    calories: statistics.calories, motion: statistics.motion, heart: statistics.heart)
        let positions = startDate.flatMap { self.route?.points(since: $0) } ?? []
        return RecordedWorkout(totals: totals, heartSeries: heartSeries.samples, route: positions)
    }

    private static let empty = RecordedWorkout(
        totals: ActivityTotals(start: nil, elapsedSeconds: 0, timerSeconds: 0, calories: nil, motion: .unknown, heart: nil),
        heartSeries: [])

    func discard() async {
        session?.end()
        try? await builder?.endCollection(at: Date())
        builder?.discardWorkout()
    }

    func noteHeartRate() {
        guard let startDate, let beats = heartRate else { return }
        heartSeries.add(beats, secondsSinceStart: Int(Date().timeIntervalSince(startDate)))
    }
}
