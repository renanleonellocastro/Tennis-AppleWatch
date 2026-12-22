import Foundation
import SourceRules

// The quality gates of `make check` (docs/QUALITY.md). Prints every
// violation and fails when there is one.
do {
    let violations = try RuleCommand().run(Array(CommandLine.arguments.dropFirst()))
    violations.forEach { print($0) }
    exit(violations.isEmpty ? 0 : 1)
} catch RuleCommand.Failure.usage {
    print("usage: source-rules functions|types <folder>... | coverage <json> <folder>... | strings <file>...")
    exit(2)
}
