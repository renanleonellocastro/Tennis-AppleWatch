import SwiftUI

/// Pages that the Digital Crown turns from top to bottom, on watchOS 10 and
/// newer; side by side pages before that.
struct ReportPaging: ViewModifier {
    func body(content: Content) -> some View {
        if #available(watchOS 10.0, *) {
            content.tabViewStyle(.verticalPage)
        } else {
            content.tabViewStyle(.page)
        }
    }
}
