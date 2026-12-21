import SwiftUI

/// The converter: a native navigation bar with settings, the units and the keypad pinned below them.
struct ConverterView: View {
    @Environment(UnitData.self) private var app
    @State private var keyboardHeight = 500.0
    @State private var pageColour = PageColour(base: .clear)
    /// The whole screen, in global coordinates, so a spreading colour knows how far it has to go.
    @State private var screen = CGRect.zero
    @Environment(\.reducesMotion) private var reduceMotion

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
                    PageColourFill()
                        .ignoresSafeArea()
                        .onGeometryChange(for: CGRect.self) { $0.frame(in: .global) } action: { frame in
                            screen = frame
                        }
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
        .environment(\.pageColour, pageColour)
        .onAppear { pageColour.base = app.palette.background }
        .onChange(of: app.palette.background) { _, colour in
            changePageColour(to: colour)
        }
    }

    /// Spreads the new colour out from the unit just tapped. Other changes, such as a new theme, and every
    /// change when motion is reduced, blend from one colour to the next instead.
    private func changePageColour(to colour: Color) {
        let origin = app.colourOrigin
        app.colourOrigin = nil

        guard let origin, !reduceMotion, !screen.isEmpty else {
            pageColour.spreads.removeAll()
            withAnimation(.easeInOut(duration: 0.5)) { pageColour.base = colour }
            return
        }

        let spread = ColourSpread(colour: colour, origin: origin, bounds: screen)
        pageColour.spreads.append(spread)
        Task {
            try? await Task.sleep(for: .seconds(ColourSpread.duration))
            // Once it covers the screen, it becomes the colour underneath, along with any spreads before it.
            guard let index = pageColour.spreads.firstIndex(where: { $0.id == spread.id }) else { return }
            pageColour.base = spread.colour
            pageColour.spreads.removeSubrange(...index)
        }
    }
}

#Preview {
    ConverterView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
