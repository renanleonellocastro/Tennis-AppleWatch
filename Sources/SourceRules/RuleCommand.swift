import Foundation

/// One run of the gate: `functions` and `types` take folders, `coverage` the
/// exported JSON and then the measured folders, `strings` the catalogs with
/// the reference first.
public struct RuleCommand: Sendable {
    public enum Failure: Error, Equatable {
        case usage
    }

    private let files: any FileSource

    public init(files: any FileSource = DiskFileSource()) {
        self.files = files
    }

    public func run(_ arguments: [String]) throws -> [RuleViolation] {
        guard let name = arguments.first, arguments.count > 1 else { throw Failure.usage }
        let operands = Array(arguments.dropFirst())
        switch name {
        case "functions": return try sourceFiles(in: operands).flatMap(FunctionLengthRule().violations)
        case "types": return try sourceFiles(in: operands).flatMap(OneTypePerFileRule().violations)
        case "coverage": return try coverage(operands)
        case "strings": return StringCatalogRule().violations(in: try operands.map { ($0, try files.read($0)) })
        default: throw Failure.usage
        }
    }

    private func sourceFiles(in folders: [String]) throws -> [SourceFile] {
        try folders.flatMap { try files.swiftFiles(under: $0) }.map { SourceFile(path: $0, text: try files.read($0)) }
    }

    private func coverage(_ operands: [String]) throws -> [RuleViolation] {
        let json = Data(try files.read(operands[0]).utf8)
        return try CoverageReport(json: json, measuring: Array(operands.dropFirst())).violations()
    }
}
