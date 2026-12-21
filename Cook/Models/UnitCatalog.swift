import Foundation

/// The single source of every unit the app supports.
enum UnitCatalog {
    private static let units: [UnitID: Unit] = Dictionary(
        uniqueKeysWithValues: UnitID.allCases.map { ($0, makeUnit($0)) }
    )

    static func unit(for id: UnitID) -> Unit {
        units[id] ?? makeUnit(id)
    }

    /// Units that could still be added to the converter.
    static func missingUnits(for category: UnitCategory) -> [Unit] {
        let current = Set(category.units.map(\.id))
        return UnitID.allCases.filter { !current.contains($0) }.map(unit(for:))
    }

    private static func makeUnit(_ id: UnitID) -> Unit {
        switch id {
        case .kilograms: Unit(id: id, unit: UnitMass.kilograms, kind: .weight)
        case .grams: Unit(id: id, unit: UnitMass.grams, kind: .weight)
        case .ounces: Unit(id: id, unit: UnitMass.ounces, kind: .weight)
        case .pounds: Unit(id: id, unit: UnitMass.pounds, kind: .weight)
        case .poundsAndOunces: Unit(id: id, unit: UnitMass.ounces, secondaryUnit: UnitMass.pounds, kind: .weight)
        case .sticks: Unit(id: id, unit: UnitMass.butterSticks, kind: .weight, name: String(localized: "sticks of butter"))

        case .milliliters: Unit(id: id, unit: UnitVolume.milliliters, kind: .volume)
        case .liters: Unit(id: id, unit: UnitVolume.liters, kind: .volume)
        case .cups: Unit(id: id, unit: UnitVolume.cups, kind: .volume, flagEmoji: "🇺🇸")
        case .metricCups: Unit(id: id, unit: UnitVolume.metricCups, kind: .volume)
        case .fluidOunces: Unit(id: id, unit: UnitVolume.fluidOunces, kind: .volume, name: String(localized: "fluid ounces"))
        case .teaspoons: Unit(id: id, unit: UnitVolume.teaspoons, kind: .volume, flagEmoji: "🇺🇸")
        case .tablespoons: Unit(id: id, unit: UnitVolume.tablespoons, kind: .volume, flagEmoji: "🇺🇸")
        case .pints: Unit(id: id, unit: UnitVolume.pints, kind: .volume, flagEmoji: "🇺🇸")
        case .quarts: Unit(id: id, unit: UnitVolume.quarts, kind: .volume, flagEmoji: "🇺🇸", name: String(localized: "quarts"))
        case .imperialTeaspoons: Unit(id: id, unit: UnitVolume.imperialTeaspoons, kind: .volume, flagEmoji: "🇬🇧")
        case .imperialTablespoons: Unit(id: id, unit: UnitVolume.imperialTablespoons, kind: .volume, flagEmoji: "🇬🇧")
        case .imperialFluidOunces: Unit(id: id, unit: UnitVolume.imperialFluidOunces, kind: .volume, flagEmoji: "🇬🇧", name: String(localized: "fluid ounces"))
        case .imperialPints: Unit(id: id, unit: UnitVolume.imperialPints, kind: .volume, flagEmoji: "🇬🇧")
        case .imperialQuart: Unit(id: id, unit: UnitVolume.imperialQuarts, kind: .volume, flagEmoji: "🇬🇧", name: String(localized: "quarts"))
        case .imperialGallons: Unit(id: id, unit: UnitVolume.imperialGallons, kind: .volume, flagEmoji: "🇬🇧")
        case .imperialCups: Unit(id: id, unit: UnitVolume.imperialCups, kind: .volume, flagEmoji: "🇬🇧", name: String(localized: "cups"))
        }
    }
}
