import SwiftUI

struct OnboardingHint: View {
    @Environment(UnitData.self) private var app

    let text: LocalizedStringResource
    let leadingIcon: String
    var trailingIcon: String?

    var body: some View {
        let palette = app.palette

        HStack {
            Image(systemName: leadingIcon)
            Text(text)
            if let trailingIcon {
                Image(systemName: trailingIcon)
            }
        }
        .bold()
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .foregroundStyle(palette.background)
        .background(palette.label, in: .rect(cornerRadius: CornerRadius.medium))
        .shadow(radius: 20)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(text))
    }
}
