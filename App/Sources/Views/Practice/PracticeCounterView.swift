import SwiftUI
import TennisCore
import TennisKit

/// The counters of the open block: hit on the left, miss on the right.
struct PracticeCounterView: View {
    @ObservedObject var session: PracticeSession

    var body: some View {
        let block = session.log.openBlock
        VStack(spacing: 2) {
            PracticeHeader(number: session.log.blockNumber, block: block, isPaused: session.clock.isPaused)
            HStack(spacing: 4) {
                CounterHalf(key: .practiceHit, count: block.hits, color: Theme.ball, action: session.hit)
                CounterHalf(key: .practiceMiss, count: block.misses, color: .red, action: session.miss)
            }
            PracticeFooter(session: session)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}
