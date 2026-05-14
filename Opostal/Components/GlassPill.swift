import SwiftUI

/// A reusable floating pill with Liquid Glass material.
/// Used for FABs, status chips, and contextual action buttons throughout the app.
struct GlassPill<Content: View>: View {
    var height: CGFloat = 48
    var padH: CGFloat = 20
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .frame(height: height)
            .padding(.horizontal, padH)
            .background {
                if #available(iOS 26.0, *) {
                    Capsule()
                        .fill(.clear)
                        .glassEffect(.regular.interactive(), in: .capsule)
                } else {
                    Capsule()
                        .fill(.ultraThinMaterial)
                }
            }
            .overlay(
                Capsule()
                    .stroke(Palette.hairline, lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.08), radius: 16, y: 8)
    }
}
