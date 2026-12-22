import Foundation

/// Reads the JSON that `swift test --enable-code-coverage` exports (the
/// llvm-cov export format) and keeps the files of the measured folders.
public struct CoverageReport: Sendable {
    public let files: [CoverageFile]

    public init(json: Data, measuring folders: [String]) throws {
        let export = try JSONDecoder().decode(CoverageExport.self, from: json)
        files = export.data.flatMap(\.files).filter { file in
            folders.contains { file.filename.contains("/\($0)/") }
        }.map(\.coverage)
    }

    /// Every file under the full mark, as a violation.
    public func violations(required percent: Double = 100) -> [RuleViolation] {
        files.filter { $0.linePercent < percent || $0.regionPercent < percent }.map {
            let numbers = String(format: "lines %.2f%%, regions %.2f%%", $0.linePercent, $0.regionPercent)
            return RuleViolation(path: $0.path, line: 1, message: "coverage \(numbers)")
        }
    }
}
