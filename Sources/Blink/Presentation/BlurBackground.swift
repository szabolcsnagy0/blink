import AppKit
import SwiftUI

/// Frosts whatever is behind the overlay window.
struct BlurBackground: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let effect = NSVisualEffectView()
        effect.material = .fullScreenUI
        effect.blendingMode = .behindWindow
        effect.state = .active
        effect.appearance = NSAppearance(named: .darkAqua)
        return effect
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {}
}
