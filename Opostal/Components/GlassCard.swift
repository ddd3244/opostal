import SwiftUI

/// "Double-bezel" card from soft-skill: outer shell + inner core with
/// concentric radii. Used for Settings rows, Story cells, etc.
struct GlassCard<Content: View>: View {
    var corner: CGFloat = 24
    var inset: CGFloat = 6
    var padding: CGFloat = 18
    var tinted: Bool = false
    @ViewBuilder var content: () -> Content

    var body: some View {
        let outerR = corner
        let innerR = max(corner - inset - 2, 8)

        ZStack {
            RoundedRectangle(cornerRadius: outerR, style: .continuous)
                .fill(Palette.surface.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: outerR, style: .continuous)
                        .stroke(Palette.hairline, lineWidth: 1)
                )
                .background(
                    RoundedRectangle(cornerRadius: outerR, style: .continuous)
                        .fill(.ultraThinMaterial)
                )
                .shadow(color: .black.opacity(0.05), radius: 24, x: 0, y: 16)

            content()
                .padding(padding)
                .background(
                    RoundedRectangle(cornerRadius: innerR, style: .continuous)
                        .fill(tinted ? Palette.accent.opacity(0.08) : Palette.surface)
                        .overlay(
                            RoundedRectangle(cornerRadius: innerR, style: .continuous)
                                .stroke(Color.white.opacity(0.06), lineWidth: 1)
                        )
                )
                .padding(inset)
        }
    }
}
