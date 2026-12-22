/// The score as one line of text: the closed sets as on a scoreboard, then
/// the games of a set still open, for example `7-6(7-5) 6-3` or `6-4 2-1`.
public enum ScoreText {
    public static func of(_ state: MatchState) -> String {
        var parts = state.setScores.map(setText)
        if hasOpenSet(state) {
            parts.append("\(state.games.me)-\(state.games.opponent)")
        }
        return parts.joined(separator: " ")
    }

    public static func setText(_ score: SetScore) -> String {
        let games = "\(score.games.me)-\(score.games.opponent)"
        guard let points = score.tieBreakPoints else { return games }
        return "\(games)(\(points.me)-\(points.opponent))"
    }

    /// A match that stops right after a set has no open set, and a match
    /// with no closed set always shows its games.
    public static func hasOpenSet(_ state: MatchState) -> Bool {
        let isPlayed = state.games != PlayerPair(both: 0) || state.points != PlayerPair(both: 0)
        return !state.isFinished && (isPlayed || state.setScores.isEmpty)
    }
}
