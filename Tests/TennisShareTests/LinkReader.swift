import Foundation
import Testing
@testable import TennisShare

/// Reads back the JSON of a fragment written with the plain deflater.
enum LinkReader {
    static func json(of fragment: String) throws -> [String: Any] {
        var text = String(fragment.dropFirst(ShareLinkEncoder.fragmentPrefix.count))
        text = text.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        text += String(repeating: "=", count: (4 - text.count % 4) % 4)
        let data = try #require(Data(base64Encoded: text))
        return try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
    }
}
