import SwiftUI

/// The units, each showing the converted value. Tap one to type in that unit, or press and hold to drag it into a new place.
struct UnitListView: View {
    @Environment(UnitData.self) private var app
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    /// A working copy, so units can move under the finger before the order is saved.
    @State private var units: [Unit] = []
    @State private var draggedUnit: Unit?
    /// The width of a card, so the drag preview is the same size.
    @State private var cardWidth = 0.0
    @State private var saveTask: Task<Void, Never>?

    var body: some View {
        @Bindable var app = app
        let category = app.category
        let palette = app.palette
        let ingredient = app.selectedIngredient

        ScrollView {
            LazyVGrid(columns: GridItem.unitCards(isGridView: app.isGridView, textSize: dynamicTypeSize), spacing: 20) {
                ForEach(units) { unit in
                    Button {
                        app.select(unit)
                    } label: {
                        UnitCardView(
                            unit: unit,
                            result: UnitConverter.displayString(for: unit, in: category, ingredient: ingredient),
                            isSelected: category.selected == unit.id,
                            isGridView: app.isGridView,
                            palette: palette
                        )
                    }
                    .buttonStyle(.glassControl(
                        category.selected == unit.id ? .regular.tint(palette.selectedBackground) : .clear,
                        in: .rect(cornerRadius: CornerRadius.card)
                    ))
                    .onGeometryChange(for: Double.self) { $0.size.width } action: { width in
                        if width != cardWidth { cardWidth = width }
                    }
                    // A plain preview is quicker for iOS to prepare than a snapshot of the glass card,
                    // and keeps the rounded corners.
                    .onDrag {
                        startDragging(unit)
                    } preview: {
                        dragPreview(for: unit)
                    }
                    .onDrop(of: [.text], delegate: UnitDropDelegate(
                        target: unit,
                        units: $units,
                        draggedUnit: $draggedUnit,
                        onMove: scheduleSave,
            onDrop: finishDragging
                    ))
                    .transition(.asymmetric(
                        insertion: .scale.animation(.unitSpring.delay(appearanceDelay(for: unit))),
                        removal: .opacity
                    ))
                }
            }
            .animation(.unitMedium, value: units)
            .padding()
        }
        // Dropping between the cards still ends the drag and saves the order.
        .onDrop(of: [.text], delegate: UnitDropDelegate(
            target: nil,
            units: $units,
            draggedUnit: $draggedUnit,
            onMove: scheduleSave,
            onDrop: finishDragging
        ))
        .scrollIndicators(.hidden)
        .sheet(isPresented: $app.isShowingEditor) {
            EditUnitsView()
        }
        .onChange(of: category.units) { _, newUnits in
            units = newUnits
        }
        // The cards are added once the empty list has appeared, so each one animates in. Setting them
        // before the first frame made them all appear together.
        .task {
            try? await Task.sleep(for: .milliseconds(400))
            units = category.units
        }
    }

    /// Cards appear one after another.
    private func appearanceDelay(for unit: Unit) -> Double {
        Double(units.firstIndex(of: unit) ?? 0) * 0.05
    }

    private func dragPreview(for unit: Unit) -> some View {
        let palette = app.palette
        let category = app.category
        // Continuous corners, like the cards themselves; the default circular ones don't match them.
        let shape = RoundedRectangle(cornerRadius: CornerRadius.card, style: .continuous)

        return UnitCardView(
            unit: unit,
            result: UnitConverter.displayString(for: unit, in: category, ingredient: app.selectedIngredient),
            isSelected: category.selected == unit.id,
            isGridView: app.isGridView,
            palette: palette
        )
        .frame(width: cardWidth)
        .background {
            palette.background.brightness(-0.05)
        }
        .clipShape(shape)
        .contentShape(.dragPreview, shape)
    }

    private func startDragging(_ unit: Unit) -> NSItemProvider {
        // Changing state here redraws the list while iOS is still taking its snapshot of the card
        // for the drag, so wait until the drag has begun.
        Task { @MainActor in
            app.playHaptic(.heavy)
            draggedUnit = unit
        }
        return NSItemProvider(object: unit.name as NSString)
    }

    /// Saves once the cards stop moving, rather than on every move, which would redraw the whole app
    /// mid-drag. This keeps the order even when the drop is missed.
    private func scheduleSave() {
        saveTask?.cancel()
        saveTask = Task {
            try? await Task.sleep(for: .milliseconds(500))
            guard !Task.isCancelled else { return }
            app.setUnits(units)
        }
    }

    private func finishDragging() {
        saveTask?.cancel()
        app.setUnits(units)
        app.playHaptic(.success)
        // Advance the hint after the drag rather than during it, which froze the first drag.
        Task { await app.advanceOnboarding(from: 0, to: 1, after: .seconds(1)) }
    }
}

#Preview {
    UnitListView()
        .background(Color.rainbow[1])
        .environment(UnitData())
}
