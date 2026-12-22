/// The counters of a practice: the entries of the open block and every block
/// closed before it. A closed block is final.
public struct PracticeLog: Equatable, Codable, Sendable {
    public private(set) var closedBlocks: [PracticeBlock] = []
    /// The entries of the open block in order, true for a hit.
    private var trail: [Bool] = []

    public init() {}

    public mutating func hit() {
        trail.append(true)
    }

    public mutating func miss() {
        trail.append(false)
    }

    /// Takes back the last entry of the open block. False when it has none.
    @discardableResult
    public mutating func undo() -> Bool {
        trail.popLast() != nil
    }

    /// Closes the open block. False for a block with no entries, so pressing
    /// twice does not leave an empty block behind.
    @discardableResult
    public mutating func closeBlock() -> Bool {
        guard !trail.isEmpty else { return false }
        closedBlocks.append(openBlock)
        trail = []
        return true
    }

    public var openBlock: PracticeBlock {
        let hits = trail.filter { $0 }.count
        return PracticeBlock(hits: hits, misses: trail.count - hits)
    }

    /// Counted from 1, as the screen shows it.
    public var blockNumber: Int {
        closedBlocks.count + 1
    }

    /// Every closed block and the open one when it has entries.
    public var blocks: [PracticeBlock] {
        trail.isEmpty ? closedBlocks : closedBlocks + [openBlock]
    }

    public var total: PracticeBlock {
        let all = blocks
        return PracticeBlock(hits: all.reduce(0) { $0 + $1.hits }, misses: all.reduce(0) { $0 + $1.misses })
    }
}
