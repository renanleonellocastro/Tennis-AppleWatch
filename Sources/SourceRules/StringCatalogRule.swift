import Foundation

/// The string catalogs of every language hold the same keys as the English
/// one, with no empty text.
public struct StringCatalogRule: Sendable {
    public init() {}

    /// Catalogs by path; the first one is the reference.
    public func violations(in catalogs: [(path: String, text: String)]) -> [RuleViolation] {
        let parsed = catalogs.map { (path: $0.path, entries: Self.entries(of: $0.text)) }
        guard let reference = parsed.first else { return [] }
        return parsed.flatMap { catalog in compare(catalog, with: Set(reference.entries.keys)) }
    }

    private func compare(_ catalog: (path: String, entries: [String: String]), with keys: Set<String>) -> [RuleViolation] {
        let missing = keys.subtracting(catalog.entries.keys).sorted().map { "missing key \($0)" }
        let extra = Set(catalog.entries.keys).subtracting(keys).sorted().map { "unknown key \($0)" }
        let empty = catalog.entries.filter { $0.value.isEmpty }.keys.sorted().map { "empty text for \($0)" }
        return (missing + extra + empty).map { RuleViolation(path: catalog.path, line: 1, message: $0) }
    }

    /// The pairs of a `.strings` file; none when it does not parse.
    static func entries(of text: String) -> [String: String] {
        let data = Data(text.utf8)
        let list = try? PropertyListSerialization.propertyList(from: data, format: nil)
        return list as? [String: String] ?? [:]
    }
}
