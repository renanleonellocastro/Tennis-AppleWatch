/// A token that starts a comment or a string literal, in the order the
/// scanner tries them: the longest first.
struct ScanOpener: Sendable {
    let text: String
    /// Nil for a line comment, which ends the line.
    let mode: ScanMode?
    let isString: Bool

    static let all = [
        ScanOpener(text: "\"\"\"", mode: .multilineString, isString: true),
        ScanOpener(text: "//", mode: nil, isString: false),
        ScanOpener(text: "/*", mode: .blockComment, isString: false),
        ScanOpener(text: "\"", mode: .string, isString: true),
    ]
}
