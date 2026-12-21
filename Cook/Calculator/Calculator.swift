import Foundation

/// The keypad's calculator. It edits the text of whichever input field is active.
struct Calculator: Equatable {
    private static let maximumInputLength = 10

    /// Whether an operation is waiting for its second number.
    private(set) var isOperationPending = false
    private(set) var pendingOperator = CalculatorOperator.add
    /// Whether the next digit extends the current number rather than starting a new one.
    private(set) var isTypingNumber = false

    private var isEnteringFraction = false
    private var hasDecimalPoint = false
    private var firstOperand = 0.0
    private var secondOperand = 0.0

    mutating func reset() {
        self = Calculator()
    }

    mutating func appendDigit(_ digit: String, to input: inout String) {
        if !isTypingNumber {
            input = digit
            hasDecimalPoint = false
        } else if input.count <= Self.maximumInputLength {
            input += digit
        }
        isTypingNumber = input != "0"
    }

    mutating func appendDecimalPoint(to input: inout String) {
        if hasDecimalPoint {
            // The current number already has a decimal point, so ignore the key.
        } else if input.hasSuffix("/") {
            input += "0."
        } else if isTypingNumber {
            input += "."
        } else {
            input = "0."
        }
        hasDecimalPoint = true
        isTypingNumber = input != "0"
    }

    mutating func beginFraction(in input: inout String) {
        guard !isEnteringFraction else { return }
        isEnteringFraction = true
        isTypingNumber = true
        hasDecimalPoint = false

        if input == "0" || input == "0.0" {
            input = "1/"
        } else {
            if input.hasSuffix(".") {
                input.removeLast()
            }
            input += "/"
        }
    }

    mutating func deleteBackward(in input: inout String) {
        switch input.last {
        case ".":
            input.removeLast()
            hasDecimalPoint = false
        case "/":
            input.removeLast()
            hasDecimalPoint = input.contains(".")
            isEnteringFraction = false
        default:
            input = String(input.dropLast())
            if input.isEmpty || input == "-" {
                input = "0"
                reset()
            }
        }
    }

    mutating func begin(_ newOperator: CalculatorOperator, input: inout String) {
        if isOperationPending && isTypingNumber {
            evaluate(&input)
        }
        firstOperand = FractionParser.value(of: input)
        pendingOperator = newOperator
        isOperationPending = true
        finishNumber()
    }

    /// Finishes the pending operation. Evaluating again repeats it with the same second number.
    mutating func evaluate(_ input: inout String) {
        let value = FractionParser.value(of: input)
        if isOperationPending {
            secondOperand = value
        } else {
            firstOperand = value
        }

        var result = "\(pendingOperator.apply(firstOperand, secondOperand))"
        if result.hasSuffix(".0") {
            result.removeLast(2)
        }
        input = result
        isOperationPending = false
        finishNumber()
    }

    private mutating func finishNumber() {
        isTypingNumber = false
        isEnteringFraction = false
        hasDecimalPoint = false
    }
}
