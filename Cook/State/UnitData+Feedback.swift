import SwiftUI

extension UnitData {
    /// Plays haptic feedback, unless the user has turned it off.
    func playHaptic(_ style: HapticStyle) {
        guard hapticsEnabled else { return }
        hapticTrigger = HapticTrigger(id: (hapticTrigger?.id ?? 0) + 1, style: style)
    }

    // MARK: Onboarding

    func advanceOnboarding(from step: Int, to nextStep: Int) {
        guard onboardingStep == step else { return }
        withAnimation(.unitFast) { onboardingStep = nextStep }
    }

    /// Moves to the next hint once the user has had time to see the result of the last one.
    func advanceOnboarding(from step: Int, to nextStep: Int, after delay: Duration) async {
        guard onboardingStep == step else { return }
        try? await Task.sleep(for: delay)
        advanceOnboarding(from: step, to: nextStep)
    }

    func finishOnboarding() {
        onboardingStep = 2
    }
}
