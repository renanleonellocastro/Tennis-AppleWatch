import Foundation

/// Finds the types a Swift file declares at its top level: structs, classes,
/// enums, protocols and actors. Extensions are not new types.
public struct TypeDeclarationFinder {
    private static let declaration = try! NSRegularExpression(
        pattern: #"^(?:@\w+(?:\([^)]*\))?\s+)*(?:(?:public|internal|private|fileprivate|final|open)\s+)*(?:struct|class|enum|protocol|actor)\s+(\w+)"#)

    public init() {}

    public func typeNames(in source: String) -> [String] {
        var scanner = SourceScanner()
        var depth = 0
        return scanner.lines(of: source).compactMap { line in
            defer { depth += braceBalance(of: line.code) }
            return depth == 0 ? typeName(in: line.code) : nil
        }
    }

    private func typeName(in code: String) -> String? {
        let range = NSRange(code.startIndex..., in: code)
        guard let match = Self.declaration.firstMatch(in: code, range: range) else { return nil }
        return String(code[Range(match.range(at: 1), in: code)!])
    }

    private func braceBalance(of code: String) -> Int {
        code.reduce(0) { $0 + ($1 == "{" ? 1 : $1 == "}" ? -1 : 0) }
    }
}
