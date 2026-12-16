import Foundation

/// A cooking ingredient, used to convert between weight and volume.
struct Ingredient: Identifiable {
    let id: String
    let title: LocalizedStringResource
    /// Grams per millilitre.
    let density: Double
    let emoji: String

    /// The first ingredient, water, is the only one available without Pro.
    static let all: [Ingredient] = [
        Ingredient(id: "water", title: "Water", density: 1, emoji: "💧"),
        Ingredient(id: "flour", title: "Flour", density: 0.507, emoji: "🌸"),
        Ingredient(id: "almondFlour", title: "Almond flour", density: 0.406, emoji: "🌼"),
        Ingredient(id: "cornStarch", title: "Corn starch", density: 0.507, emoji: "🌽"),
        Ingredient(id: "brownSugar", title: "Brown sugar", density: 0.93, emoji: "🍭"),
        Ingredient(id: "sugar", title: "Sugar", density: 0.845, emoji: "🍭"),
        Ingredient(id: "icingSugar", title: "Icing sugar", density: 0.528, emoji: "🍰"),
        Ingredient(id: "powderedSugar", title: "Powdered sugar", density: 0.473, emoji: "🍰"),
        Ingredient(id: "coffee", title: "Coffee", density: 0.365, emoji: "☕️"),
        Ingredient(id: "salt", title: "Salt", density: 1.217, emoji: "🧂"),
        Ingredient(id: "milk", title: "Milk", density: 1.03, emoji: "🥛"),
        Ingredient(id: "cream", title: "Cream", density: 1.014, emoji: "🐄"),
        Ingredient(id: "butter", title: "Butter", density: 0.955, emoji: "🧈"),
        Ingredient(id: "oliveOil", title: "Olive oil", density: 0.9, emoji: "🛢"),
        Ingredient(id: "rice", title: "Rice", density: 0.85, emoji: "🍚"),
        Ingredient(id: "oats", title: "Oats", density: 0.659, emoji: "🌾"),
        Ingredient(id: "honey", title: "Honey", density: 1.437, emoji: "🍯"),
        Ingredient(id: "mapleSyrup", title: "Maple Syrup", density: 1.32, emoji: "🍁"),
        Ingredient(id: "nutella", title: "Nutella", density: 1.26, emoji: "🍫"),
        Ingredient(id: "jam", title: "Jam", density: 1.33, emoji: "🍓")
    ]
}
