/// What one applied entry did, as flags that add up: the point that ends a
/// set reports point, game and set together. A first serve fault is empty.
public struct Outcome: OptionSet, Sendable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public static let point = Outcome(rawValue: 1)
    public static let game = Outcome(rawValue: 2)
    public static let set = Outcome(rawValue: 4)
    public static let match = Outcome(rawValue: 8)
}
