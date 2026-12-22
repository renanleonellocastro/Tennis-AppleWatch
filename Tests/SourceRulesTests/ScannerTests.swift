import Testing
@testable import SourceRules

struct ScannerTests {
    private func code(_ source: String) -> [String] {
        var scanner = SourceScanner()
        return scanner.lines(of: source).map(\.code)
    }

    @Test func dropsCommentsAndEmptiesStrings() {
        #expect(code("let a = \"{ }\" // a { brace") == ["let a = \"\" "])
        #expect(code("let b = \"say \\\"{\\\"\"") == ["let b = \"\""])
        #expect(code("x /* { */ y") == ["x  y"])
    }

    @Test func followsBlockCommentsAndMultilineStrings() {
        #expect(code("a /* {\n } */ b") == ["a ", " b"])
        #expect(code("let s = \"\"\"\n{\n\"\"\"") == ["let s = \"\"\"", "", "\"\"\""])
    }

    @Test func closesAnOpenStringAtTheEndOfTheLine() {
        #expect(code("let s = \"open\nnext {") == ["let s = \"", "next {"])
    }

    @Test func knowsBlankLines() {
        var scanner = SourceScanner()
        let lines = scanner.lines(of: "  \n// only a comment\nx")
        #expect(lines.map(\.isBlank) == [true, true, false])
        #expect(lines.map(\.number) == [1, 2, 3])
    }
}
