import Foundation

/// Raw deflate from the system: the zlib algorithm of Foundation writes a
/// bare deflate stream, with no zlib header and no checksum.
public struct RawDeflater: Deflating {
    public init() {}

    public func deflate(_ data: Data) throws -> Data {
        try (data as NSData).compressed(using: .zlib) as Data
    }
}
