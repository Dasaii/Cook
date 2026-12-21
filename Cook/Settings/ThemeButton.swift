import SwiftUI

/// A preview of a theme that selects it when tapped.
struct ThemeButton: View {
    let theme: ThemeName
    let isSelected: Bool
    let choose: () -> Void

    var body: some View {
        Button(action: choose) {
            ThemePreview(theme: theme)
                .scaleEffect(isSelected ? 1 : 0.8)
        }
        .buttonStyle(.bounce)
        .accessibilityLabel(Text(theme.title))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
