import SwiftUI

/// The heart rate after a red heart, or nothing without a reading.
struct HeartRateText: View {
    let beatsPerMinute: Int?

    var body: some View {
        if let beatsPerMinute {
            Label("\(beatsPerMinute)", systemImage: "heart.fill")
                .labelStyle(.titleAndIcon).foregroundStyle(.red).font(.footnote.monospacedDigit())
        }
    }
}
