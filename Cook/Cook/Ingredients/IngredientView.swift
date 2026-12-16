import SwiftUI

/// Chooses the ingredient used to convert between weight and volume when cooking.
struct IngredientView: View {
    @Environment(UnitData.self) private var app
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                ForEach(Ingredient.all.enumerated(), id: \.element.id) { index, ingredient in
                    IngredientRow(
                        ingredient: ingredient,
                        isSelected: app.selectedIngredientIndex == index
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
        }
        .tint(app.palette.tint)
    }

    private func choose(_ index: Int) {
        app.selectedIngredientIndex = index
        dismiss()
    }
}

#Preview {
    IngredientView()
        .environment(UnitData())
}
