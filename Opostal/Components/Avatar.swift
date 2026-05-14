import SwiftUI

/// Generative avatar — no "egg" placeholder. We hash the user's seed into a
/// two-stop gradient and stamp the monogram. Looks like a believable portrait
/// thumbnail at 44pt.
struct Avatar: View {
    let user: User
    var size: CGFloat = 44
    var ring: Ring = .none

    enum Ring {
        case none
        case presence(PresenceStatus)
        case story(seen: Bool)
    }

    var body: some View {
        ZStack {
            ringLayer

            Circle()
                .fill(LinearGradient(colors: gradientColors,
                                     startPoint: .topLeading,
                                     endPoint: .bottomTrailing))
                .frame(width: size, height: size)
                .overlay(
                    Text(user.monogram)
                        .font(.system(size: size * 0.36, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.94))
                )
                .overlay(
                    Circle().stroke(Color.white.opacity(0.18), lineWidth: 0.5)
                )

            if case .presence(.online) = ring {
                Circle()
                    .fill(Color(red: 0.3, green: 0.78, blue: 0.55))
                    .frame(width: size * 0.22, height: size * 0.22)
                    .overlay(Circle().stroke(Palette.canvas, lineWidth: 2))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .frame(width: size, height: size)
            }
        }
        .frame(width: ringFrame, height: ringFrame)
    }

    private var ringFrame: CGFloat {
        switch ring {
        case .story: return size + 8
        default:     return size
        }
    }

    @ViewBuilder
    private var ringLayer: some View {
        if case let .story(seen) = ring {
            Circle()
                .strokeBorder(
                    seen
                    ? AnyShapeStyle(Palette.hairline)
                    : AnyShapeStyle(LinearGradient(
                        colors: [gradientColors[0], gradientColors[1]],
                        startPoint: .top,
                        endPoint: .bottom)),
                    lineWidth: seen ? 1 : 2
                )
                .frame(width: size + 8, height: size + 8)
        }
    }

    /// Stable gradient derived from `avatarSeed` so each contact keeps the same
    /// look across the app. Saturation < 80% per taste-skill rule.
    private var gradientColors: [Color] {
        let palettes: [(Color, Color)] = [
            (Color(red: 0.42, green: 0.55, blue: 0.49), Color(red: 0.20, green: 0.32, blue: 0.30)),
            (Color(red: 0.78, green: 0.55, blue: 0.39), Color(red: 0.46, green: 0.27, blue: 0.18)),
            (Color(red: 0.36, green: 0.45, blue: 0.62), Color(red: 0.18, green: 0.24, blue: 0.40)),
            (Color(red: 0.69, green: 0.45, blue: 0.55), Color(red: 0.40, green: 0.21, blue: 0.30)),
            (Color(red: 0.50, green: 0.50, blue: 0.45), Color(red: 0.24, green: 0.24, blue: 0.22)),
            (Color(red: 0.62, green: 0.49, blue: 0.71), Color(red: 0.32, green: 0.22, blue: 0.42)),
            (Color(red: 0.41, green: 0.59, blue: 0.55), Color(red: 0.18, green: 0.30, blue: 0.30)),
        ]
        let pair = palettes[abs(user.avatarSeed) % palettes.count]
        return [pair.0, pair.1]
    }
}
