import SwiftUI

/// Editorial-luxury layout for stories: a 2-column asymmetric grid (Bento-ish)
/// where the first cell is a tall hero. Each cell uses a tinted gradient
/// derived from the story's accent + a glass overlay with author info.
struct StoriesView: View {
    @EnvironmentObject private var store: AppStore

    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                SectionHeader(eyebrow: "Today",
                              title: "Stories",
                              trailing: AnyView(EmptyView()))

                if let hero = store.stories.first {
                    StoryTile(story: hero, tall: true)
                        .frame(height: 280)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 14)
                }

                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(store.stories.dropFirst().map { $0 }) { story in
                        StoryTile(story: story, tall: false)
                            .frame(height: 220)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 96)
            }
        }
        .scrollIndicators(.hidden)
    }
}

private struct StoryTile: View {
    let story: Story
    let tall: Bool

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Backdrop: two-stop gradient using the story's accent.
            let base = Color(hex: story.accent) ?? Palette.accent
            LinearGradient(
                colors: [base.opacity(0.92), base.opacity(0.55), .black.opacity(0.25)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .overlay(
                Rectangle().fill(.black.opacity(story.seen ? 0.18 : 0))
            )

            // Author footer chip on glass.
            HStack(spacing: 10) {
                Avatar(user: story.author, size: 28)
                VStack(alignment: .leading, spacing: 1) {
                    Text(story.author.name)
                        .font(Type.title(13))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Text(relative(story.postedAt))
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.75))
                }
                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background {
                if #available(iOS 26.0, *) {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.clear)
                        .glassEffect(.regular, in: .rect(cornerRadius: 16))
                } else {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.ultraThinMaterial)
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
            )
            .padding(10)
        }
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(story.seen ? Palette.hairline : Color.white.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 18, y: 10)
    }

    private func relative(_ date: Date) -> String {
        let f = RelativeDateTimeFormatter()
        f.unitsStyle = .short
        return f.localizedString(for: date, relativeTo: Date())
    }
}

private extension Color {
    init?(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6, let v = UInt32(s, radix: 16) else { return nil }
        let r = Double((v >> 16) & 0xFF) / 255
        let g = Double((v >> 8)  & 0xFF) / 255
        let b = Double(v & 0xFF) / 255
        self = Color(red: r, green: g, blue: b)
    }
}
