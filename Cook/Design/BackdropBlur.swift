import SwiftUI
import UIKit

/// A plain blur of whatever is behind it, with none of the system material's tint.
///
/// The system materials lighten, darken or grey what they blur, and change with the
/// system's glass and transparency settings, so they look different from phone to phone.
/// This keeps only the blur, so the palette colour behind shows through unchanged.
struct BackdropBlur: UIViewRepresentable {
    func makeUIView(context: Context) -> TintlessBlurView {
        TintlessBlurView(effect: UIBlurEffect(style: .light))
    }

    func updateUIView(_ view: TintlessBlurView, context: Context) {}
}

final class TintlessBlurView: UIVisualEffectView {
    override func layoutSubviews() {
        super.layoutSubviews()
        // UIKit draws the material's tint in subviews layered over the blurred backdrop, and can
        // add them again when the appearance changes, so hide everything but the backdrop on each layout.
        // If a future iOS names the backdrop differently, nothing is hidden and the material shows as normal.
        guard subviews.contains(where: Self.isBackdrop) else { return }
        for subview in subviews where !Self.isBackdrop(subview) {
            subview.isHidden = true
        }
    }

    private static func isBackdrop(_ view: UIView) -> Bool {
        String(describing: type(of: view)).contains("Backdrop")
    }
}
