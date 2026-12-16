import SwiftUI

/// A key on the keypad.
struct Key: Identifiable {
    /// The character typed or shown when there is no icon. Labels are unique across the keypad.
    let label: String
    let action: KeyAction
    var icon: IconSource?
    var isWide = false
    /// Describes keys whose icon or symbol isn't clear when spoken.
    var accessibilityLabel: LocalizedStringResource?
    /// Lets the key be pressed from a hardware keyboard.
    var shortcut: KeyboardShortcut?

    var id: String { label }

    var isOperation: Bool {
        if case .operation = action { true } else { false }
    }
}
