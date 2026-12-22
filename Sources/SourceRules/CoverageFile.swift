/// The coverage of one file, in percent of its lines and of its regions.
public struct CoverageFile: Equatable, Sendable {
    public let path: String
    public let linePercent: Double
    public let regionPercent: Double
}
