import TennisCore

/// A whole match played with random but legal entries: faults, every ending
/// and every side of a ball out, a few undos, heart rates and growing times.
struct FixtureMatch {
    private var engine: MatchEngine
    private var random: SeededGenerator
    private var seconds = 0

    init(config: MatchConfig, seed: UInt64) {
        engine = MatchEngine(config: config)
        random = SeededGenerator(seed: seed)
    }

    mutating func play() -> MatchEngine {
        while !engine.state.isFinished {
            seconds += Int.random(in: 15...40, using: &random)
            playOneEntry()
        }
        return engine
    }

    private mutating func playOneEntry() {
        let roll = Int.random(in: 0..<20, using: &random)
        if roll == 0 && !engine.log.isEmpty {
            engine.undo()
        } else if roll < 4 {
            _ = engine.fault(heartRate: heartRate(), moment: moment())
        } else {
            _ = engine.point(claim(), heartRate: heartRate(), moment: moment())
        }
    }

    private mutating func claim() -> PointClaim {
        let winner = Player.allCases.randomElement(using: &random)!
        let endings = Ending.allCases.filter { $0 != .ace || winner == engine.state.server }
        let ending = endings.randomElement(using: &random)!
        return PointClaim(winner: winner, ending: ending, outSide: OutSide.allCases.randomElement(using: &random)!)
    }

    private mutating func heartRate() -> Int? {
        let beats = Int.random(in: 95...185, using: &random)
        return beats < 100 ? nil : beats
    }

    private func moment() -> EntryMoment {
        EntryMoment(clockSeconds: seconds, elapsedSeconds: seconds + 7)
    }
}
