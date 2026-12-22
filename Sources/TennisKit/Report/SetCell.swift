import TennisCore

/// The games of each player in a set, with the tie break points when a tie
/// break decided it: `7(7)`.
struct SetCell {
    let texts: [String]

    static func closed(_ score: SetScore) -> SetCell {
        let points = score.tieBreakPoints
        let texts = Player.allCases.map { player in
            "\(score.games[player])" + (points.map { "(\($0[player]))" } ?? "")
        }
        return SetCell(texts: texts)
    }

    static func open(_ games: PlayerPair<Int>) -> SetCell {
        SetCell(texts: ["\(games.me)", "\(games.opponent)"])
    }
}
