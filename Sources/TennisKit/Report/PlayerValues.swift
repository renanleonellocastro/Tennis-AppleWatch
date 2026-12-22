import TennisCore

/// The texts of the statistics of one player, as the report shows them.
struct PlayerValues {
    let statistics: MatchStatistics
    let player: Player

    func count(_ statistic: Statistic) -> String {
        "\(statistics.count(statistic, for: player))"
    }

    func ratio(_ part: Statistic, of whole: Statistic) -> String {
        "\(statistics.count(part, for: player))/\(statistics.count(whole, for: player))"
    }

    var firstIn: String {
        statistics.firstServePercent(of: player).map { "\($0)%" } ?? ReportBuilder.missing
    }

    var secondWon: String {
        "\(statistics.count(.secondServePointsWon, for: player))/\(statistics.secondServePoints(of: player))"
    }

    var saved: String {
        "\(statistics.breakPointsSaved(by: player))/\(statistics.breakPointsFaced(by: player))"
    }
}
