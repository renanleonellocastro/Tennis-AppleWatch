import Testing
@testable import SourceRules

struct FunctionLengthTests {
    private func lengths(_ source: String) -> [String: Int] {
        Dictionary(uniqueKeysWithValues: FunctionLengthMeasurer().bodies(in: source).map { ($0.name, $0.length) })
    }

    @Test func countsTheLinesWithCodeBetweenTheBraces() {
        let source = "func a() {\n    one()\n\n    // why\n    two()\n}\nfunc b() { one() }\nfunc c() {\n    one() }"
        #expect(lengths(source) == ["func a": 2, "func b": 0, "func c": 1])
    }

    @Test func readsSignaturesOverSeveralLines() {
        let source = "init(a: Int,\n     b: Int)\n    throws\n{\n    one()\n}\nfunc f(\n    x: Int\n) -> Int {\n    x\n}"
        #expect(lengths(source) == ["init": 1, "func f": 1])
    }

    @Test func measuresComputedPropertiesAndSkipsRequirements() {
        let source = "var body: some View {\n    Text()\n}\nfunc required() throws\n\nlet x = 1\nfunc g() -> Int\n= 3"
        #expect(lengths(source) == ["var body: some View {": 1])
    }

    @Test func skipsADeclarationThatNeverOpens() {
        #expect(lengths("func dangling(").isEmpty)
        #expect(lengths("func last()").isEmpty)
        #expect(lengths("func open() {\n one()").isEmpty)
    }

    @Test func ruleReportsLongBodies() {
        let file = SourceFile(path: "A/Long.swift", text: "func long() {\n" + String(repeating: "x()\n", count: 11) + "}")
        let violations = FunctionLengthRule().violations(in: file)
        #expect(violations.map(\.description) == ["A/Long.swift:1: func long has 11 lines (limit 10)"])
        #expect(FunctionLengthRule(limit: 11).violations(in: file).isEmpty)
    }
}
