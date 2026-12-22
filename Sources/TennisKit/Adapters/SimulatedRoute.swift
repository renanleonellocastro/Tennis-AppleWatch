import Foundation
import TennisShare

/// A made up route on a court: the player moves along the baseline and now
/// and then to the net, a step every ten seconds.
enum SimulatedRoute {
    private static let latitude = -23.5617
    private static let longitude = -46.6560
    private static let metersPerDegree = 111_320.0

    static let points = (0..<120).map(point)

    private static func point(_ step: Int) -> RoutePoint {
        let across = 3 * sin(Double(step) / 4)
        let along = -11 + (step % 15 == 0 ? 8 : 0.5 * cos(Double(step) / 3)) + (step / 30 % 2 == 0 ? 0 : 22)
        return RoutePoint(secondsSinceStart: step * 10, latitude: latitude + along / metersPerDegree,
                          longitude: longitude + across / metersPerDegree)
    }
}
