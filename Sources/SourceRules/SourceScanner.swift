/// Turns Swift source into code lines: comments go, string literals become
/// empty quotes, block comments and multiline strings may span lines.
public struct SourceScanner {
    private var mode = ScanMode.code
    private var output = ""

    public init() {}

    public mutating func lines(of source: String) -> [CodeLine] {
        source.split(separator: "\n", omittingEmptySubsequences: false).enumerated().map { index, line in
            CodeLine(number: index + 1, code: scan(String(line)))
        }
    }

    private mutating func scan(_ line: String) -> String {
        output = ""
        var rest = Substring(line)
        while !rest.isEmpty {
            rest = step(rest)
        }
        if mode == .string {
            mode = .code
        }
        return output
    }

    private mutating func step(_ rest: Substring) -> Substring {
        switch mode {
        case .code: return stepInCode(rest)
        case .blockComment: return skip(rest, until: "*/", then: .code)
        case .string: return skip(rest, until: "\"", then: .code, keepingEnd: true)
        case .multilineString: return skip(rest, until: "\"\"\"", then: .code, keepingEnd: true)
        }
    }

    private mutating func stepInCode(_ rest: Substring) -> Substring {
        for opener in ScanOpener.all where rest.hasPrefix(opener.text) {
            return open(opener, in: rest)
        }
        output.append(rest.first!)
        return rest.dropFirst()
    }

    private mutating func open(_ opener: ScanOpener, in rest: Substring) -> Substring {
        guard let mode = opener.mode else { return "" }
        self.mode = mode
        if opener.isString {
            output += opener.text
        }
        return rest.dropFirst(opener.text.count)
    }

    private mutating func skip(_ rest: Substring, until end: String, then next: ScanMode, keepingEnd: Bool = false) -> Substring {
        if rest.hasPrefix("\\") {
            return rest.dropFirst(2)
        }
        guard rest.hasPrefix(end) else { return rest.dropFirst() }
        mode = next
        output += keepingEnd ? end : ""
        return rest.dropFirst(end.count)
    }
}
