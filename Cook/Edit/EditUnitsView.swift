import SwiftUI

/// Reorders, removes and adds units.
struct EditUnitsView: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var isShowingUpgrade = false

    var body: some View {
        let category = app.category
        let palette = app.palette
        let missingUnits = UnitCatalog.missingUnits(for: category)

        NavigationStack {
            List {
                Section {
                    ForEach(category.units) { unit in
                        UnitRowLabel(unit: unit, badgeBackground: palette.tint, badgeForeground: .white)
                    }
                    .onMove(perform: move)
                    .onDelete(perform: delete)
                    .deleteDisabled(category.units.count < 2)
                }

                if !missingUnits.isEmpty {
                    Section {
                        ForEach(missingUnits) { unit in
                            MissingUnitRow(unit: unit, isLocked: unit.isMultiUnit && !store.isPro) {
                                add(unit)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Units")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) { dismiss() }
                }
                ToolbarItem(placement: .primaryAction) {
                    EditButton()
                }
            }
            .sheet(isPresented: $isShowingUpgrade) {
                UpgradeToProView()
            }
        }
        .tint(palette.background)
    }

    private func add(_ unit: Unit) {
        if unit.isMultiUnit && !store.isPro {
            isShowingUpgrade = true
        } else {
            withAnimation { app.addUnit(unit) }
        }
    }

    private func move(from source: IndexSet, to destination: Int) {
        app.moveUnits(from: source, to: destination)
    }

    private func delete(at offsets: IndexSet) {
        let units = app.category.units
        withAnimation { app.removeUnits(Set(offsets.map { units[$0].id })) }
    }
}

#Preview {
    EditUnitsView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
