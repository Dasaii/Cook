import SwiftUI

extension Color {
    /// The colours used by the Bright and Subtle themes, and by the settings icons.
    static let rainbow: [Color] = [
        Color(red: 0.8824, green: 0.2706, blue: 0.2706),
        Color(red: 0.8941, green: 0.4863, blue: 0.1216),
        Color(red: 0.8588, green: 0.6549, blue: 0.0392),
        Color(red: 0.1529, green: 0.6824, blue: 0.3765),
        Color(red: 0.1765, green: 0.6118, blue: 0.8588),
        Color(red: 0.5647, green: 0.3176, blue: 0.8784),
        Color(red: 0.8471, green: 0.2275, blue: 0.7490)
    ]

    /// The colour the converter starts with: green.
    static let defaultRainbowIndex = 3
}
