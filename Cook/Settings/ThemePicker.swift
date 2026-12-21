import SwiftUI

struct ThemePicker: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store

    let showUpgrade: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 12) {
                SettingsIcon(source: .system("paintbrush.pointed.fill"), color: Color.rainbow[0])
                Text("Theme")
                    .bold()
                Spacer()
                Text(app.currentTheme.title)
                    .foregroundStyle(.secondary)
                    .padding(.trailing, 8)
            }
            .padding()
            .accessibilityElement(children: .combine)

            ScrollView(.horizontal) {
                HStack(spacing: 16) {
                    ForEach(ThemeName.allCases) { theme in
                        ThemeButton(theme: theme, isSelected: app.currentTheme == theme) {
                            choose(theme)
                        }
                    }
                }
                .padding([.horizontal, .bottom])
            }
            .scrollIndicators(.hidden)
        }
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: CornerRadius.section))
    }

    private func choose(_ theme: ThemeName) {
        if store.isPro {
            withAnimation { app.currentTheme = theme }
        } else {
            showUpgrade()
        }
    }
}
