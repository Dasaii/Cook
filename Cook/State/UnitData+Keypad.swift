import SwiftUI

extension UnitData {
    func perform(_ action: KeyAction) {
        if action != .toggleOperators, isShowingOperators {
            withAnimation { isShowingOperators = false }
        }

        switch action {
        case .digit(let digit):
            calculator.appendDigit(digit, to: &activeInput)
        case .decimalPoint where category.selectedUnit.isMultiUnit:
            // Combined units have no decimals, so the key switches between their two fields instead.
            selectedInput = selectedInput == .primary ? .secondary : .primary
            calculator.reset()
        case .decimalPoint:
            calculator.appendDecimalPoint(to: &activeInput)
        case .backspace:
            calculator.deleteBackward(in: &activeInput)
        case .clear:
            clearInput()
            calculator.reset()
        case .fraction:
            calculator.beginFraction(in: &activeInput)
        case .operation(let newOperator):
            calculator.begin(newOperator, input: &activeInput)
        case .equals:
            calculator.evaluate(&activeInput)
        case .toggleOperators:
            withAnimation(.unitSpring) { isShowingOperators.toggle() }
        }
    }

    func selectField(_ field: InputField) {
        calculator.reset()
        selectedInput = field
        setKeypadExpanded(true)
        playHaptic(.light)
    }

    func setKeypadExpanded(_ isExpanded: Bool) {
        withAnimation(.unitSpring) { isKeypadExpanded = isExpanded }
    }
}
