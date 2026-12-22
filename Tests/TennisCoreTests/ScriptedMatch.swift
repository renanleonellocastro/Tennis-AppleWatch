@testable import TennisCore

/// Plays a match from a short script: `m` a point for me, `o` a point for
/// the opponent, `f` a serve fault. Each entry is ten seconds after the one
/// before.
struct ScriptedMatch {
    private(set) var engine: MatchEngine
    private var seconds = 0

    init(_ config: MatchConfig = MatchConfig(format: .bestOfThree, isNoAdvantage: false, firstServer: .me)) {
        engine = MatchEngine(config: config)
    }

    mutating func play(_ script: String, heartRate: Int? = nil) {
        for letter in script {
            seconds += 10
            let moment = EntryMoment(clockSeconds: seconds, elapsedSeconds: seconds)
            _ = letter == "f"
                ? engine.fault(heartRate: heartRate, moment: moment)
                : engine.point(.plain(letter == "m" ? .me : .opponent), heartRate: heartRate, moment: moment)
        }
    }

    mutating func games(_ count: Int, for player: Player) {
        play(String(repeating: player == .me ? "mmmm" : "oooo", count: count))
    }

    var state: MatchState {
        engine.state
    }
}
