import Foundation
import Testing
import TennisCore
@testable import TennisShare

struct CourtFitTests {
    private static let metersPerDegree = 111_320.0

    /// A route along the meridian from `from` to `to` meters north.
    private func route(from start: Double, to end: Double) -> [RoutePoint] {
        (0..<11).map { step in
            let north = start + (end - start) * Double(step) / 10
            let east = step % 2 == 0 ? 0.5 : -0.5
            return RoutePoint(secondsSinceStart: step * 3, latitude: north / Self.metersPerDegree,
                              longitude: east / Self.metersPerDegree)
        }
    }

    @Test func aRouteTooShortHasNoTrack() {
        #expect(CourtFit.track(of: []) == nil)
        #expect(CourtFit.track(of: Array(route(from: 0, to: 10).prefix(1))) == nil)
    }

    @Test func theTrackRunsAlongTheCourtFromTheBottomEnd() throws {
        for (start, end) in [(-10.0, 10.0), (10.0, -10.0)] {
            let track = try #require(CourtFit.track(of: route(from: start, to: end)))
            #expect(track.map { $0[0] } == Array(stride(from: 0, through: 30, by: 3)))
            #expect(track.first.map { abs($0[2] + 100) <= 1 } == true)
            #expect(track.last.map { abs($0[2] - 100) <= 1 } == true)
            #expect(track.allSatisfy { abs($0[1]) <= 10 })
        }
    }

    @Test func averagesFollowTheWebReport() {
        #expect(TrackMath.median([3, 1, 2]) == 2 && TrackMath.median([4, 1, 3, 2]) == 2.5)
        #expect(TrackMath.percentile([0, 10, 20, 30, 40], 0.5) == 20)
        #expect(TrackMath.percentile([0, 10], 0.5) == 0)
        #expect(TrackMath.decimeters(0.05) == 1 && TrackMath.decimeters(-0.05) == 0 && TrackMath.decimeters(-0.04) == 0)
    }

    @Test func aRouteTravelsAsCourtColumns() throws {
        let record = MatchRecord(setup: .standard, tags: MatchTags(), log: [], setMotions: [])
        let activity = ActivityTotals(start: nil, elapsedSeconds: 0, timerSeconds: 0, calories: nil, motion: .unknown, heart: nil)
        let snapshot = ShareSnapshot.match(record, activity: activity, heartSeries: [], route: route(from: -10, to: 10))
        let fragment = try ShareLinkEncoder(deflater: PlainDeflater()).fragment(for: snapshot, names: ["A", "B"], language: "en")
        let track = try #require(try LinkReader.json(of: fragment)["track"] as? [[Int]])
        #expect(track.count == 3 && track[0].count == 11 && track[0][1] == 3)
    }
}
