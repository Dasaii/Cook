import SwiftUI

/// The units, each showing the converted value. Tap one to type in that unit, or drag to reorder.
struct UnitListView: View {
    @Environment(UnitData.self) private var app
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    /// A working copy, so units can move under the finger before the order is saved.
    @State private var units: [Unit] = []
    @State private var draggedUnit: Unit?
    @State private var isShowingEditor = false
    @State private var isShowingEditButton = false

    var body: some View {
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
                    .contextMenu {
                        Button("Edit units", systemImage: "pencil.circle", action: showEditor)
                        if units.count > 1 {
                            Button("Remove unit", systemImage: "minus.circle", role: .destructive) {
                                remove(unit)
                            }
                        }
                    }
                    .onDrag { startDragging(unit) }
                    .onDrop(of: [.text], delegate: UnitDropDelegate(
                        target: unit,
                        units: $units,
                        draggedUnit: $draggedUnit,
                        onMove: saveOrder,
                        onDrop: { app.playHaptic(.success) }
                    ))
                    .transition(.asymmetric(
                        insertion: .scale.animation(.unitSpring.delay(appearanceDelay(for: unit))),
                        removal: .opacity
                    ))
                }

                if isShowingEditButton {
                    Button(action: showEditor) {
                        Label("Edit", systemImage: "pencil")
                            .foregroundStyle(palette.label)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .contentShape(.rect)
                    }
                    .buttonStyle(.bounce)
                    .transition(.asymmetric(
                        insertion: .scale.animation(.unitSpring.delay(Double(category.units.count) * 0.05)),
                        removal: .opacity
                    ))
                }
            }
            .animation(.unitMedium, value: units)
            .padding()
        }
        .scrollIndicators(.hidden)
        .sheet(isPresented: $isShowingEditor) {
            EditUnitsView()
        }
        .onChange(of: category.units, initial: true) { _, newUnits in
            units = newUnits
        }
        .onChange(of: draggedUnit) {
            Task { await app.advanceOnboarding(from: 0, to: 1, after: .seconds(2)) }
        }
        .onAppear { isShowingEditButton = true }
    }

    /// Cards appear one after another.
    private func appearanceDelay(for unit: Unit) -> Double {
        Double(units.firstIndex(of: unit) ?? 0) * 0.05
    }

    private func showEditor() {
        isShowingEditor = true
    }

    private func remove(_ unit: Unit) {
        withAnimation(.unitMedium) {
            app.removeUnits([unit.id])
            units = app.category.units
        }
    }

    private func startDragging(_ unit: Unit) -> NSItemProvider {
        app.playHaptic(.heavy)
        draggedUnit = unit
        return NSItemProvider(object: unit.name as NSString)
    }

    private func saveOrder() {
        app.setUnits(units)
        app.playHaptic(.light)
    }
}

#Preview {
    UnitListView()
        .background(Color.rainbow[1])
        .environment(UnitData())
}
