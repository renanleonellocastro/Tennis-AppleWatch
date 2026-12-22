/// The averages the court fit needs, computed as the web report computes
/// them, so both place the player on the same spot.
enum TrackMath {
    static func mean(_ values: [Double]) -> Double {
        values.reduce(0, +) / Double(values.count)
    }

    static func median(_ values: [Double]) -> Double {
        let ordered = values.sorted()
        let middle = ordered.count / 2
        return ordered.count % 2 == 1 ? ordered[middle] : (ordered[middle - 1] + ordered[middle]) / 2
    }

    /// The value at a fraction of the sorted list; the index rounds a tie
    /// to the even neighbor, as Python does.
    static func percentile(_ values: [Double], _ fraction: Double) -> Double {
        let index = (fraction * Double(values.count - 1)).rounded(.toNearestOrEven)
        return values.sorted()[Int(index)]
    }

    /// Whole decimeters, a tie rounding up as in JavaScript, never -0.
    static func decimeters(_ meters: Double) -> Int {
        Int((meters * 10 + 0.5).rounded(.down))
    }
}
