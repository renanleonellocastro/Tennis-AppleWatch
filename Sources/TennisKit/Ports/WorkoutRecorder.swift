import TennisShare

/// The activity the watch records while a match or a practice is played:
/// heart rate, calories, motion and, when asked, the route. The adapter on
/// the watch saves it to Apple Health.
@MainActor
public protocol WorkoutRecorder: AnyObject {
    /// The newest heart rate reading, nil before the first one.
    var heartRate: Int? { get }
    /// Steps and meters since the activity started.
    var motion: Motion { get }

    func start(usesLocation: Bool) async throws
    func pause()
    func resume()
    /// Closes a lap: the end of a set or of a practice block.
    func markLap()
    /// Ends and saves the activity with the text values given.
    func finish(metadata: [String: String]) async -> RecordedWorkout
    func discard() async
}
