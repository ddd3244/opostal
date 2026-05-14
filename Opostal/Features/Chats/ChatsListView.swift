import SwiftUI

struct ChatsListView: View {
    @EnvironmentObject private var store: AppStore
    @State private var query = ""
    @State private var openConversation: Conversation?

    private var filtered: [Conversation] {
        let sorted = store.conversations.sorted {
            if $0.pinned != $1.pinned { return $0.pinned && !$1.pinned }
            return $0.lastActivity > $1.lastActivity
        }
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return sorted }
        return sorted.filter {
            $0.peer.name.lowercased().contains(q) ||
            ($0.lastMessage?.body.lowercased().contains(q) ?? false)
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                SectionHeader(
                    eyebrow: "Inbox",
                    title: "Chats",
                    trailing: AnyView(
                        ComposeButton()
                    )
                )

                SearchPill(text: $query, placeholder: "Search messages")
                    .padding(.horizontal, 20)
                    .padding(.bottom, 8)

                StoryStrip()
                    .padding(.bottom, 8)

                LazyVStack(spacing: 0) {
                    ForEach(filtered) { conv in
                        Button {
                            store.markRead(conv.id)
                            openConversation = conv
                        } label: {
                            ConversationRow(conv: conv)
                        }
                        .buttonStyle(.plain)
                        .swipeActions(conv: conv)

                        if conv.id != filtered.last?.id {
                            Divider()
                                .background(Palette.hairline)
                                .padding(.leading, 84)
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.top, 4)

                Color.clear.frame(height: 96) // breathing room above tab bar
            }
        }
        .scrollIndicators(.hidden)
        .fullScreenCover(item: $openConversation) { conv in
            ConversationView(conversationID: conv.id)
                .environmentObject(store)
        }
    }
}

private extension View {
    @ViewBuilder
    func swipeActions(conv: Conversation) -> some View {
        // Native swipeActions only exist on List; we approximate with a
        // long-press menu instead, so that the row keeps the cleaner glass row look.
        self.contextMenu {
            ConversationContextMenu(conv: conv)
        }
    }
}

private struct ConversationContextMenu: View {
    @EnvironmentObject private var store: AppStore
    let conv: Conversation
    var body: some View {
        Button {
            store.togglePin(conv.id)
        } label: {
            Label(conv.pinned ? "Unpin" : "Pin to top",
                  systemImage: conv.pinned ? "pin.slash" : "pin")
        }
        Button {
            store.toggleMute(conv.id)
        } label: {
            Label(conv.muted ? "Unmute" : "Mute",
                  systemImage: conv.muted ? "bell" : "bell.slash")
        }
        Button(role: .destructive) {
            // delete is intentionally a no-op for now to avoid destructive UX
            // without confirmation; hooking up later.
        } label: {
            Label("Delete chat", systemImage: "trash")
        }
    }
}

private struct ComposeButton: View {
    var body: some View {
        Image(systemName: "square.and.pencil")
            .font(.system(size: 18, weight: .medium))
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
            .padding(.trailing, 20)
    }
}
