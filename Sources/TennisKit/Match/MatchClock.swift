import Foundation
import TennisCore

/// The match clock, which stops during a pause, and the time since the
/// activity started, which does not. A resumed match goes on from the
/// moment of its last entry.
public struct MatchClock: Equatable, Sendable {
    private var startedAt: Date?
    private var pausedAt: Date?
    private var pausedSeconds: TimeInterval = 0
    private let carried: EntryMoment

    public init(carrying moment: EntryMoment = .start) {
        carried = moment
    }

    public var isPaused: Bool {
        pausedAt != nil
    }

    public mutating func start(at date: Date) {
        startedAt = date
    }

    public mutating func pause(at date: Date) {
        pausedAt = pausedAt ?? date
    }

    public mutating func resume(at date: Date) {
        guard let pausedAt else { return }
        pausedSeconds += date.timeIntervalSince(pausedAt)
        self.pausedAt = nil
    }

    public func moment(at date: Date) -> EntryMoment {
        let elapsed = startedAt.map { date.timeIntervalSince($0) } ?? 0
        let paused = pausedSeconds + (pausedAt.map { date.timeIntervalSince($0) } ?? 0)
        return EntryMoment(clockSeconds: carried.clockSeconds + Int(elapsed - paused),
                           elapsedSeconds: carried.elapsedSeconds + Int(elapsed))
    }
}
