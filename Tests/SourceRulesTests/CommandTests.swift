import Foundation
import Testing
@testable import SourceRules

struct CommandTests {
    private let coverage = """
        {"data": [{"files": [
          {"filename": "/r/Sources/Core/A.swift", "summary": {"lines": {"percent": 100}, "regions": {"percent": 100}}},
          {"filename": "/r/Sources/Core/B.swift", "summary": {"lines": {"percent": 90}, "regions": {"percent": 100}}},
          {"filename": "/r/Tests/C.swift", "summary": {"lines": {"percent": 10}, "regions": {"percent": 10}}}
        ]}]}
        """
    private var files: MemoryFileSource {
        MemoryFileSource(files: [
            "cov.json": coverage, "Src/Fine.swift": "struct Fine {}", "Src/Odd.swift": "struct Even {}",
            "en.strings": "\"a\" = \"A\";\n\"b\" = \"B\";", "pt.strings": "\"a\" = \"\";\n\"c\" = \"C\";",
        ])
    }

    @Test func checksTypesAndFunctions() throws {
        let command = RuleCommand(files: files)
        #expect(try command.run(["types", "Src"]).map(\.path) == ["Src/Odd.swift"])
        #expect(try command.run(["functions", "Src"]).isEmpty)
    }

    @Test func checksCoverageOfTheMeasuredFolders() throws {
        let violations = try RuleCommand(files: files).run(["coverage", "cov.json", "Core"])
        #expect(violations.map(\.description) == ["/r/Sources/Core/B.swift:1: coverage lines 90.00%, regions 100.00%"])
    }

    @Test func checksStringCatalogs() throws {
        let messages = try RuleCommand(files: files).run(["strings", "en.strings", "pt.strings"]).map(\.message)
        #expect(messages == ["missing key b", "unknown key c", "empty text for a"])
        #expect(StringCatalogRule().violations(in: []).isEmpty)
        #expect(StringCatalogRule.entries(of: "not a catalog {").isEmpty)
    }

    @Test func refusesUnknownCommands() {
        #expect(throws: RuleCommand.Failure.usage) { try RuleCommand(files: files).run(["types"]) }
        #expect(throws: RuleCommand.Failure.usage) { try RuleCommand(files: files).run(["paint", "x"]) }
    }

    @Test func readsTheDisk() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).path
        try FileManager.default.createDirectory(atPath: folder, withIntermediateDirectories: true)
        try "struct T {}".write(toFile: folder + "/T.swift", atomically: true, encoding: .utf8)
        let disk = DiskFileSource()
        #expect(try disk.swiftFiles(under: folder) == [folder + "/T.swift"])
        #expect(try disk.read(folder + "/T.swift") == "struct T {}")
        #expect(SourceFile(path: "NoFolder.swift", text: "").baseName == "NoFolder")
    }
}
