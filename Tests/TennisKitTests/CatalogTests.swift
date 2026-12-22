import Foundation
import Testing
@testable import TennisKit

/// The English catalog holds exactly the keys of `TextKey`; the source rule
/// `strings` then holds every other language to the English one.
struct CatalogTests {
    @Test func englishCatalogMatchesTextKey() throws {
        let file = URL(filePath: #filePath).deletingLastPathComponent().appending(path: "../../App/Resources/en.lproj/Localizable.strings")
        let catalog = try #require(NSDictionary(contentsOf: file.standardizedFileURL) as? [String: String])
        #expect(Set(catalog.keys) == Set(TextKey.allCases.map(\.rawValue)))
    }
}
