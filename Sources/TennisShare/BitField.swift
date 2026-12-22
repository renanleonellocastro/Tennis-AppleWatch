/// A run of bits inside a packed word of the shared data format.
struct BitField: Sendable {
    let shift: Int
    let width: Int

    private var largest: Int {
        (1 << width) - 1
    }

    /// The value in its place, clamped to what the field can hold.
    func place(_ value: Int) -> UInt32 {
        UInt32(min(max(value, 0), largest)) << UInt32(shift)
    }
}
