import Testing
@testable import TennisCore

struct PracticeLogTests {
    @Test func countsHitsAndMissesOfTheOpenBlock() {
        var log = PracticeLog()
        log.hit()
        log.hit()
        log.miss()
        #expect(log.openBlock == PracticeBlock(hits: 2, misses: 1))
        let isUndone = log.undo()
        #expect(isUndone)
        #expect(log.openBlock.shots == 2)
        #expect(log.blockNumber == 1)
    }

    @Test func closesOnlyBlocksWithEntries() {
        var log = PracticeLog()
        let isEmptyClosed = log.closeBlock()
        #expect(!isEmptyClosed)
        #expect(log.blocks.isEmpty)
        let isEmptyUndone = log.undo()
        #expect(!isEmptyUndone)
        log.hit()
        let isClosed = log.closeBlock()
        #expect(isClosed)
        log.miss()
        #expect(log.blocks == [PracticeBlock(hits: 1, misses: 0), PracticeBlock(hits: 0, misses: 1)])
        #expect(log.closedBlocks.count == 1)
        #expect(log.total == PracticeBlock(hits: 1, misses: 1))
        #expect(log.blockNumber == 2)
    }

    @Test func roundsTheSuccessRate() {
        #expect(PracticeBlock(hits: 2, misses: 1).successPercent == 67)
        #expect(PracticeBlock(hits: 0, misses: 0).successPercent == nil)
    }
}
