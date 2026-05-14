import SwiftUI

struct ConversationView: View {
    @EnvironmentObject private var store: AppStore
    @Environment(\.dismiss) private var dismiss
    let conversationID: Conversation.ID

    @State private var draft = ""
    @FocusState private var focused: Bool

    private var conv: Conversation? {
        store.conversations.first(where: { $0.id == conversationID })
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ChatBackdrop()
                .ignoresSafeArea()

            if let conv {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 8) {
                            Color.clear.frame(height: 80) // header spacer
                            ForEach(messagesWithGrouping(conv.messages)) { item in
                                MessageBubble(item: item, me: store.me)
                                    .id(item.message.id)
                                    .transition(.asymmetric(
                                        insertion: .move(edge: .bottom).combined(with: .opacity),
                                        removal: .opacity))
                            }
                            if conv.peerIsTyping {
                                HStack {
                                    TypingDots()
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 12)
                                        .background {
                                            if #available(iOS 26.0, *) {
                                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                                    .fill(.clear)
                                                    .glassEffect(.regular, in: .rect(cornerRadius: 22))
                                            } else {
                                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                                    .fill(.ultraThinMaterial)
                                            }
                                        }
                                    Spacer()
                                }
                                .padding(.leading, 16)
                                .id("typing")
                            }
                            Color.clear.frame(height: 96)
                        }
                        .padding(.horizontal, 12)
                    }
                    .scrollIndicators(.hidden)
                    .onAppear {
                        if let lastID = conv.messages.last?.id {
                            proxy.scrollTo(lastID, anchor: .bottom)
                        }
                    }
                    .onChange(of: conv.messages.count) { _, _ in
                        withAnimation(Motion.primary) {
                            if let lastID = conv.messages.last?.id {
                                proxy.scrollTo(lastID, anchor: .bottom)
                            }
                        }
                    }
                }
            } else {
                EmptyConversation()
            }

            ComposerBar(text: $draft, focused: $focused) {
                guard let conv else { return }
                store.send(draft, to: conv.id)
                draft = ""
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 8)
        }
        .safeAreaInset(edge: .top) {
            ConversationHeader(conv: conv, onBack: { dismiss() })
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    /// Groups messages so consecutive bubbles by the same author render compactly.
    private func messagesWithGrouping(_ messages: [Message]) -> [BubbleItem] {
        var out: [BubbleItem] = []
        for (i, m) in messages.enumerated() {
            let prev = i > 0 ? messages[i - 1] : nil
            let next = i < messages.count - 1 ? messages[i + 1] : nil
            let isFirstOfRun = prev?.authorID != m.authorID
            let isLastOfRun  = next?.authorID != m.authorID
            out.append(BubbleItem(message: m,
                                  isFirstOfRun: isFirstOfRun,
                                  isLastOfRun: isLastOfRun))
        }
        return out
    }
}

struct BubbleItem: Identifiable {
    let message: Message
    let isFirstOfRun: Bool
    let isLastOfRun: Bool
    var id: UUID { message.id }
}

private struct ConversationHeader: View {
    let conv: Conversation?
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 17, weight: .semibold))
                    .frame(width: 38, height: 38)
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
            .buttonStyle(.plain)

            if let conv {
                Avatar(user: conv.peer, size: 36, ring: .presence(conv.peer.status))
                VStack(alignment: .leading, spacing: 1) {
                    Text(conv.peer.name)
                        .font(Type.title(16))
                        .foregroundStyle(Palette.ink)
                    Text(conv.peerIsTyping ? "Typing…" : conv.peer.status.label)
                        .font(.system(size: 12))
                        .foregroundStyle(conv.peerIsTyping ? Palette.accent : Palette.inkMuted)
                }
                Spacer()
                HeaderAction(icon: "video")
                HeaderAction(icon: "phone")
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background {
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(
                    Rectangle().fill(Palette.canvas.opacity(0.55))
                )
                .ignoresSafeArea(edges: .top)
        }
        .overlay(alignment: .bottom) {
            Rectangle().fill(Palette.hairline).frame(height: 0.5)
        }
    }
}

private struct HeaderAction: View {
    let icon: String
    var body: some View {
        Image(systemName: icon)
            .font(.system(size: 16, weight: .medium))
            .frame(width: 38, height: 38)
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

private struct EmptyConversation: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("Conversation unavailable")
                .font(Type.title(18))
                .foregroundStyle(Palette.ink)
            Text("This chat may have been removed.")
                .font(Type.body(14))
                .foregroundStyle(Palette.inkMuted)
        }
    }
}

/// Soft warm/dark wash behind chats — replaces "wallpaper" without using
/// stock images. Good surface for Liquid Glass to refract.
private struct ChatBackdrop: View {
    var body: some View {
        ZStack {
            Palette.canvas
            // Two soft, off-screen radial blooms for the glass to refract.
            Circle()
                .fill(Palette.accent.opacity(0.18))
                .frame(width: 420, height: 420)
                .blur(radius: 80)
                .offset(x: -160, y: -260)
            Circle()
                .fill(Color(red: 0.78, green: 0.55, blue: 0.39).opacity(0.14))
                .frame(width: 360, height: 360)
                .blur(radius: 90)
                .offset(x: 180, y: 320)
        }
    }
}
