import SwiftUI

/// The converter: a native navigation bar with settings, the units and the keypad pinned below them.
struct ConverterView: View {
    @Environment(UnitData.self) private var app
    @State private var keyboardHeight = 500.0

    var body: some View {
        NavigationStack {
            UnitListView()
                .safeAreaInset(edge: .bottom, spacing: 0) {
                    // The keypad slides away while the units are being edited, leaving them the screen.
                    if !app.isEditingUnits {
                        KeyboardView()
                            .onGeometryChange(for: Double.self) { $0.size.height } action: { height in
                                keyboardHeight = height
                            }
                            // Past its own height and the home indicator below it, so none of it shows.
                            .transition(.offset(y: keyboardHeight + 100))
                    }
                }
                .background {
                    app.palette.background
                        .ignoresSafeArea()
                        .animation(.unitSlow, value: app.palette)
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    // While editing, these become Done and Add.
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
