import SwiftUI

struct KeyButton: View {
    @Environment(UnitData.self) private var app

    let key: Key
    let width: Double
    /// Shifts the label of a wide key so it lines up with the column above.
    let labelOffset: Double
    let ignoresTaps: Bool

    private var isPendingOperator: Bool {
        app.calculator.isOperationPending && key.action == .operation(app.calculator.pendingOperator)
    }

    var body: some View {
        let palette = app.palette

        Button(action: press) {
            KeyLabel(key: key)
                .offset(x: labelOffset)
                .frame(width: width)
                .frame(minHeight: 44)
                .foregroundStyle(isPendingOperator ? palette.background : palette.label)
                // Never exactly 1: SwiftUI skips the layer for full opacity, and building it during
                // the first swipe made that swipe stutter.
                .opacity(app.isShowingOperators && !key.isOperation ? 0.5 : 0.999)
        }
        .buttonStyle(.glassControl(isPendingOperator ? .regular.tint(palette.label) : .clear, in: .capsule))
        .keyboardShortcut(key.shortcut)
        .simultaneousGesture(
            LongPressGesture().onEnded { _ in clear() },
            isEnabled: key.action == .backspace
        )
        .accessibilityLabel(key.accessibilityLabel.map { Text($0) } ?? Text(verbatim: key.label))
        .accessibilityAddTraits(isPendingOperator ? .isSelected : [])
        .accessibilityActions {
            if key.action == .backspace {
                Button("Clear", action: clear)
            }
        }
    }

    private func press() {
        guard !ignoresTaps else { return }
        app.playHaptic(.light)
        app.perform(key.action)
    }

    private func clear() {
        app.playHaptic(.heavy)
        app.perform(.clear)
    }
}
