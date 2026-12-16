import Foundation

/// Identifies every unit the app supports.
///
/// Case names are saved to disk (synthesised `Codable` keys enums by case name), so never rename a case.
enum UnitID: Codable, CaseIterable, Hashable {
    // Weight
    case kilograms, grams, ounces, pounds, poundsAndOunces, sticks
    // Volume
    case milliliters, liters, cups, metricCups, fluidOunces, teaspoons, tablespoons, pints, quarts
    case imperialTeaspoons, imperialTablespoons, imperialFluidOunces, imperialPints, imperialQuart, imperialGallons, imperialCups
}
