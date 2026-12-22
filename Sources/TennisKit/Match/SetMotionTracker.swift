import TennisShare

/// The steps and meters of each closed set, from the totals of the
/// recorder at the end of each set.
struct SetMotionTracker: Equatable, Sendable {
    private(set) var sets: [Motion]
    private var lastTotal = Motion(steps: 0, distanceMeters: 0)

    init(sets: [Motion]) {
        self.sets = sets
    }

    mutating func closeSet(total: Motion) {
        sets.append(Motion(steps: Self.difference(total.steps, lastTotal.steps),
                           distanceMeters: Self.difference(total.distanceMeters, lastTotal.distanceMeters)))
        lastTotal = total
    }

    /// Sets undone by a correction lose their motion.
    mutating func keep(_ count: Int) {
        sets = Array(sets.prefix(count))
    }

    private static func difference(_ now: Int?, _ before: Int?) -> Int? {
        guard let now, let before else { return nil }
        return now - before
    }
}
