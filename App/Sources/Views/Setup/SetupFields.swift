import SwiftUI
import TennisCore
import TennisKit

/// The rows of the setup screen.
struct SetupFields: View {
    @Binding var setup: MatchSetup
    @Binding var usesLocation: Bool

    var body: some View {
        OptionPicker(title: .setupFormat, options: MatchFormat.allCases, selection: format, text: OptionText.of)
        Toggle(isOn: advantage) { Text(.setupAdvantage) }.accessibilityIdentifier("setup.advantage")
        OptionPicker(title: .setupDetail, options: DetailLevel.allCases, selection: $setup.detail, text: OptionText.of)
        OptionPicker(title: .setupFirstServe, options: Player.allCases, selection: firstServer, text: OptionText.of)
        Toggle(isOn: $usesLocation) { Text(.setupGps) }.accessibilityIdentifier("setup.gps")
    }

    private var format: Binding<MatchFormat> {
        configBinding(\.format) { MatchConfig(format: $1, isNoAdvantage: $0.isNoAdvantage, firstServer: $0.firstServer) }
    }

    private var advantage: Binding<Bool> {
        let noAdvantage = configBinding(\.isNoAdvantage) {
            MatchConfig(format: $0.format, isNoAdvantage: $1, firstServer: $0.firstServer)
        }
        return Binding(get: { !noAdvantage.wrappedValue }, set: { noAdvantage.wrappedValue = !$0 })
    }

    private var firstServer: Binding<Player> {
        configBinding(\.firstServer) { MatchConfig(format: $0.format, isNoAdvantage: $0.isNoAdvantage, firstServer: $1) }
    }

    private func configBinding<Value>(
        _ path: KeyPath<MatchConfig, Value>, _ change: @escaping (MatchConfig, Value) -> MatchConfig
    ) -> Binding<Value> {
        Binding(get: { setup.config[keyPath: path] }, set: { setup.config = change(setup.config, $0) })
    }
}
