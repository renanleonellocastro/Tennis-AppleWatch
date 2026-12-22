import CoreLocation
import HealthKit

/// Records the GPS route of a workout into Apple Health, when the player
/// turned GPS on.
final class RouteRecorder: NSObject, CLLocationManagerDelegate, @unchecked Sendable {
    private let manager = CLLocationManager()
    private let builder: HKWorkoutRouteBuilder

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
        builder.insertRouteData(precise) { _, _ in }
    }
}
