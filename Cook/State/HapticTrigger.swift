import Foundation

/// A request to play haptic feedback. Each request has a new `id`, so repeated styles still trigger.
struct HapticTrigger: Equatable {
    let id: Int
    let style: HapticStyle
}
