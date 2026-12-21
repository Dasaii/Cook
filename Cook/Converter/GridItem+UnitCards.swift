import SwiftUI

extension GridItem {
    /// Two or more columns of cards, or wide cards for the list layout and for very large text.
    static func unitCards(isGridView: Bool, textSize: DynamicTypeSize) -> [GridItem] {
        let usesWideCards = !isGridView || textSize.isAccessibilitySize
        return [GridItem(.adaptive(minimum: usesWideCards ? 300 : 160), spacing: unitCardColumnSpacing)]
    }

    /// The space between columns of unit cards.
    static let unitCardColumnSpacing = 16.0
}
