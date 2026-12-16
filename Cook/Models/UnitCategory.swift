import Foundation

/// The converter's units, its selected unit and the value being converted.
///
/// Property names are the saved JSON keys, so never rename them.
struct UnitCategory: Codable, Hashable {
    /// The main value, or the smaller part of a combined unit (ounces in "pounds and ounces").
    var input = "0"
    /// The larger part of a combined unit (pounds in "pounds and ounces").
    var secondaryInput = "0"
    var units: [Unit]
    var selected: UnitID

    var selectedUnit: Unit {
        UnitCatalog.unit(for: selected)
    }

    static var `default`: UnitCategory {
        let ids: [UnitID] = [.grams, .ounces, .pounds, .teaspoons, .tablespoons, .cups]
        return UnitCategory(units: ids.map(UnitCatalog.unit(for:)), selected: ids[0])
    }
}
