import SwiftUI

/// Horizontal strip of story rings, shown at the top of the chats list.
/// Tapping any of them opens the full Stories tab.
struct StoryStrip: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 14) {
                AddStoryCell()
                ForEach(store.stories) { story in
                    StoryRing(story: story)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 4)
        }
    }
}

private struct AddStoryCell: View {
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .strokeBorder(Palette.hairline, style: StrokeStyle(lineWidth: 1.2, dash: [3, 3]))
                    .frame(width: 60, height: 60)
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Palette.ink)
            }
            Text("Your story")
                .font(Type.caption(11))
                .foregroundStyle(Palette.inkMuted)
        }
        .frame(width: 70)
    }
}
