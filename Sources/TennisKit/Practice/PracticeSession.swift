import Foundation
import Combine
import TennisCore
import TennisShare

/// A practice being recorded: free counters of hits and misses in blocks.
@MainActor
public final class PracticeSession: ObservableObject {
    @Published public private(set) var log = PracticeLog()
    @Published public private(set) var clock = MatchClock()
    @Published public private(set) var isEnded = false
    @Published private var timeline = BlockTimeline()
    private let services: SessionServices

    public init(services: SessionServices) {
        self.services = services
    }

    public var heartRate: Int? {
        services.recorder.heartRate
    }

    public var clockSeconds: Int {
        clock.moment(at: services.time.now).clockSeconds
    }

    public func start() async throws {
        try await services.recorder.start(usesLocation: false)
        clock.start(at: services.time.now)
    }

    public func hit() {
        count { $0.hit() }
    }

    public func miss() {
        count { $0.miss() }
    }

    private func count(_ entry: (inout PracticeLog) -> Void) {
        guard !clock.isPaused else { return }
        entry(&log)
        services.haptics.play(.point)
    }

    public func undo() {
        guard log.undo() else { return }
        services.haptics.play(.undo)
    }

    /// Closes the open block and opens the next one.
    public func nextBlock() {
        guard log.closeBlock() else { return }
        closeTimelineBlock()
        services.haptics.play(.game)
    }

    private func closeTimelineBlock() {
        services.recorder.markLap()
        timeline.close(at: clockSeconds, total: services.recorder.motion)
    }

    public func pause() {
        clock.pause(at: services.time.now)
        services.recorder.pause()
        services.haptics.play(.pause)
    }

    public func resume() {
        clock.resume(at: services.time.now)
        services.recorder.resume()
        services.haptics.play(.pause)
    }

    public func end() {
        clock.pause(at: services.time.now)
        isEnded = true
    }

    public func reopen() {
        clock.resume(at: services.time.now)
        isEnded = false
    }

    /// Saves the activity and gives the share link of the report.
    public func save(names: [String], language: String) async -> URL? {
        if log.closeBlock() {
            closeTimelineBlock()
        }
        let workout = await services.recorder.finish(metadata: [:])
        let blocks = timeline.records(for: log.closedBlocks)
        let snapshot = ShareSnapshot.practice(
            blocks, activity: workout.totals, heartSeries: workout.heartSeries, route: workout.route)
        return try? ShareLinkEncoder().link(for: snapshot, names: names, language: language)
    }

    public func discard() async {
        await services.recorder.discard()
    }
}
