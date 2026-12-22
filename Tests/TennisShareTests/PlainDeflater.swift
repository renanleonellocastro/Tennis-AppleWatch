import Foundation
import TennisShare

/// Leaves the bytes as they are, so a test can read the JSON of a link.
struct PlainDeflater: Deflating {
    func deflate(_ data: Data) throws -> Data {
        data
    }
}
