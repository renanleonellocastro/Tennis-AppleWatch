import Foundation
import TennisCore

/// The last choices of the player, in the user defaults.
public struct DefaultsPreferenceStore: PreferenceStore, @unchecked Sendable {
    private static let setupKey = "setup"
    private static let tagsKey = "tags"
    private static let locationKey = "usesLocation"

    private let defaults: UserDefaults

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    public var setup: MatchSetup {
        get { read(Self.setupKey) ?? .standard }
        nonmutating set { write(newValue, Self.setupKey) }
    }

    public var tags: MatchTags {
        get { read(Self.tagsKey) ?? MatchTags() }
        nonmutating set { write(newValue, Self.tagsKey) }
    }

    public var usesLocation: Bool {
        get { defaults.bool(forKey: Self.locationKey) }
        nonmutating set { defaults.set(newValue, forKey: Self.locationKey) }
    }

    private func read<Value: Decodable>(_ key: String) -> Value? {
        defaults.data(forKey: key).flatMap { try? JSONDecoder().decode(Value.self, from: $0) }
    }

    private func write<Value: Encodable>(_ value: Value, _ key: String) {
        defaults.set(try? JSONEncoder().encode(value), forKey: key)
    }
}
