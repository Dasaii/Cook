import Foundation

/// The themes a user can choose. Raw values are saved, so never change them.
enum ThemeName: String, CaseIterable, Identifiable {
    case bright = "Bright"
    case subtle = "Subtle"
    case system = "System"

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .bright: "Bright"
        case .subtle: "Subtle"
        case .system: "System"
        }
    }
}
