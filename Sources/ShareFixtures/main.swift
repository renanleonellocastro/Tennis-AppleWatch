import Foundation
import TennisCore

// Prints the share link fixtures as one JSON array; Tests/Viewer decodes
// them with the JavaScript of the web report.
let writer = FixtureWriter()
var cases = [try writer.practiceCase()]
for format in MatchFormat.allCases {
    for (seed, isNoAdvantage) in [(UInt64(11), false), (UInt64(29), true)] {
        let server: Player = seed == 11 ? .me : .opponent
        let config = MatchConfig(format: format, isNoAdvantage: isNoAdvantage, firstServer: server)
        cases.append(try writer.matchCase(config, detail: .detailed, seed: seed + UInt64(format.rawValue)))
    }
}
let output = JSONEncoder()
output.outputFormatting = [.prettyPrinted, .sortedKeys]
FileHandle.standardOutput.write(try output.encode(cases))
