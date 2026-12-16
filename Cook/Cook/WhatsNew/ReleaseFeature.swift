import Foundation

/// One thing that's new in a version of the app.
struct ReleaseFeature: Identifiable {
    /// An SF Symbol name.
    let icon: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource

    var id: String { icon }
}
