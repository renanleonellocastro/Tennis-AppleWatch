/// Rows turned into columns of differences: neighbors are close, so the text
/// compresses far better. The first value of a column stays as it is.
enum DeltaColumns {
    static func of(_ rows: [[Int]], width: Int) -> [[Int]] {
        (0..<width).map { column in deltas(rows.map { $0[column] }) }
    }

    private static func deltas(_ values: [Int]) -> [Int] {
        values.indices.map { index in
            index == 0 ? values[index] : values[index] - values[index - 1]
        }
    }
}
