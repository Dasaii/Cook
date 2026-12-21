import Foundation

/// Decides when to show release notes: once, the first time the app opens after updating to a version that has them.
///
/// New installs never see them, because there's nothing they've updated from.
enum WhatsNew {
    private static let lastSeenKey = "lastSeenReleaseNotesVersion"
    /// Every version of the app has saved this on its first launch, so without it this is a new install.
    private static let earlierLaunchKey = "reviewActionCompletedCount"

    /// Call this at launch, before anything else is saved.
    static func noteLaunch(currentVersion: String = Bundle.main.appVersion, defaults: UserDefaults = .standard) {
        guard defaults.string(forKey: lastSeenKey) == nil, defaults.object(forKey: earlierLaunchKey) == nil else { return }
        defaults.set(currentVersion, forKey: lastSeenKey)
    }

    /// Returns any notes that are due and marks them as seen, so they're only ever offered once.
    static func takePendingNotes(
        from all: [ReleaseNotes] = ReleaseNotes.all,
        currentVersion: String = Bundle.main.appVersion,
        defaults: UserDefaults = .standard
    ) -> ReleaseNotes? {
        // Nothing saved means they've updated from a version that didn't have release notes.
        let lastSeen = defaults.string(forKey: lastSeenKey) ?? "0"
        let notes = all
            .filter { isVersion($0.version, newerThan: lastSeen) && !isVersion($0.version, newerThan: currentVersion) }
            .max { isVersion($1.version, newerThan: $0.version) }

        if notes != nil {
            defaults.set(currentVersion, forKey: lastSeenKey)
        }
        return notes
    }

    /// Compares numerically, so 1.10 is newer than 1.9.
    private static func isVersion(_ version: String, newerThan other: String) -> Bool {
        version.compare(other, options: .numeric) == .orderedDescending
    }
}
