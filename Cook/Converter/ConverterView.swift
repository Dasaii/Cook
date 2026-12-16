import SwiftUI

/// The converter: a header, the units and the keypad pinned below them.
struct ConverterView: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        UnitListView()
            .safeAreaInset(edge: .top, spacing: 0) {
                ConverterHeader()
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                KeyboardView()
            }
            .background {
                app.palette.background
                    .ignoresSafeArea()
                    .animation(.unitSlow, value: app.palette)
            }
    }
}

#Preview {
    ConverterView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
