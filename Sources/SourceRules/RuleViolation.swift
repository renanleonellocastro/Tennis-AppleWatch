/// A place in the code that breaks a rule of docs/QUALITY.md.
public struct RuleViolation: Equatable, Sendable, CustomStringConvertible {
    public let path: String
    public let line: Int
    public let message: String

    public var description: String {
        "\(path):\(line): \(message)"
    }
}
