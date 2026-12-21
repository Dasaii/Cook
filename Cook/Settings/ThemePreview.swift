import SwiftUI

/// A miniature converter page in a theme's colours, with its first unit selected.
struct ThemePreview: View {
    let theme: ThemeName

    private var palette: CategoryPalette {
        CategoryPalette(theme: .named(theme), position: 0)
    }

    var body: some View {
        // No glass container, so neighbouring cards don't blend into each other at this size.
        VStack(spacing: 6) {
            HStack(spacing: 6) {
                card(isSelected: true)
                card(isSelected: false)
            }
            HStack(spacing: 6) {
                card(isSelected: false)
                card(isSelected: false)
            }
        }
        .padding(10)
        .frame(width: 80, height: 80)
        .background(palette.background, in: .rect(cornerRadius: CornerRadius.large))
    }

    /// The same fill and glass as a unit card.
    private func card(isSelected: Bool) -> some View {
        let shape = RoundedRectangle(cornerRadius: CornerRadius.small)

        return shape
            .fill(palette.selectedBackground.opacity(isSelected ? palette.selectedOpacity : 0))
            .glassEffect(isSelected ? .regular.tint(palette.selectedTint) : .clear, in: shape)
    }
}

#Preview {
    HStack {
        ForEach(ThemeName.allCases) { theme in
            ThemePreview(theme: theme)
        }
    }
}
