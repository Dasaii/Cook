import Foundation

/// What's new in one version of the app. Only bigger updates need notes.
struct ReleaseNotes: Identifiable {
    /// The app version the notes arrive with, such as "2.0".
    let version: String
    let features: [ReleaseFeature]

    var id: String { version }

    /// Newest first. Add an entry when a bigger update ships and leave the old ones: someone who skips
    /// a version still sees the newest notes they've missed.
    static let all: [ReleaseNotes] = [
        ReleaseNotes(version: "2.0", features: [
            ReleaseFeature(
                icon: "sparkles",
                title: "A fresh new look",
                detail: "Units, keys and buttons are now made of Liquid Glass."
            ),
            ReleaseFeature(
                icon: "hammer.fill",
                title: "Rebuilt for iOS 26",
                detail: "Cook has been rewritten behind the scenes, ready for what's next."
            ),
            ReleaseFeature(
                icon: "plus.forwardslash.minus",
                title: "A calculator built in",
                detail: "Add, subtract, multiply and divide amounts, or type fractions, right in the keypad."
            ),
            ReleaseFeature(
                icon: "checkmark.seal.fill",
                title: "Cook Pro",
                detail: "Ingredients and pounds-and-ounces now need Cook Pro. If you bought it before, you still have it. If not, tap Restore purchases on the Cook Pro screen."
            )
        ])
    ]
}
