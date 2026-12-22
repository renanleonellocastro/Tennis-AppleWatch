/// Applies entries to the score and counts as it goes. For each entry that
/// ends a point it notes the situation before the entry is applied and then
/// credits the point.
struct StatisticsCollector: Sendable {
    private(set) var statistics = MatchStatistics()

    mutating func record(_ entry: PointEntry, on state: inout MatchState) -> Outcome {
        let endsPoint = !entry.isFault || state.isSecondServe
        let situation = endsPoint ? PointSituation(state: state, entry: entry) : nil
        let outcome = state.apply(entry)
        if let situation {
            recordPoint(entry, in: situation, outcome: outcome)
        }
        return outcome
    }

    private mutating func recordPoint(_ entry: PointEntry, in situation: PointSituation, outcome: Outcome) {
        recordServe(entry, in: situation)
        recordEnding(entry.ending, in: situation)
        statistics.noteRun(wonBy: situation.winner)
        recordBreakPoint(in: situation)
        if let beats = situation.decidingHeartRate {
            statistics.addDecidingHeartRate(beats)
        }
        recordTime(entry.moment.clockSeconds, in: situation, outcome: outcome)
    }

    private mutating func recordTime(_ clockSeconds: Int, in situation: PointSituation, outcome: Outcome) {
        statistics.notePointTime(clockSeconds)
        if outcome.contains(.game) {
            recordGame(at: clockSeconds, in: situation)
        }
    }

    private mutating func recordServe(_ entry: PointEntry, in situation: PointSituation) {
        statistics.add(.pointsWon, for: situation.winner)
        statistics.add(.servicePoints, for: situation.server)
        if entry.isFault {
            statistics.add(.doubleFaults, for: situation.server)
        }
        if !situation.wasSecondServe {
            statistics.add(.firstServesIn, for: situation.server)
        }
        recordServeWon(in: situation)
    }

    private mutating func recordServeWon(in situation: PointSituation) {
        guard situation.winner == situation.server else { return }
        let won: Statistic = situation.wasSecondServe ? .secondServePointsWon : .firstServePointsWon
        statistics.add(won, for: situation.server)
    }

    /// A winner or an ace belongs to the player who won the point, an error
    /// to the player who lost it.
    private mutating func recordEnding(_ ending: Ending, in situation: PointSituation) {
        guard let statistic = Statistic.counting(ending) else { return }
        statistics.add(statistic, for: ending.isError ? situation.winner.opponent : situation.winner)
    }

    private mutating func recordBreakPoint(in situation: PointSituation) {
        guard let holder = situation.breakPointHolder else { return }
        statistics.add(.breakPointChances, for: holder)
        if situation.winner == holder {
            statistics.add(.breakPointsWon, for: holder)
        }
    }

    private mutating func recordGame(at clockSeconds: Int, in situation: PointSituation) {
        statistics.closeGame(at: clockSeconds)
        guard !situation.wasTieBreak else { return }
        statistics.add(.serviceGamesPlayed, for: situation.server)
        if situation.winner == situation.server {
            statistics.add(.serviceGamesWon, for: situation.server)
        }
    }
}
