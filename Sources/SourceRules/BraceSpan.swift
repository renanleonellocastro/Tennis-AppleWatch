/// The lines of an opening brace and of the brace that closes it.
struct BraceSpan: Equatable, Sendable {
    let open: Int
    let close: Int
    let isCodeBeforeClose: Bool

    func bodyLength(in lines: [CodeLine]) -> Int {
        guard close > open else { return 0 }
        let inner = lines[(open + 1)..<close].filter { !$0.isBlank }.count
        return inner + (isCodeBeforeClose ? 1 : 0)
    }
}
