import SwiftUI

/// Hints that float above the input bar, shown one at a time until each feature has been used.
struct OnboardingOverlay: View {
    @Environment(UnitData.self) private var app

    var body: some View {
        ZStack {
            switch app.onboardingStep {
            case 0:
                OnboardingHint(text: "Long press and drag to reorder units", leadingIcon: "arrow.up.and.down")
                    .offset(y: -72)
            case 1:
                SpeechBubble(text: "Change ingredient to convert\nbetween weight and volume", tailPosition: IngredientButton.size / 2)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .offset(y: -64)
            default:
                EmptyView()
            }
        }
        .transition(.opacity)
        .animation(.unitFast, value: app.onboardingStep)
        .allowsHitTesting(false)
    }
}
