import Foundation
import Testing
import TennisCore
@testable import TennisShare

struct ShareLinkEncoderTests {
    private let activity = ActivityTotals(
        start: Date(timeIntervalSince1970: 1_766_412_309), elapsedSeconds: 600, timerSeconds: 550, calories: nil,
        motion: Motion(steps: 900, distanceMeters: nil), heart: HeartSummary(average: 130, maximum: 170, minimum: 90))
    private let series = [HeartSample(secondsSinceStart: 0, beatsPerMinute: 100),
                          HeartSample(secondsSinceStart: 5, beatsPerMinute: 110)]

    private func matchSnapshot() -> ShareSnapshot {
        let moment = EntryMoment(clockSeconds: 30, elapsedSeconds: 41)
        let entry = PointEntry(result: .point(.me), ending: .errorOut, outSide: .wideLeft, heartRate: nil, moment: moment)
        let record = MatchRecord(setup: .standard, tags: MatchTags(), log: [entry], setMotions: [.unknown])
        return .match(record, activity: activity, heartSeries: series)
    }

    @Test func matchLinkCarriesTheSnapshotKeys() throws {
        let encoder = ShareLinkEncoder(deflater: PlainDeflater())
        let json = try LinkReader.json(of: try encoder.fragment(for: matchSnapshot(), names: ["Ana", "Bia"], language: "pt"))
        #expect(json["v"] as? Int == 1 && json["kind"] as? String == "match")
        #expect(json["start"] as? String == "2025-12-22T14:05:09+00:00")
        #expect(json["entries"] as? [Int] == [1 | 4 << 2 | 30 << 13])
        #expect(json["outs"] as? [Int] == [2] && json["times"] as? [Int] == [41])
        #expect(json["log"] as? [Int] == [1, 1, 0] && json["setup"] as? Int == 1 | 1 << 8)
        #expect(json["hr"] as? [[Int]] == [[0, 5], [100, 10]])
        #expect(json["heart"] as? [Int] == [130, 170, 90] && json["track"] is NSNull)
        #expect(json["names"] as? [String] == ["Ana", "Bia"] && json["lang"] as? String == "pt")
    }

    @Test func unknownValuesTravelAsNull() throws {
        let encoder = ShareLinkEncoder(deflater: PlainDeflater())
        let json = try LinkReader.json(of: try encoder.fragment(for: matchSnapshot(), names: ["A", "B"], language: "en"))
        let totals = try #require(json["totals"] as? [Any])
        #expect(totals[2] is NSNull && totals[3] as? Int == 900 && totals[4] is NSNull)
        let sets = try #require(json["sets"] as? [[Any]])
        #expect(sets[0][0] is NSNull && sets[0][1] is NSNull)
    }

    @Test func practiceLinkCarriesTheBlocks() throws {
        let blocks = [PracticeBlockRecord(block: PracticeBlock(hits: 3, misses: 1), durationSeconds: 90,
                                          motion: Motion(steps: 40, distanceMeters: 30))]
        let bare = ActivityTotals(start: nil, elapsedSeconds: 1, timerSeconds: 1, calories: 2, motion: .unknown, heart: nil)
        let snapshot = ShareSnapshot.practice(blocks, activity: bare, heartSeries: [])
        let encoder = ShareLinkEncoder(deflater: PlainDeflater())
        let json = try LinkReader.json(of: try encoder.fragment(for: snapshot, names: ["A", "B"], language: "en"))
        #expect(json["kind"] as? String == "practice" && json["blocks"] as? [[Int]] == [[3, 1, 90, 40, 30]])
        #expect(json["start"] is NSNull && json["heart"] is NSNull && json["hr"] as? [[Int]] == [[], []])
    }

    @Test func linkOpensTheWebReport() throws {
        let link = try ShareLinkEncoder().link(for: matchSnapshot(), names: ["A", "B"], language: "en")
        #expect(link.absoluteString.hasPrefix("https://renanleonellocastro.github.io/Tennis/#r="))
        let payload = try #require(link.absoluteString.components(separatedBy: "#r=").last)
        #expect(!payload.contains("+") && !payload.contains("=") && !payload.contains("/"))
    }

    @Test func rawDeflaterWritesABareDeflateStream() throws {
        let text = Data(String(repeating: "tennis ", count: 50).utf8)
        let compressed = try RawDeflater().deflate(text)
        #expect(compressed.count < text.count)
        #expect(try (compressed as NSData).decompressed(using: .zlib) as Data == text)
    }

    @Test func base64UrlUsesTheSafeAlphabet() {
        #expect(Base64URL.encode(Data([0xFB, 0xFF, 0xFE])) == "-__-")
        #expect(Base64URL.encode(Data([1])) == "AQ")
    }
}
