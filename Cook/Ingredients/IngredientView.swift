import SwiftUI

/// Chooses the ingredient used to convert between weight and volume when cooking.
struct IngredientView: View {
    @Environment(UnitData.self) private var app
    @Environment(StoreKitManager.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var isShowingUpgrade = false
    @State private var searchText = ""

    /// Water first, then the rest alphabetically. Each keeps its index in `Ingredient.all`,
    /// which is how the selection is saved.
    private static let sortedIndices: [Int] = {
        let rest = Ingredient.all.indices.dropFirst().sorted {
            String(localized: Ingredient.all[$0].title)
                .localizedStandardCompare(String(localized: Ingredient.all[$1].title)) == .orderedAscending
        }
        return [0] + rest
    }()

    private var visibleIndices: [Int] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return Self.sortedIndices }
        return Self.sortedIndices.filter {
            String(localized: Ingredient.all[$0].title).localizedStandardContains(query)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(visibleIndices, id: \.self) { index in
                    IngredientRow(
                        ingredient: Ingredient.all[index],
                        isSelected: app.selectedIngredientIndex == index,
                        isLocked: isLocked(index)
                    ) {
                        choose(index)
                    }
                }
            }
            .overlay {
                if visibleIndices.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                }
            }
            .searchable(text: $searchText, prompt: "Search ingredients")
            .navigationTitle("Choose ingredient")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) { dismiss() }
                }
            }
            .sheet(isPresented: $isShowingUpgrade) {
                UpgradeToProView()
            }
        }
        .tint(app.palette.tint)
    }

    /// Only the first ingredient, water, is available without Pro.
    private func isLocked(_ index: Int) -> Bool {
        !store.isPro && index != 0
    }

    private func choose(_ index: Int) {
        if isLocked(index) {
            isShowingUpgrade = true
        } else {
            app.selectedIngredientIndex = index
            dismiss()
        }
    }
}

#Preview {
    IngredientView()
        .environment(UnitData())
        .environment(StoreKitManager())
}
