/// The vibrations of the app, one for each kind of entry.
public enum Haptic: Sendable, Equatable {
    case point
    case fault
    case undo
    case game
    case set
    case changeEnds
    case matchOver
    case pause
}
