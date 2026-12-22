import Foundation

/// Builds the share link of the web report: the snapshot and the two names,
/// compressed into the fragment of the address (the part after `#`), which a
/// browser never sends to a server.
public struct ShareLinkEncoder: Sendable {
    public static let viewerAddress = "https://renanleonellocastro.github.io/Tennis/"
    static let fragmentPrefix = "#r="

    private let deflater: any Deflating

    public init(deflater: any Deflating = RawDeflater()) {
        self.deflater = deflater
    }

    /// The fragment that carries a report, for example `#r=7VhNb9w2EP0r`.
    public func fragment(for snapshot: ShareSnapshot, names: [String], language: String) throws -> String {
        let payload = SharePayload(snapshot: snapshot, names: names, language: language)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        let compressed = try deflater.deflate(try encoder.encode(payload))
        return Self.fragmentPrefix + Base64URL.encode(compressed)
    }

    public func link(for snapshot: ShareSnapshot, names: [String], language: String) throws -> URL {
        let fragment = try fragment(for: snapshot, names: names, language: language)
        return URL(string: Self.viewerAddress + fragment)!
    }
}
