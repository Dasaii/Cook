import SwiftUI

struct IngredientButton: View {
    static let size = 50.0

    @Environment(UnitData.self) private var app

    var body: some View {
        Button(action: showIngredients) {
            Text(app.selectedIngredient.emoji)
                .font(.title)
                .frame(width: Self.size, height: Self.size)
        }
        .buttonStyle(.glassControl(.clear, in: .circle))
        .accessibilityLabel("Ingredient")
        .accessibilityValue(Text(app.selectedIngredient.title))
    }

    private func showIngredients() {
        app.advanceOnboarding(from: 1, to: 2)
        app.isShowingIngredients = true
    }
}
