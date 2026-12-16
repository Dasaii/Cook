import SwiftUI

struct IngredientRow: View {
    let ingredient: Ingredient
    let isSelected: Bool
    let isLocked: Bool
    let choose: () -> Void

    var body: some View {
        Button(action: choose) {
            HStack(spacing: 16) {
                Text(verbatim: ingredient.emoji)
                    .frame(width: 36, height: 36)
                    .background(Color(.tertiarySystemGroupedBackground), in: .rect(cornerRadius: CornerRadius.small))
                    .accessibilityHidden(true)

                Text(ingredient.title)
                    .foregroundStyle(Color.primary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .bold()
                        .foregroundStyle(.tint)
                        .accessibilityHidden(true)
                } else if isLocked {
                    ProTag()
                }
            }
            .padding(.vertical, 4)
            // Start the separator at the ingredient's name, past the emoji and its spacing.
            .alignmentGuide(.listRowSeparatorLeading) { $0[.leading] + 52 }
        }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
