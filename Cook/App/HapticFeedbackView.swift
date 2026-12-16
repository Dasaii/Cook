import SwiftUI

/// Plays the haptics requested through `UnitData.playHaptic(_:)`.
///
/// This is a separate view so that haptics don't update the rest of the interface.
struct HapticFeedbackView: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        Color.clear
            .sensoryFeedback(trigger: app.hapticTrigger) { _, trigger in
                trigger?.style.feedback
            }
            .accessibilityHidden(true)
    }
}
