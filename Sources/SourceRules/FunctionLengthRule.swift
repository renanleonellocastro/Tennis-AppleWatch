/// Rule 1 of docs/QUALITY.md: no body passes the limit of lines.
public struct FunctionLengthRule: Sendable {
    public static let defaultLimit = 10

    private let limit: Int

    public init(limit: Int = defaultLimit) {
        self.limit = limit
    }

    public func violations(in file: SourceFile) -> [RuleViolation] {
        FunctionLengthMeasurer().bodies(in: file.text).filter { $0.length > limit }.map {
            RuleViolation(path: file.path, line: $0.line, message: "\($0.name) has \($0.length) lines (limit \(limit))")
        }
    }
}
