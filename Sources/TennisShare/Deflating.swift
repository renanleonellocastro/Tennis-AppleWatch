import Foundation

/// Compresses bytes with raw deflate (RFC 1951), the format the browser
/// reads with `DecompressionStream('deflate-raw')`.
public protocol Deflating: Sendable {
    func deflate(_ data: Data) throws -> Data
}
