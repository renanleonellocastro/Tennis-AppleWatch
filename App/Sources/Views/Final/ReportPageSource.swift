import TennisCore
import TennisKit

/// The pages of the report of a match, with the heart rate the recorder
/// has so far.
@MainActor
struct ReportPageSource {
    let session: MatchSession
    let recorder: any WorkoutRecorder

    var pages: [ReportPage] {
        let body = BodyReading(averageHeartRate: recorder.heartRate, maxHeartRate: nil, calories: nil)
        let builder = ReportBuilder(engine: session.engine, clockSeconds: session.moment.clockSeconds, body: body)
        return builder.pages(isDetailed: session.setup.detail == .detailed)
    }
}
