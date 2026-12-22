import TennisCore
import TennisKit

/// Opens the scene a launch argument asks for, with a made up match.
@MainActor
struct DemoLoader {
    let environment: AppEnvironment

    func load() {
        switch environment.launch.demoScene {
        case .match: show(DemoMatch.inProgress)
        case .breakPoint: show(DemoMatch.breakPoint)
        case .ending: show(DemoMatch.inProgress) { $0.scorePoint(for: .me) }
        case .outSide: show(DemoMatch.inProgress) { $0.scorePoint(for: .opponent); $0.chooseEnding(.errorOut) }
        case .final: show(DemoMatch.won)
        case .practice: showPractice()
        case nil: return
        }
    }

    private func show(_ saved: SavedMatch, then act: (MatchSession) -> Void = { _ in }) {
        let session = MatchSession(setup: saved.setup, resuming: saved, services: environment.services)
        act(session)
        environment.route = .match(session)
    }

    private func showPractice() {
        let session = PracticeSession(services: environment.services)
        Task { try? await session.start() }
        (0..<8).forEach { _ in session.hit() }
        (0..<2).forEach { _ in session.miss() }
        environment.route = .practice(session)
    }
}
