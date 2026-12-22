import TennisCore
import TennisKit

/// A session with its fakes, ready to play.
@MainActor
struct SessionHarness {
    let time = SteppingTime()
    let haptics = RecordingHaptics()
    let store = MemoryMatchStore()
    let recorder = SimulatedWorkoutRecorder()

    var services: SessionServices {
        SessionServices(recorder: recorder, store: store, haptics: haptics, time: time)
    }

    func match(_ detail: DetailLevel = .simple, format: MatchFormat = .bestOfThree) async throws -> MatchSession {
        let config = MatchConfig(format: format, isNoAdvantage: false, firstServer: .me)
        let session = MatchSession(setup: MatchSetup(config: config, detail: detail), services: services)
        try await session.start(usesLocation: false)
        return session
    }

    func play(_ script: String, on session: MatchSession) {
        for letter in script {
            time.advance(10)
            if letter == "f" { session.fault() } else { session.scorePoint(for: letter == "m" ? .me : .opponent) }
        }
    }
}
