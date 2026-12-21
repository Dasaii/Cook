import SwiftUI

extension EnvironmentValues {
    /// Whether to keep animations calm: set when either the system's Reduce Motion or Cook's own setting is on.
    /// Read this rather than the system setting alone.
    @Entry var reducesMotion = false
}
