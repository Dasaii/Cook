import SwiftUI

struct SettingsToggle: View {
    let title: LocalizedStringResource
    let icon: String
    let color: Color
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            SettingsIcon(source: .system(icon), color: color)

            Toggle(isOn: $isOn) {
                Text(title)
                    .bold()
            }
            .tint(color)
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
    }
}
