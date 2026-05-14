import SwiftUI

/// Spring animations used across the app. We do not use linear / easeInOut anywhere.
enum Motion {
    /// Default UI spring: weighty but resolves quickly. Matches `stiffness: 100, damping: 20`
    /// from the taste-skill motion engine spec.
    static let primary: Animation = .spring(response: 0.42, dampingFraction: 0.82)
    /// For tab pill morph — a touch slower so the glass effect can settle visibly.
    static let tabMorph: Animation = .spring(response: 0.55, dampingFraction: 0.78)
    /// Tactile feedback on press — fast, slight overshoot.
    static let press: Animation = .spring(response: 0.22, dampingFraction: 0.7)
}
