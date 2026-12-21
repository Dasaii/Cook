import Foundation

/// Reads the text typed on the keypad, which can be a decimal ("1.5") or a fraction ("3/4").
enum FractionParser {
    static func value(of text: String) -> Double {
        Double(decimalString(from: text)) ?? 0
    }

    /// Converts keypad text into a plain decimal string. An unfinished fraction such as "3/" reads as "3".
    static func decimalString(from text: String) -> String {
        let text = text.replacing(",", with: "")
        guard !text.hasSuffix("/") else { return String(text.dropLast()) }
        guard let slash = text.firstIndex(of: "/") else { return text }

        let numerator = text[..<slash]
        var denominator = text[text.index(after: slash)...]
        if denominator.hasSuffix(".") {
            denominator.removeLast()
        }

        guard let top = Double(numerator), let bottom = Double(denominator) else { return "0" }
        return String(top / bottom)
    }
}
