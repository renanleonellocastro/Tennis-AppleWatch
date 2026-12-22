import TennisCore

/// A block of a practice with how long it took and the motion in it.
public struct PracticeBlockRecord: Equatable, Sendable {
    public let block: PracticeBlock
    public let durationSeconds: Int
    public let motion: Motion

    public init(block: PracticeBlock, durationSeconds: Int, motion: Motion) {
        self.block = block
        self.durationSeconds = durationSeconds
        self.motion = motion
    }

    var row: [Int?] {
        [block.hits, block.misses, durationSeconds, motion.steps, motion.distanceMeters]
    }
}
