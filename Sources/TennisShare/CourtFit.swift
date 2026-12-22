import Foundation

/// Fits a GPS route to a tennis court without calibration, the way the web
/// report does: the longest spread of the route is the length of the court,
/// the median across is the center line, and the route starts at the bottom.
enum CourtFit {
    private static let earthRadiusMeters = 6_371_000.0
    private static let lowPercentile = 0.05
    private static let highPercentile = 0.95

    /// Rows of seconds, across and along in decimeters; none for a route too
    /// short to have a direction.
    static func track(of route: [RoutePoint]) -> [[Int]]? {
        guard route.count > 1 else { return nil }
        let points = startAtBottom(centered(rotated(localMeters(route))))
        return zip(route, points).map { point, position in
            [point.secondsSinceStart, TrackMath.decimeters(position.x), TrackMath.decimeters(position.y)]
        }
    }

    /// Meters east and north of the middle of the route; the earth is flat
    /// at the size of a court.
    static func localMeters(_ route: [RoutePoint]) -> [PlanePoint] {
        let latitudes = route.map { $0.latitude * .pi / 180 }
        let longitudes = route.map { $0.longitude * .pi / 180 }
        let middle = (TrackMath.mean(latitudes), TrackMath.mean(longitudes))
        let eastScale = earthRadiusMeters * cos(middle.0)
        return zip(latitudes, longitudes).map { latitude, longitude in
            PlanePoint(x: (longitude - middle.1) * eastScale, y: (latitude - middle.0) * earthRadiusMeters)
        }
    }

    /// Turns the points so the direction they spread the most becomes `y`.
    static func rotated(_ points: [PlanePoint]) -> [PlanePoint] {
        let angle = principalAngle(points)
        return points.map { point in
            PlanePoint(x: point.x * sin(angle) - point.y * cos(angle), y: point.x * cos(angle) + point.y * sin(angle))
        }
    }

    static func principalAngle(_ points: [PlanePoint]) -> Double {
        let meanX = TrackMath.mean(points.map(\.x))
        let meanY = TrackMath.mean(points.map(\.y))
        let spreadX = points.reduce(0) { $0 + ($1.x - meanX) * ($1.x - meanX) }
        let spreadY = points.reduce(0) { $0 + ($1.y - meanY) * ($1.y - meanY) }
        let spreadXY = points.reduce(0) { $0 + ($1.x - meanX) * ($1.y - meanY) }
        return 0.5 * atan2(2 * spreadXY, spreadX - spreadY)
    }

    static func centered(_ points: [PlanePoint]) -> [PlanePoint] {
        let along = points.map(\.y)
        let centerAcross = TrackMath.median(points.map(\.x))
        let centerAlong = (TrackMath.percentile(along, lowPercentile) + TrackMath.percentile(along, highPercentile)) / 2
        return points.map { PlanePoint(x: $0.x - centerAcross, y: $0.y - centerAlong) }
    }

    /// Half a turn when needed, so the end where the route starts is the
    /// bottom one.
    static func startAtBottom(_ points: [PlanePoint]) -> [PlanePoint] {
        points[0].y <= 0 ? points : points.map { PlanePoint(x: -$0.x, y: -$0.y) }
    }
}
