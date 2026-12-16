import SwiftUI

/// The converter: a native navigation bar with settings, the units and the keypad pinned below them.
struct ConverterView: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        NavigationStack {
            UnitListView()
                .safeAreaInset(edge: .bottom, spacing: 0) {
                    KeyboardView()
                }
                .background {
                    app.palette.background
                        .ignoresSafeArea()
                        .animation(.unitSlow, value: app.palette)
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        EditUnitsButton()
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        SettingsButton()
                    }
                }
        }
    }
}

#Preview {
    ConverterView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
