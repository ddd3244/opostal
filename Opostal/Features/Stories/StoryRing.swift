import SwiftUI

struct StoryRing: View {
    let story: Story

    var body: some View {
        VStack(spacing: 8) {
            Avatar(user: story.author, size: 52, ring: .story(seen: story.seen))
                .accessibilityLabel("\(story.author.name) story")
            Text(story.author.name.split(separator: " ").first.map(String.init) ?? story.author.name)
                .font(Type.caption(11))
                .foregroundStyle(Palette.ink.opacity(story.seen ? 0.55 : 1))
                .lineLimit(1)
        }
        .frame(width: 70)
    }
}
