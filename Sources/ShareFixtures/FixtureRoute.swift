import Foundation
import TennisShare

/// A made up GPS route on a court turned by an angle that changes with the
/// seed, so the court fit meets courts in every direction.
struct FixtureRoute {
    private static let metersPerDegree = 111_320.0
    let seed: UInt64

    var points: [RoutePoint] {
        (0..<90).map(point)
    }

    private func point(_ step: Int) -> RoutePoint {
        let angle = Double(seed % 12) * .pi / 12
        let across = 3 * sin(Double(step) / 4)
        let along = -11 + 2 * cos(Double(step) / 5) + (step / 30 % 2 == 0 ? 0 : 22)
        let east = across * cos(angle) - along * sin(angle)
        let north = across * sin(angle) + along * cos(angle)
        return RoutePoint(secondsSinceStart: step * 7, latitude: 48.85 + north / Self.metersPerDegree,
                          longitude: 2.29 + east / (Self.metersPerDegree * cos(48.85 * .pi / 180)))
    }
}
