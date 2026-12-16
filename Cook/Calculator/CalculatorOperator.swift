import Foundation

/// The four operations offered on the keypad.
enum CalculatorOperator {
    case add, subtract, multiply, divide

    /// The symbol shown beside a value while an operation is waiting for its second number.
    var squareSymbolName: String {
        switch self {
        case .add: "plus.square.fill"
        case .subtract: "minus.square.fill"
        case .multiply: "multiply.square.fill"
        case .divide: "divide.square.fill"
        }
    }

    func apply(_ first: Double, _ second: Double) -> Double {
        switch self {
        case .add: first + second
        case .subtract: first - second
        case .multiply: first * second
        case .divide: first / second
        }
    }
}
