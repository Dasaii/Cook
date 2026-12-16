import SwiftUI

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
        .frame(width: 36, height: 36)
        .foregroundStyle(.white)
        .background(color, in: .rect(cornerRadius: CornerRadius.medium))
        .accessibilityHidden(true)
    }
}
