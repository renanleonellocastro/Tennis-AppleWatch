import Foundation

/// Finds the body of a declaration: its first brace at or after the
/// declaration line, before any line that ends the declaration without one,
/// and the brace that closes it.
struct BraceMatcher {
    let lines: [CodeLine]

    func span(from start: Int) -> BraceSpan? {
        guard let open = openingLine(from: start) else { return nil }
        var depth = 0
        for index in open..<lines.count {
            if let column = closingColumn(in: lines[index].code, depth: &depth, isFirst: index == open) {
                let before = lines[index].code.prefix(column)
                return BraceSpan(open: open, close: index, isCodeBeforeClose: index > open && !before.allSatisfy(\.isWhitespace))
            }
        }
        return nil
    }

    private static let continuations = ["->", "throws", "where", "async", "rethrows", "{"]

    private func openingLine(from start: Int) -> Int? {
        var parentheses = 0
        for index in start..<lines.count {
            if opensBody(lines[index].code, parentheses: &parentheses) { return index }
            if parentheses == 0 && !continues(after: index) { return nil }
        }
        return nil
    }

    /// True when the line holds the brace of the body, outside the
    /// parentheses of the signature.
    private func opensBody(_ code: String, parentheses: inout Int) -> Bool {
        for character in code {
            parentheses += character == "(" ? 1 : character == ")" ? -1 : 0
            if character == "{" && parentheses == 0 { return true }
        }
        return false
    }

    private func continues(after index: Int) -> Bool {
        let rest = lines[(index + 1)...].first { !$0.isBlank }
        let next = rest?.code.trimmingCharacters(in: .whitespaces) ?? ""
        let current = lines[index].code.trimmingCharacters(in: .whitespaces)
        return current.hasSuffix(",") || current.hasSuffix("->") || Self.continuations.contains { next.hasPrefix($0) }
    }

    /// The column of the brace that brings the depth back to zero, if this
    /// line holds it. The first line starts counting at its first brace.
    private func closingColumn(in code: String, depth: inout Int, isFirst: Bool) -> Int? {
        let characters = Array(code)
        let start = isFirst ? characters.firstIndex(of: "{")! : 0
        for column in start..<characters.count {
            depth += characters[column] == "{" ? 1 : characters[column] == "}" ? -1 : 0
            if depth == 0 && characters[column] == "}" { return column }
        }
        return nil
    }
}
