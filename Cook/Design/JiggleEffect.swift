import SwiftUI

/// Rocks a view gently from side to side, like apps on the Home Screen while they're being arranged.
///
/// The rocking fades in and out rather than starting and stopping at once.
struct JiggleEffect: ViewModifier {
    let isActive: Bool
    /// Varies the timing, so neighbouring views don't move in step.
    let seed: Int

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// How far into the rocking the view is, from 0 (still) to 1 (full swing). Animated.
    @State private var strength = 0.0
    /// Keeps the timeline running while the rocking fades out.
    @State private var isRunning = false

    func body(content: Content) -> some View {
        TimelineView(.animation(paused: !isRunning)) { context in
            content.modifier(JiggleRotation(
                strength: strength,
                time: context.date.timeIntervalSinceReferenceDate,
                seed: seed
            ))
        }
        .onChange(of: isActive && !reduceMotion, initial: true) { _, isJiggling in
            if isJiggling { isRunning = true }
            withAnimation(.smooth(duration: 0.5)) {
                strength = isJiggling ? 1 : 0
            } completion: {
                if !isJiggling { isRunning = false }
            }
        }
    }
}

/// Turns the view to its place in the swing, with the strength animatable so the swing can fade.
private struct JiggleRotation: ViewModifier, Animatable {
    var strength: Double
    let time: Double
    let seed: Int

    var animatableData: Double {
        get { strength }
        set { strength = newValue }
    }

    /// About a degree each way, a little over twice a second.
    private static let maximumAngle = 1.0

    func body(content: Content) -> some View {
        let speed = seed.isMultiple(of: 2) ? 26.0 : 29.0
        let phase = Double(seed) * 1.3
        let angle = sin(time * speed + phase) * Self.maximumAngle * strength
        // Glass reshapes rather than turning as one piece, so views given this shouldn't be glass while it runs.
        content.rotationEffect(.degrees(angle))
    }
}

extension View {
    func jiggle(_ isActive: Bool, seed: Int) -> some View {
        modifier(JiggleEffect(isActive: isActive, seed: seed))
    }
}
