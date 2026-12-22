/// One line of Swift source with its comments and the text of its string
/// literals removed, so braces and keywords inside them do not count.
public struct CodeLine: Equatable, Sendable {
    public let number: Int
    public let code: String

    public var isBlank: Bool {
        code.allSatisfy(\.isWhitespace)
    }
}
