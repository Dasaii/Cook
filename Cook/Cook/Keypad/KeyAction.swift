import Foundation

/// What a keypad key does.
enum KeyAction: Equatable {
    case digit(String)
    case decimalPoint
    case backspace
    case clear
    case fraction
    case operation(CalculatorOperator)
    case equals
    /// Slides the operator column into view.
    case toggleOperators
}
