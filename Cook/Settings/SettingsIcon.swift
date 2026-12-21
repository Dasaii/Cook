import SwiftUI

/// A white symbol on a small tile of tinted glass.
struct SettingsIcon: View {
    let source: IconSource
    let color: Color

    var body: some View {
        Group {
            switch source {
            case .system(let name):
                Image(systemName: name)
                    .font(.headline)
                    .bold()
            case .asset(let resource):
                Image(resource)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22)
            }
        }
        .foregroundStyle(.white)
        .shadow(color: .black.opacity(0.3), radius: 1.5, y: 1)
        .frame(width: 36, height: 36)
        .glassEffect(.regular.tint(color), in: .rect(cornerRadius: CornerRadius.medium))
        .accessibilityHidden(true)
    }
}
