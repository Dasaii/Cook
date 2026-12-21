import Foundation

/// Formats conversion results with a precision suited to their size.
enum ConversionFormatter {
    /// The decimal separator the keypad shows. Typed text is always stored with ".", so saved values and
    /// the calculator don't depend on the locale.
    static var decimalSeparator: String {
        Locale.current.decimalSeparator ?? "."
    }

    /// Keypad text as the user should read it, with their locale's decimal separator.
    static func localizedInput(_ text: String) -> String {
        text.replacing(".", with: decimalSeparator)
    }

    /// A result for display, using the user's locale.
    static func displayString(for measurement: Measurement<Dimension>, locale: Locale = .current) -> String {
        string(for: measurement, locale: locale, grouping: .automatic)
    }

    /// A result that can be fed back into the keypad input, so it is never localised or grouped.
    static func inputString(for measurement: Measurement<Dimension>) -> String {
        string(for: measurement, locale: Locale(identifier: "en_US_POSIX"), grouping: .never)
    }

    private static func string(
        for measurement: Measurement<Dimension>,
        locale: Locale,
        grouping: FloatingPointFormatStyle<Double>.Configuration.Grouping
    ) -> String {
        let value = measurement.value

        if measurement.unit == UnitLength.inches, let fraction = commonFraction(for: value) {
            return fraction
        }

        let style = FloatingPointFormatStyle<Double>.number.locale(locale).grouping(grouping)
        let magnitude = abs(value)
        let fractionDigits: Int

        if magnitude == 0 {
            fractionDigits = 0
        } else if magnitude < 0.000_01 || magnitude > 9_999_999 {
            return value.formatted(style.notation(.scientific).precision(.fractionLength(0...1)))
        } else if magnitude < 0.001 {
            fractionDigits = 5
        } else if magnitude < 0.01 {
            fractionDigits = 3
        } else if magnitude < 10 {
            fractionDigits = 2
        } else if magnitude < 100 {
            fractionDigits = 1
        } else {
            fractionDigits = 0
        }

        return value.formatted(style.precision(.fractionLength(0...fractionDigits)))
    }

    /// Inches read more naturally as fractions, so common ones replace their decimal form.
    private static func commonFraction(for value: Double) -> String? {
        // Huge values don't fit in an Int, which would crash.
        guard (0..<1).contains(value) else { return nil }
        return switch Int((value * 100).rounded()) {
        case 25: "1/4"
        case 33: "1/3"
        case 50: "1/2"
        case 75: "3/4"
        default: nil
        }
    }
}
