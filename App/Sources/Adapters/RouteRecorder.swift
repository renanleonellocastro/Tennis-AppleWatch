import CoreLocation
import HealthKit
import TennisShare

/// Records the GPS route of a workout into Apple Health, when the player
/// turned GPS on, and keeps the positions for the court map of the report.
final class RouteRecorder: NSObject, CLLocationManagerDelegate, @unchecked Sendable {
    private let manager = CLLocationManager()
    private let builder: HKWorkoutRouteBuilder
    private var positions: [CLLocation] = []

    init(store: HKHealthStore) {
        builder = HKWorkoutRouteBuilder(healthStore: store, device: nil)
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.activityType = .fitness
    }

    func start() {
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func finish(with workout: HKWorkout) async {
        manager.stopUpdatingLocation()
        _ = try? await builder.finishRoute(with: workout, metadata: nil)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let precise = locations.filter { $0.horizontalAccuracy >= 0 && $0.horizontalAccuracy < 50 }
        guard !precise.isEmpty else { return }
        positions += precise
        builder.insertRouteData(precise) { _, _ in }
    }

    func points(since start: Date) -> [RoutePoint] {
        positions.map { location in
            RoutePoint(secondsSinceStart: Int(location.timestamp.timeIntervalSince(start)),
                       latitude: location.coordinate.latitude, longitude: location.coordinate.longitude)
        }
    }
}
