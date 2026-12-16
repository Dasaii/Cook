import SwiftUI

extension Animation {
    static let unitSlow = Animation.linear(duration: 0.4)
    static let unitMedium = Animation.easeInOut(duration: 0.4)
    static let unitFast = Animation.easeInOut(duration: 0.2)
    static let unitSpring = Animation.spring(response: 0.4, dampingFraction: 0.7)
    static let unitBounce = Animation.spring(response: 0.2, dampingFraction: 0.3)
}
