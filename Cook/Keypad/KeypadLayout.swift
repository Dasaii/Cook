import SwiftUI

/// The keypad's rows. Each is one column wider than the screen; the last column holds the operators.
enum KeypadLayout {
    static let rows: [[Key]] = [
        [
            digit("7"), digit("8"), digit("9"),
            Key(label: "<", action: .backspace, icon: .system("delete.left.fill"), accessibilityLabel: "Delete", shortcut: KeyboardShortcut(.delete, modifiers: [])),
            operation("/", .divide, icon: "divide", accessibilityLabel: "Divide")
        ],
        [
            digit("4"), digit("5"), digit("6"),
            Key(label: "?", action: .toggleOperators, icon: .asset(.mathsIcon), accessibilityLabel: "Show operators"),
            operation("*", .multiply, icon: "multiply", accessibilityLabel: "Multiply")
        ],
        [
            digit("1"), digit("2"), digit("3"),
            Key(label: "1/X", action: .fraction, icon: .asset(.fractionicon), accessibilityLabel: "Fraction"),
            operation("-", .subtract, icon: "minus", accessibilityLabel: "Subtract")
        ],
        [
            digit("0", isWide: true),
            Key(label: ".", action: .decimalPoint, accessibilityLabel: "Decimal point", shortcut: KeyboardShortcut(".", modifiers: [])),
            Key(label: "=", action: .equals, icon: .system("equal"), accessibilityLabel: "Equals", shortcut: KeyboardShortcut(.return, modifiers: [])),
            operation("+", .add, icon: "plus", accessibilityLabel: "Add")
        ]
    ]

    private static func digit(_ digit: String, isWide: Bool = false) -> Key {
        Key(label: digit, action: .digit(digit), isWide: isWide, shortcut: shortcut(for: digit))
    }

    private static func operation(
        _ label: String,
        _ calculatorOperator: CalculatorOperator,
        icon: String,
        accessibilityLabel: LocalizedStringResource
    ) -> Key {
        Key(
            label: label,
            action: .operation(calculatorOperator),
            icon: .system(icon),
            accessibilityLabel: accessibilityLabel,
            shortcut: shortcut(for: label)
        )
    }

    private static func shortcut(for label: String) -> KeyboardShortcut {
        KeyboardShortcut(KeyEquivalent(Character(label)), modifiers: [])
    }
}
