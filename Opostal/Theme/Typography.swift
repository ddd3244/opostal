import SwiftUI

/// Deterministic typography. We do not ship a custom font with the build to keep
/// the IPA tiny, but we lock the system font with weights and tracking that match
/// the soft-skill brief (Plus Jakarta-style proportions).
enum Type {
    static func display(_ size: CGFloat = 34) -> Font {
        .system(size: size, weight: .semibold, design: .default)
    }
    static func title(_ size: CGFloat = 22) -> Font {
        .system(size: size, weight: .semibold, design: .default)
    }
    static func body(_ size: CGFloat = 16) -> Font {
        .system(size: size, weight: .regular, design: .default)
    }
    static func caption(_ size: CGFloat = 12) -> Font {
        .system(size: size, weight: .medium, design: .default)
    }
    static let monoSmall: Font = .system(size: 11, weight: .medium, design: .monospaced)
}

extension Text {
    /// Eyebrow tag style: tiny, all caps, wide tracking, muted. Matches the soft-skill
    /// "eyebrow" pattern we use above section titles.
    func eyebrow() -> some View {
        self
            .font(.system(size: 10, weight: .medium))
            .tracking(2.4)
            .textCase(.uppercase)
            .foregroundStyle(Palette.inkMuted)
    }
}
