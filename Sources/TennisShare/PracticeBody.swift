/// The practice part of a snapshot: one row for each block.
struct PracticeBody: SnapshotBody {
    let blocks: [PracticeBlockRecord]

    var kind: String {
        "practice"
    }

    func encode(into container: inout KeyedEncodingContainer<ShareKey>) throws {
        try container.encode(blocks.map(\.row), forKey: .blocks)
    }
}
