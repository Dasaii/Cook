import SwiftUI

enum HapticStyle {
    case light, heavy, success

    var feedback: SensoryFeedback {
        switch self {
        case .light: .impact(weight: .light)
        case .heavy: .impact(weight: .heavy)
        case .success: .success
        }
    }
}
