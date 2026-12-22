import TennisShare

/// Motion as it is stored with a match.
public struct StoredMotion: Equatable, Codable, Sendable {
    public let steps: Int?
    public let distanceMeters: Int?

    public init(_ motion: Motion) {
        steps = motion.steps
        distanceMeters = motion.distanceMeters
    }

    public var motion: Motion {
        Motion(steps: steps, distanceMeters: distanceMeters)
    }
}
