import SwiftUI

/// A preview of a theme that selects it when tapped.
struct ThemeButton: View {
    let theme: ThemeName
    let isSelected: Bool
    let choose: () -> Void

    private var previewColor: Color {
        theme == .system ? .primary : Color.rainbow[0]
    }

    var body: some View {
        Button(action: choose) {
            Image(theme == .bright ? .bright : .subtle)
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .background {
                    // The Subtle artwork has rounded corners, so its colour sits slightly inside its edges.
                    previewColor
                        .padding(theme == .bright ? 0 : 5)
                }
                .clipShape(.rect(cornerRadius: CornerRadius.large))
                .scaleEffect(isSelected ? 1 : 0.8)
        }
        .buttonStyle(.bounce)
        .accessibilityLabel(Text(theme.title))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
