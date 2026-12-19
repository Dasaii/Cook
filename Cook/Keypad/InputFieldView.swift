import SwiftUI

struct InputFieldView: View {
    @Environment(UnitData.self) private var app

    let field: InputField
    let value: String
    let symbol: String

    private var isSelected: Bool {
        app.selectedInput == field
    }

    /// The operation waiting for its second number, shown until typing starts.
    private var pendingOperator: CalculatorOperator? {
        let calculator = app.calculator
        guard isSelected, calculator.isOperationPending, !calculator.isTypingNumber else { return nil }
        return calculator.pendingOperator
    }

    var body: some View {
        let palette = app.palette

        Button(action: select) {
            HStack {
                Text(verbatim: ConversionFormatter.localizedInput(value))
                    .foregroundStyle(palette.label)

                if let pendingOperator {
                    Image(systemName: pendingOperator.squareSymbolName)
                        .foregroundStyle(palette.secondaryLabel)
                }

                Text(verbatim: symbol)
                    .foregroundStyle(palette.secondaryLabel)
            }
            .padding(8)
            .frame(minHeight: 44)
            .contentShape(.rect)
            .opacity(isSelected ? 1 : 0.6)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func select() {
        app.selectField(field)
    }
}
