import Testing
import TennisCore
@testable import TennisKit

struct ReportBuilderTests {
    private let body = BodyReading(averageHeartRate: 140, maxHeartRate: nil, calories: 500)

    private func engine(_ script: String) -> MatchEngine {
        var engine = MatchEngine(config: MatchConfig(format: .bestOfThree, isNoAdvantage: false, firstServer: .me))
        for (index, letter) in script.enumerated() {
            let moment = EntryMoment(clockSeconds: index * 20, elapsedSeconds: index * 20)
            _ = letter == "f" ? engine.fault(heartRate: nil, moment: moment)
                : engine.point(.plain(letter == "m" ? .me : .opponent), heartRate: nil, moment: moment)
        }
        return engine
    }

    @Test func detailedReportHasSixPages() {
        let pages = ReportBuilder(engine: engine("mmmm"), clockSeconds: 100, body: body).pages(isDetailed: true)
        #expect(pages.map(\.title) == [.reportScore, .reportServe, .reportEndings, .reportPressure, .reportTime, .reportBody])
        #expect(pages[1].rows[0] == ReportRow(.text(.reportFirstIn), ["100%", "--"]))
        #expect(pages[4].rows.map(\.values) == [["1:40"], ["1:00"], ["1:00"], ["0:20"]])
        #expect(pages[5].rows.map(\.values) == [["140"], ["--"], ["--"], ["500"]])
        #expect(pages[5].comparesPlayers == false)
    }

    @Test func scorePageShowsSetsTieBreaksAndPoints() {
        let sixAll = String(repeating: "mmmmoooo", count: 6)
        let pages = ReportBuilder(engine: engine(sixAll + "mmmmmmm" + "o"), clockSeconds: 0, body: body).pages(isDetailed: false)
        #expect(pages.count == 5)
        #expect(pages[0].rows == [ReportRow(.set(1), ["7(7)", "6(0)"]), ReportRow(.set(2), ["0", "0"]),
                                  ReportRow(.text(.reportPoints), ["31", "25"])])
        let plain = ReportBuilder(engine: engine(""), clockSeconds: 0, body: body).pages(isDetailed: false)
        #expect(plain[0].rows.first == ReportRow(.set(1), ["0", "0"]))
        #expect(plain[3].rows.map(\.values) == [["0:00"], ["--"], ["--"], ["--"]])
    }

    @Test func pressureRowsCountBreaksSavesAndHolds() {
        let pages = ReportBuilder(engine: engine("oooom"), clockSeconds: 0, body: body).pages(isDetailed: false)
        #expect(pages[2].rows.map(\.values) == [["0/0", "1/1"], ["0/1", "0/0"], ["0/1", "0/0"], ["1", "4"]])
        #expect(pages[1].rows[2].values == ["0/0", "0/0"])
    }
}
