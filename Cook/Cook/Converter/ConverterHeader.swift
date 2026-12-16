import SwiftUI

/// The app's name, with a button for settings.
struct ConverterHeader: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store

    var body: some View {
        let palette = app.palette

        HStack {
            HStack(spacing: 4) {
                Text("Cook")
                if store.isPro {
                    ProBadge(background: .white.opacity(0.3))
                }
            }
            .font(.largeTitle)
            .fontWeight(.heavy)
            .foregroundStyle(palette.label)
            .accessibilityAddTraits(.isHeader)

            Spacer()

            Button(action: showSettings) {
                Label("Settings", systemImage: "gearshape.fill")
                    .labelStyle(.iconOnly)
                    .font(.title2)
                    .foregroundStyle(palette.label)
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.glassControl(in: .circle))
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

    private func showSettings() {
        app.isShowingSettings = true
    }
}
