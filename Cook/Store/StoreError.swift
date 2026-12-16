import Foundation

enum StoreError: LocalizedError {
    case failedVerification
    case nothingToRestore

    var errorDescription: String? {
        switch self {
        case .failedVerification: String(localized: "The App Store couldn't verify this purchase.")
        case .nothingToRestore: String(localized: "No purchase was found. Check you're signed in to the App Store with the account you used to buy Cook Pro.")
        }
    }
}
