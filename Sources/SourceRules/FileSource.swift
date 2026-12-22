import Foundation

/// Reads the files a rule checks. Tests hand in their own.
public protocol FileSource: Sendable {
    func swiftFiles(under folder: String) throws -> [String]
    func read(_ path: String) throws -> String
}
