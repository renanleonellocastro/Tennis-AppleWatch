/// One type per file, and the file is named after it. A file with no type
/// holds extensions or top level code and is free.
public struct OneTypePerFileRule: Sendable {
    public init() {}

    public func violations(in file: SourceFile) -> [RuleViolation] {
        let names = TypeDeclarationFinder().typeNames(in: file.text)
        if names.count > 1 {
            return [violation(file, "declares \(names.count) types: \(names.joined(separator: ", "))")]
        }
        if let name = names.first, name != file.baseName {
            return [violation(file, "declares \(name) but is named \(file.baseName)")]
        }
        return []
    }

    private func violation(_ file: SourceFile, _ message: String) -> RuleViolation {
        RuleViolation(path: file.path, line: 1, message: message)
    }
}
