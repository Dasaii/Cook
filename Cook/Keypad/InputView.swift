import SwiftUI

/// The value being converted, beside a button for changing the ingredient.
struct InputView: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        @Bindable var app = app
        let category = app.category
        let selectedUnit = category.selectedUnit

        HStack {
            IngredientButton()

            Spacer()

            HStack {
                if let secondaryUnit = selectedUnit.secondaryUnit {
                    InputFieldView(field: .secondary, value: category.secondaryInput, symbol: secondaryUnit.symbol)
                }
                InputFieldView(field: .primary, value: category.input, symbol: selectedUnit.unit.symbol)
            }
            .font(selectedUnit.isMultiUnit ? .title : .largeTitle)
            .bold()
            .lineLimit(1)
            .minimumScaleFactor(0.5)
        }
        .frame(minHeight: 60)
        .overlay { OnboardingOverlay() }
        .sheet(isPresented: $app.isShowingIngredients) {
            IngredientView()
        }
    }
}
