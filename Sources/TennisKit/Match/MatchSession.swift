import Foundation
import Combine
import TennisCore
import TennisShare

/// A match being played: it turns the taps of the match screen into log
/// entries, keeps the clock, the activity and the stored copy in step, and
/// hands the screen what to show.
@MainActor
public final class MatchSession: ObservableObject {
    public let setup: MatchSetup
    @Published public private(set) var engine: MatchEngine
    @Published public private(set) var phase = MatchPhase.playing
    @Published public private(set) var notice: MatchNotice?
    @Published public private(set) var clock: MatchClock
    @Published private var motions: SetMotionTracker
    private let services: SessionServices

    public init(setup: MatchSetup, resuming saved: SavedMatch? = nil, services: SessionServices) {
        self.setup = setup
        engine = MatchEngine(config: setup.config, log: saved?.log ?? [])
        clock = MatchClock(carrying: saved?.log.last?.moment ?? .start)
        motions = SetMotionTracker(sets: saved?.setMotions.map(\.motion) ?? [])
        self.services = services
        phase = engine.state.isFinished ? .finished : .playing
    }

    public var scoreboard: Scoreboard {
        Scoreboard(state: engine.state)
    }

    public var heartRate: Int? {
        services.recorder.heartRate
    }

    public var moment: EntryMoment {
        clock.moment(at: services.time.now)
    }

    public func start(usesLocation: Bool) async throws {
        try await services.recorder.start(usesLocation: usesLocation)
        clock.start(at: services.time.now)
        persist()
    }

    // MARK: Entries

    /// A tap on the side of a player: the point in simple mode, the ending
    /// screen in detailed mode.
    public func scorePoint(for winner: Player) {
        guard phase == .playing, !clock.isPaused else { return }
        if setup.detail == .detailed {
            phase = .choosingEnding(winner)
        } else {
            log(PointClaim.plain(winner))
        }
    }

    public func chooseEnding(_ ending: Ending) {
        guard case .choosingEnding(let winner) = phase else { return }
        if ending == .errorOut {
            phase = .choosingOutSide(winner)
        } else {
            log(PointClaim(winner: winner, ending: ending))
        }
    }

    public func chooseOutSide(_ side: OutSide) {
        guard case .choosingOutSide(let winner) = phase else { return }
        log(PointClaim(winner: winner, ending: .errorOut, outSide: side))
    }

    /// Back from the ending screen: from where a ball out went to how the
    /// point ended, from there to the match without a point.
    public func goBack() {
        if case .choosingOutSide(let winner) = phase {
            phase = .choosingEnding(winner)
        } else if case .choosingEnding = phase {
            phase = .playing
        }
    }

    public func fault() {
        guard phase == .playing, !clock.isPaused else { return }
        let outcome = engine.fault(heartRate: heartRate, moment: moment)
        settle(outcome)
    }

    private func log(_ claim: PointClaim) {
        phase = .playing
        settle(engine.point(claim, heartRate: heartRate, moment: moment))
    }

    private func settle(_ outcome: Outcome?) {
        guard let outcome else { return }
        let feedback = OutcomeFeedback(outcome: outcome, state: engine.state)
        notice = feedback.notice
        services.haptics.play(feedback.haptic)
        if outcome.contains(.set) {
            closeSet()
        }
        phase = engine.state.isFinished ? .finished : .playing
        persist()
    }

    private func closeSet() {
        services.recorder.markLap()
        motions.closeSet(total: services.recorder.motion)
    }

    // MARK: Corrections

    public func undo() {
        correct { $0.undo() }
    }

    public func undoGame() {
        correct { $0.undoGame() }
    }

    public func awardGame(to player: Player) {
        let moment = moment
        correct { $0.awardGame(to: player, moment: moment) }
    }

    private func correct(_ change: (inout MatchEngine) -> Bool) {
        guard change(&engine) else { return }
        notice = nil
        motions.keep(engine.state.setScores.count)
        phase = engine.state.isFinished ? .finished : .playing
        services.haptics.play(.undo)
        persist()
    }

    // MARK: Pause and end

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

    /// Stops a match before it is decided.
    public func end() {
        clock.pause(at: services.time.now)
        phase = .finished
    }

    /// Back from the final score to the match. A decided match loses its
    /// last point, which was most likely entered by mistake.
    public func reopen() {
        if engine.state.isFinished {
            engine.undo()
        }
        clock.resume(at: services.time.now)
        phase = .playing
        persist()
    }

    /// Saves the activity and gives the share link of the report.
    public func save(tags: MatchTags, names: [String], language: String) async -> URL? {
        let score = ScoreText.of(engine.state)
        let workout = await services.recorder.finish(metadata: ["TennisFinalScore": score])
        services.store.clear()
        let record = MatchRecord(setup: setup, tags: tags, log: engine.log, setMotions: motions.sets)
        let snapshot = ShareSnapshot.match(
            record, activity: workout.totals, heartSeries: workout.heartSeries, route: workout.route)
        return try? ShareLinkEncoder().link(for: snapshot, names: names, language: language)
    }

    public func discard() async {
        await services.recorder.discard()
        services.store.clear()
    }

    private func persist() {
        let saved = SavedMatch(setup: setup, log: engine.log, setMotions: motions.sets.map(StoredMotion.init))
        try? services.store.save(saved)
    }
}
