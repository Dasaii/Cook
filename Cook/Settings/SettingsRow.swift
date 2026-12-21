import SwiftUI

/// A row that opens another screen or a link.
struct SettingsRow: View {
    let title: LocalizedStringResource
    let icon: IconSource
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            SettingsIcon(source: icon, color: color)

            Text(title)
                .bold()
                .foregroundStyle(Color.primary)

            Spacer()

            Image(systemName: "chevron.right")
                .bold()
                .foregroundStyle(Color.secondary)
                .accessibilityHidden(true)
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .contentShape(.rect)
    }
}
