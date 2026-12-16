import SwiftUI

/// Chooses the ingredient used to convert between weight and volume when cooking.
struct IngredientView: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var isShowingUpgrade = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(Ingredient.all.enumerated(), id: \.element.id) { index, ingredient in
                    IngredientRow(
                        ingredient: ingredient,
                        isSelected: app.selectedIngredientIndex == index,
                        isLocked: isLocked(index)
                    ) {
                        choose(index)
                    }
                }
            }
            .navigationTitle("Choose ingredient")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) { dismiss() }
                }
            }
            .sheet(isPresented: $isShowingUpgrade) {
                UpgradeToProView()
            }
        }
        .tint(app.palette.tint)
    }

    /// Only the first ingredient, water, is available without Pro.
    private func isLocked(_ index: Int) -> Bool {
        !store.isPro && index != 0
    }

    private func choose(_ index: Int) {
        if isLocked(index) {
            isShowingUpgrade = true
        } else {
            app.selectedIngredientIndex = index
            dismiss()
        }
    }
}

#Preview {
    IngredientView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
