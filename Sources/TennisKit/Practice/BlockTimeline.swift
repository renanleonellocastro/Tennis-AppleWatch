import TennisCore
import TennisShare

/// When each block of a practice closed, and the motion in it.
struct BlockTimeline: Equatable, Sendable {
    private var durations: [Int] = []
    private var motions = SetMotionTracker(sets: [])
    private var lastClose = 0

    mutating func close(at clockSeconds: Int, total: Motion) {
        durations.append(clockSeconds - lastClose)
        lastClose = clockSeconds
        motions.closeSet(total: total)
    }

    func records(for blocks: [PracticeBlock]) -> [PracticeBlockRecord] {
        zip(blocks, zip(durations, motions.sets)).map {
            PracticeBlockRecord(block: $0, durationSeconds: $1.0, motion: $1.1)
        }
    }
}
