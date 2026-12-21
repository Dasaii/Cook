import SwiftUI

/// Adds units to the converter. Several can be added before closing, and tapping one again takes it back out.
struct AddUnitsView: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss

    /// The units that were missing when the sheet opened. Kept, so added ones stay in the list with a tick
    /// rather than disappearing from under the finger.
    @State private var choices: [Unit] = []
    @State private var isShowingUpgrade = false

    var body: some View {
        let palette = app.palette
        let added = Set(app.category.units.map(\.id))

        NavigationStack {
            List {
                ForEach(choices) { unit in
                    MissingUnitRow(
                        unit: unit,
                        isLocked: unit.isMultiUnit && !store.isPro,
                        isAdded: added.contains(unit.id)
                    ) {
                        toggle(unit, isAdded: added.contains(unit.id))
                    }
                }
            }
            .overlay {
                if choices.isEmpty {
                    ContentUnavailableView("All units added", systemImage: "checkmark.circle")
                }
            }
            .navigationTitle("Add units")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .close) { dismiss() }
                }
            }
            .sheet(isPresented: $isShowingUpgrade) {
                UpgradeToProView()
            }
        }
        .tint(palette.background)
        .onAppear {
            choices = UnitCatalog.missingUnits(for: app.category)
        }
    }

    private func toggle(_ unit: Unit, isAdded: Bool) {
        if isAdded {
            // Keep at least one unit, as removing does.
            guard app.category.units.count > 1 else { return }
            app.playHaptic(.light)
            withAnimation { app.removeUnits([unit.id]) }
        } else if unit.isMultiUnit && !store.isPro {
            isShowingUpgrade = true
        } else {
            app.playHaptic(.light)
            withAnimation { app.addUnit(unit) }
        }
    }
}

#Preview {
    AddUnitsView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
