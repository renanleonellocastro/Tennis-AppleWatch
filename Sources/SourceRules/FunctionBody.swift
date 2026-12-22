/// A function, initializer, subscript or computed property and the number of
/// lines of its body.
public struct FunctionBody: Equatable, Sendable {
    public let name: String
    public let line: Int
    public let length: Int
}
