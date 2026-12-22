/// One value for each player, read and written by player.
public struct PlayerPair<Value: Sendable & Equatable & Codable>: Sendable, Equatable, Codable {
    public var me: Value
    public var opponent: Value

    public init(me: Value, opponent: Value) {
        self.me = me
        self.opponent = opponent
    }

    public init(both value: Value) {
        self.init(me: value, opponent: value)
    }

    public subscript(player: Player) -> Value {
        get { player == .me ? me : opponent }
        set {
            if player == .me { me = newValue } else { opponent = newValue }
        }
    }
}
