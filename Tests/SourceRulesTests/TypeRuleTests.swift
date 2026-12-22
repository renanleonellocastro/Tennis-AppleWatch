import Testing
@testable import SourceRules

struct TypeRuleTests {
    @Test func findsTopLevelTypesOnly() {
        let source = "@MainActor public final class Box {\n    struct Inner {}\n}\nextension Box {}\nenum Kind: Int {}"
        #expect(TypeDeclarationFinder().typeNames(in: source) == ["Box", "Kind"])
    }

    @Test func wantsOneTypeNamedLikeTheFile() {
        let rule = OneTypePerFileRule()
        #expect(rule.violations(in: SourceFile(path: "a/Box.swift", text: "struct Box {}")).isEmpty)
        #expect(rule.violations(in: SourceFile(path: "a/Box+More.swift", text: "extension Box {}")).isEmpty)
        let renamed = rule.violations(in: SourceFile(path: "a/Crate.swift", text: "protocol Box {}"))
        #expect(renamed.map(\.message) == ["declares Box but is named Crate"])
        let two = rule.violations(in: SourceFile(path: "Two.swift", text: "struct A {}\nactor B {}"))
        #expect(two.map(\.message) == ["declares 2 types: A, B"])
    }
}
