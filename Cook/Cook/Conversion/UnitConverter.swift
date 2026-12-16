import Foundation

/// The conversion maths behind the converter screen.
enum UnitConverter {
    /// A value split across the two parts of a combined unit, such as 5 feet and 11 inches.
    struct SplitValue {
        let major: Measurement<Dimension>
        let minor: Measurement<Dimension>
    }

    /// The value typed, combining both fields when its unit has two parts.
    static func enteredMeasurement(for category: UnitCategory) -> Measurement<Dimension> {
        let selected = category.selectedUnit
        let primary = Measurement(value: FractionParser.value(of: category.input), unit: selected.unit)
        guard let secondaryUnit = selected.secondaryUnit else { return primary }

        let secondary = Measurement(value: FractionParser.value(of: category.secondaryInput), unit: secondaryUnit)
        return convert(secondary, to: selected.unit) + primary
    }

    /// The value to convert for `target`. Weight and volume differ by the ingredient's density.
    static func sourceMeasurement(for target: Unit, in category: UnitCategory, ingredient: Ingredient) -> Measurement<Dimension> {
        let measurement = enteredMeasurement(for: category)
        return adjust(measurement, of: category.selectedUnit, for: target, ingredient: ingredient)
    }

    /// Applies an ingredient's density when converting between weight and volume.
    static func adjust(
        _ measurement: Measurement<Dimension>,
        of source: Unit,
        for target: Unit,
        ingredient: Ingredient
    ) -> Measurement<Dimension> {
        guard source.kind != target.kind else { return measurement }
        var measurement = measurement
        switch source.kind {
        case .weight: measurement.value /= ingredient.density
        case .volume: measurement.value *= ingredient.density
        }
        return measurement
    }

    /// The text shown on a unit's card.
    static func displayString(for target: Unit, in category: UnitCategory, ingredient: Ingredient) -> String {
        let source = sourceMeasurement(for: target, in: category, ingredient: ingredient)
        // The unit being typed in keeps its fraction, so that 5 ft 10½ doesn't show as 5 ft 11.
        return displayString(for: source, in: target, minorStep: target.id == category.selected ? 0.1 : 1)
    }

    /// A measurement converted to `target`, as text.
    static func displayString(for source: Measurement<Dimension>, in target: Unit, minorStep: Double = 1) -> String {
        if let split = split(source, into: target, minorStep: minorStep) {
            let major = ConversionFormatter.displayString(for: split.major)
            let minor = ConversionFormatter.displayString(for: split.minor)
            return "\(major) \(target.symbol) \(minor)"
        }

        return ConversionFormatter.displayString(for: convert(source, to: target.unit))
    }

    /// Splits a value into whole major units and the remaining minor units, or returns `nil` for single units.
    ///
    /// The minor part is rounded to a multiple of `minorStep`. Whole numbers are how people say these, so 180 cm is
    /// 5 ft 11 rather than 5 ft 10.9.
    static func split(_ measurement: Measurement<Dimension>, into target: Unit, minorStep: Double = 1) -> SplitValue? {
        guard let majorUnit = target.secondaryUnit else { return nil }

        let total = convert(measurement, to: target.unit).value
        let minorPerMajor = convert(Measurement(value: 1, unit: majorUnit), to: target.unit).value.rounded()
        // With no major part there's nothing else to show the size, so keep a decimal place.
        let step = abs(total) < minorPerMajor ? min(minorStep, 0.1) : minorStep

        // Round before splitting, so that 5 ft 11.9 becomes 6 ft 0 and never 5 ft 12.
        let stepsPerUnit = (1 / step).rounded()
        let rounded = (total * stepsPerUnit).rounded() / stepsPerUnit
        let major = (rounded / minorPerMajor).rounded(.towardZero)
        let minor = abs(rounded - major * minorPerMajor)
        return SplitValue(
            major: Measurement(value: major, unit: majorUnit),
            minor: Measurement(value: (minor * stepsPerUnit).rounded() / stepsPerUnit, unit: target.unit)
        )
    }

    /// Converts through base units rather than `converted(to:)`.
    ///
    /// Cooking converts between weight and volume, which `Measurement` can't do directly. It works here because
    /// one litre of water weighs one kilogram, the base units of `UnitVolume` and `UnitMass`.
    static func convert(_ measurement: Measurement<Dimension>, to unit: Dimension) -> Measurement<Dimension> {
        let baseValue = measurement.unit.converter.baseUnitValue(fromValue: measurement.value)
        return Measurement(value: unit.converter.value(fromBaseUnitValue: baseValue), unit: unit)
    }
}
