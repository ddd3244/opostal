import SwiftUI

/// Three breathing dots used both in the conversation row preview and inside
/// the conversation while the peer is typing. The infinite pulse is isolated
/// here so it never re-renders parent views.
struct TypingDots: View {
    @State private var phase: CGFloat = 0

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(Palette.accent)
                    .frame(width: 6, height: 6)
                    .opacity(opacity(for: i))
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                phase = 1
            }
        }
        .accessibilityLabel("Typing")
    }

    private func opacity(for i: Int) -> Double {
        let offset = Double(i) * 0.25
        let v = 0.35 + 0.65 * abs(sin((Double(phase) + offset) * .pi))
        return v
    }
}
