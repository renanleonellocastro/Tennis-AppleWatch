/// One link and what the Swift engine says about it, for the viewer test.
struct FixtureCase: Encodable {
    let name: String
    let fragment: String
    let names: [String]
    let language: String
    let kind: String
    let score: String?
    let winner: String?
    let statistics: [Int]?
    let entries: Int?
    let heartSeries: [[Int]]
    let blocks: [[Int]]?
    let route: [[Double]]?
}
