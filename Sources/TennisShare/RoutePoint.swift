/// One GPS position of a workout, in seconds since the activity started.
public struct RoutePoint: Equatable, Sendable {
    public let secondsSinceStart: Int
    public let latitude: Double
    public let longitude: Double

    public init(secondsSinceStart: Int, latitude: Double, longitude: Double) {
        self.secondsSinceStart = secondsSinceStart
        self.latitude = latitude
        self.longitude = longitude
    }
}
