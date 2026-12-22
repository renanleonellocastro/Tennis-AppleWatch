/// Steps and meters covered in a part of the activity; nil when the watch
/// could not tell.
public struct Motion: Equatable, Sendable {
    public let steps: Int?
    public let distanceMeters: Int?

    public init(steps: Int?, distanceMeters: Int?) {
        self.steps = steps
        self.distanceMeters = distanceMeters
    }

    public static let unknown = Motion(steps: nil, distanceMeters: nil)
}
