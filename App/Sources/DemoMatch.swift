import TennisCore
import TennisKit

/// Made up matches for the screenshots: the same script every time.
enum DemoMatch {
    private static let setup = MatchSetup(
        config: MatchConfig(format: .bestOfThree, isNoAdvantage: false, firstServer: .me), detail: .detailed)

    static let inProgress = saved("mmmm oooo mmom ommm oooo mmmm mmmm oooo mmmm mmoom ommmm mm m" + " mmo f")
    static let breakPoint = saved("mmmm oooo mmmm oooo mmmm oooo mmmm o mmm oooo mmmm oooo m ooo")
    static let won = saved(String(repeating: "mmmm oooo ", count: 3) + "mmmm mmmm mmmm " + String(repeating: "mmmm ", count: 6))

    /// `m` a point for me, `o` for the opponent, `f` a fault; spaces are for
    /// reading only.
    private static func saved(_ script: String) -> SavedMatch {
        var engine = MatchEngine(config: setup.config)
        for (index, letter) in script.filter({ $0 != " " }).enumerated() {
            let moment = EntryMoment(clockSeconds: index * 37, elapsedSeconds: index * 39)
            _ = letter == "f" ? engine.fault(heartRate: 140, moment: moment) : engine.point(claim(letter, index), heartRate: 140 + index % 20, moment: moment)
        }
        return SavedMatch(setup: setup, log: engine.log, setMotions: [])
    }

    private static func claim(_ letter: Character, _ index: Int) -> PointClaim {
        let endings: [Ending] = [.errorOut, .winner, .errorNet, .errorOut, .winner]
        return PointClaim(winner: letter == "m" ? .me : .opponent, ending: endings[index % endings.count], outSide: .long)
    }
}
