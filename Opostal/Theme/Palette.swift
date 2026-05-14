import SwiftUI

/// Single palette source for the whole app. Soft Structuralism vibe:
/// warm cream / off-black, single desaturated sage accent. No neon, no pure black.
enum Palette {
    /// App background canvas.
    static let canvas       = Color("Canvas",       bundle: .main, fallbackLight: Color(red: 0.984, green: 0.980, blue: 0.965), fallbackDark: Color(red: 0.043, green: 0.043, blue: 0.055))
    /// Slightly elevated surface for sheets / cards.
    static let surface      = Color("Surface",      bundle: .main, fallbackLight: .white,                                       fallbackDark: Color(red: 0.078, green: 0.078, blue: 0.094))
    /// Strong text.
    static let ink          = Color("Ink",          bundle: .main, fallbackLight: Color(red: 0.067, green: 0.067, blue: 0.078), fallbackDark: Color(red: 0.965, green: 0.965, blue: 0.973))
    /// Secondary / metadata text.
    static let inkMuted     = Color("InkMuted",     bundle: .main, fallbackLight: Color(red: 0.40,  green: 0.41,  blue: 0.44),  fallbackDark: Color(red: 0.62,  green: 0.63,  blue: 0.66))
    /// Hairline separators.
    static let hairline     = Color("Hairline",     bundle: .main, fallbackLight: Color(red: 0.86,  green: 0.86,  blue: 0.84).opacity(0.6), fallbackDark: Color(red: 1, green: 1, blue: 1).opacity(0.08))
    /// Single accent — desaturated sage. Used for outgoing bubbles and primary CTAs.
    static let accent       = Color("AccentColor", bundle: .main, fallbackLight: Color(red: 0.227, green: 0.643, blue: 0.475), fallbackDark: Color(red: 0.337, green: 0.722, blue: 0.529))
}

private extension Color {
    /// Try the asset catalog first, fall back to a hard-coded value if the asset
    /// is missing. Keeps the app rendering even if a colorset hasn't been added yet.
    init(_ name: String, bundle: Bundle, fallbackLight: Color, fallbackDark: Color) {
        if UIColor(named: name, in: bundle, compatibleWith: nil) != nil {
            self = Color(name, bundle: bundle)
        } else {
            self = Color(uiColor: UIColor { trait in
                trait.userInterfaceStyle == .dark
                ? UIColor(fallbackDark)
                : UIColor(fallbackLight)
            })
        }
    }
}
