import Testing
import TennisCore
@testable import TennisShare

struct WordTests {
    @Test func entryWordMatchesTheExampleOfTheDataFormat() {
        let moment = EntryMoment(clockSeconds: 60, elapsedSeconds: 70)
        let entry = PointEntry(result: .point(.me), ending: .none, outSide: .unknown, heartRate: 122, moment: moment)
        #expect(EntryWord.pack(entry) == 0x0007_8F41)
    }

    @Test func entryWordPacksTheEndingAndClampsTheClock() {
        let moment = EntryMoment(clockSeconds: 1 << 20, elapsedSeconds: 0)
        let entry = PointEntry(result: .point(.opponent), ending: .errorOut, outSide: .long, heartRate: nil, moment: moment)
        #expect(EntryWord.pack(entry) == (2 | 4 << 2 | 0x3FFFF << 13))
    }

    @Test func bitFieldClampsBelowZero() {
        #expect(BitField(shift: 3, width: 2).place(-4) == 0)
        #expect(BitField(shift: 3, width: 2).place(9) == 3 << 3)
    }

    @Test func setupWordPacksConfigurationAndTags() {
        let config = MatchConfig(format: .proSet, isNoAdvantage: true, firstServer: .opponent)
        let setup = MatchSetup(config: config, detail: .detailed)
        let word = SetupWord.pack(setup, tags: MatchTags(surface: .grass, kind: .friendly))
        let parts: [Int] = [1, 3 << 4, 1 << 7, 1 << 8, 1 << 9, 3 << 10, 2 << 12]
        #expect(word == parts.reduce(0, |))
        #expect(SetupWord.pack(.standard, tags: MatchTags()) == (1 | 1 << 8))
    }

    @Test func deltaColumnsKeepTheFirstValue() {
        #expect(DeltaColumns.of([[0, 100], [5, 104], [12, 101]], width: 2) == [[0, 5, 7], [100, 4, -3]])
        #expect(DeltaColumns.of([], width: 2) == [[], []])
    }
}
