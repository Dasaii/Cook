import SwiftUI

/// A rounded group of settings rows.
struct SettingsCard<Content: View>: View {
    @ContentBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content
        }
        .padding(.vertical, 6)
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: CornerRadius.section))
    }
}
