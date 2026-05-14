import SwiftUI

/// Floating Liquid Glass composer pill anchored above the keyboard.
/// Mic button is the secondary CTA when the field is empty; the send arrow
/// replaces it when there's content (springy swap).
struct ComposerBar: View {
    @Binding var text: String
    var focused: FocusState<Bool>.Binding
    var onSend: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            CircleAction(icon: "plus")

            HStack(spacing: 6) {
                TextField("Message", text: $text, axis: .vertical)
                    .focused(focused)
                    .lineLimit(1...5)
                    .font(Type.body(15.5))
                    .padding(.vertical, 10)
                    .padding(.horizontal, 14)
            }
            .frame(maxWidth: .infinity)
            .background {
                if #available(iOS 26.0, *) {
                    Capsule().fill(.clear).glassEffect(.regular.interactive(), in: .capsule)
                } else {
                    Capsule().fill(.ultraThinMaterial)
                }
            }
            .overlay(Capsule().stroke(Palette.hairline, lineWidth: 1))

            Group {
                if text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    CircleAction(icon: "mic")
                        .transition(.asymmetric(insertion: .scale.combined(with: .opacity),
                                                removal: .scale.combined(with: .opacity)))
                } else {
                    Button(action: onSend) {
                        Image(systemName: "arrow.up")
                            .font(.system(size: 16, weight: .bold))
                            .frame(width: 44, height: 44)
                            .foregroundStyle(.white)
                            .background(
                                Circle().fill(Palette.accent)
                                    .shadow(color: Palette.accent.opacity(0.35), radius: 14, y: 6)
                            )
                    }
                    .buttonStyle(.plain)
                    .transition(.asymmetric(insertion: .scale.combined(with: .opacity),
                                            removal: .scale.combined(with: .opacity)))
                    .sensoryFeedback(.success, trigger: text.isEmpty)
                }
            }
            .animation(Motion.press, value: text.isEmpty)
        }
    }
}

private struct CircleAction: View {
    let icon: String
    var body: some View {
        Image(systemName: icon)
            .font(.system(size: 17, weight: .medium))
            .frame(width: 44, height: 44)
            .foregroundStyle(Palette.ink)
            .background {
                if #available(iOS 26.0, *) {
                    Circle().fill(.clear).glassEffect(.regular.interactive(), in: .circle)
                } else {
                    Circle().fill(.ultraThinMaterial)
                }
            }
            .overlay(Circle().stroke(Palette.hairline, lineWidth: 1))
    }
}
