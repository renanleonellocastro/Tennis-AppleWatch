import Foundation

/// Measures the bodies of the functions of a Swift file. A body counts the
/// lines between its braces that hold code; the closing line counts only
/// when code comes before the brace on it.
public struct FunctionLengthMeasurer {
    private static let declaration = try! NSRegularExpression(
        pattern: #"\b(func\s+[^\s(<]+|init\??|deinit|subscript)|\bvar\s+\w+\s*:[^=]*\{\s*$"#)

    public init() {}

    public func bodies(in source: String) -> [FunctionBody] {
        var scanner = SourceScanner()
        let lines = scanner.lines(of: source)
        return lines.indices.compactMap { index in body(startingAt: index, in: lines) }
    }

    private func body(startingAt index: Int, in lines: [CodeLine]) -> FunctionBody? {
        let code = lines[index].code
        let range = NSRange(code.startIndex..., in: code)
        guard let match = Self.declaration.firstMatch(in: code, range: range) else { return nil }
        guard let span = BraceMatcher(lines: lines).span(from: index) else { return nil }
        let name = String(code[Range(match.range, in: code)!]).trimmingCharacters(in: .whitespaces)
        return FunctionBody(name: name, line: lines[index].number, length: span.bodyLength(in: lines))
    }
}
