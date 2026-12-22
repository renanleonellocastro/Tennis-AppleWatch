import Foundation

/// A Swift file: where it is and what it holds.
public struct SourceFile: Sendable {
    public let path: String
    public let text: String

    public init(path: String, text: String) {
        self.path = path
        self.text = text
    }

    /// The file name without folder and extension.
    public var baseName: String {
        String((path as NSString).lastPathComponent.dropLast(".swift".count))
    }
}
