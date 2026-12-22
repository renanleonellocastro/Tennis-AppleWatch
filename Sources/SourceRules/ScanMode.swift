/// Where the scanner stands inside a line.
enum ScanMode: Sendable {
    case code
    case blockComment
    case string
    case multilineString
}
