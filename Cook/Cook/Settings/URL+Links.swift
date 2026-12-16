import Foundation

/// The app's fixed web links. A typo here should fail immediately in development, so they're force-unwrapped.
extension URL {
    static let writeReview = URL(string: "https://apps.apple.com/app/id1512961565?action=write-review")!
    static let feedbackForm = URL(string: "https://forms.gle/uFYqPRuzBs3esTpn6")!
    static let website = URL(string: "https://davidstribling.com")!
    static let twitter = URL(string: "https://www.twitter.com/dasaii")!
}
