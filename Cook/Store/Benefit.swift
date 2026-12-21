import Foundation

/// A reason to buy Cook Pro.
struct Benefit: Identifiable {
    let icon: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource

    var id: String { icon }

    static let all: [Benefit] = [
        Benefit(icon: "circlebadge.2.fill", title: "Multi-units", detail: "Convert to pounds and ounces"),
        Benefit(icon: "carrot.fill", title: "Ingredients", detail: "Convert weight and volume with over 100 ingredients"),
        Benefit(icon: "paintbrush.fill", title: "Themes", detail: "Switch up the look of the app"),
        Benefit(icon: "lock.fill", title: "Lifetime access", detail: "No ads, subscriptions or tracking"),
        Benefit(icon: "heart.fill", title: "Support an indie developer", detail: "Allows for continued development")
    ]
}
