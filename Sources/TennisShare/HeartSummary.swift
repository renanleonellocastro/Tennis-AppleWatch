/// The heart rate of a whole activity, in beats per minute.
public struct HeartSummary: Equatable, Sendable {
    public let average: Int
    public let maximum: Int
    public let minimum: Int

    public init(average: Int, maximum: Int, minimum: Int) {
        self.average = average
        self.maximum = maximum
        self.minimum = minimum
    }
}
