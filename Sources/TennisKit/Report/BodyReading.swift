/// The heart rate and calories of the activity, for the body page.
public struct BodyReading: Equatable, Sendable {
    public let averageHeartRate: Int?
    public let maxHeartRate: Int?
    public let calories: Int?

    public init(averageHeartRate: Int?, maxHeartRate: Int?, calories: Int?) {
        self.averageHeartRate = averageHeartRate
        self.maxHeartRate = maxHeartRate
        self.calories = calories
    }
}
