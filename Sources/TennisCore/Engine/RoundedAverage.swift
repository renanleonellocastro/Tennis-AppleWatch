/// Whole number averages rounded half up, as the other versions of the app
/// round them.
enum RoundedAverage {
    static func of(_ total: Int, over count: Int) -> Int? {
        count == 0 ? nil : (total + count / 2) / count
    }
}
