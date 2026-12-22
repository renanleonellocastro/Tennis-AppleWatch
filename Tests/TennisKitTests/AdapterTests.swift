import Foundation
import Testing
import TennisCore
@testable import TennisKit

struct AdapterTests {
    private let entry = PointEntry.fault(heartRate: 120, moment: EntryMoment(clockSeconds: 3, elapsedSeconds: 4))

    @Test func fileStoreKeepsTheMatchOnDisk() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let store = FileMatchStore(file: folder.appendingPathComponent("match.json"))
        #expect(store.load() == nil)
        let match = SavedMatch(setup: .standard, log: [entry], setMotions: [StoredMotion(.init(steps: 3, distanceMeters: nil))])
        try store.save(match)
        #expect(FileMatchStore(file: folder.appendingPathComponent("match.json")).load() == match)
        store.clear()
        #expect(store.load() == nil)
    }

    @Test func preferencesRememberTheLastChoices() throws {
        let defaults = try #require(UserDefaults(suiteName: UUID().uuidString))
        let store = DefaultsPreferenceStore(defaults: defaults)
        #expect(store.setup == .standard && store.tags == MatchTags() && !store.usesLocation)
        let setup = MatchSetup(config: MatchConfig(format: .proSet, isNoAdvantage: true, firstServer: .opponent), detail: .simple)
        store.setup = setup
        store.tags = MatchTags(surface: .clay, kind: .match)
        store.usesLocation = true
        let again = DefaultsPreferenceStore(defaults: defaults)
        #expect(again.setup == setup && again.tags.surface == .clay && again.usesLocation)
    }

    @MainActor
    @Test func simulatedRecorderGivesSteadyReadings() async throws {
        let recorder = SimulatedWorkoutRecorder(heartRate: nil)
        try await recorder.start(usesLocation: true)
        recorder.pause()
        #expect(!recorder.isRunning && recorder.heartRate == nil)
        recorder.resume()
        let workout = await recorder.finish(metadata: ["a": "b"])
        #expect(workout.totals.calories == 520 && workout.heartSeries.count == 60)
    }
}
