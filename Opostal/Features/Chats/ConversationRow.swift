import SwiftUI

struct ConversationRow: View {
    let conv: Conversation

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Avatar(user: conv.peer,
                   size: 52,
                   ring: .presence(conv.peer.status))

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    if conv.pinned {
                        Image(systemName: "pin.fill")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(Palette.inkMuted)
                    }
                    Text(conv.peer.name)
                        .font(Type.title(17))
                        .foregroundStyle(Palette.ink)
                        .lineLimit(1)
                    Spacer(minLength: 6)
                    Text(timestamp(conv.lastActivity))
                        .font(Type.caption(12))
                        .foregroundStyle(Palette.inkMuted)
                }

                HStack(alignment: .center, spacing: 6) {
                    if let last = conv.lastMessage {
                        if conv.peerIsTyping {
                            TypingDots()
                        } else {
                            Text(last.body)
                                .font(Type.body(14))
                                .foregroundStyle(Palette.inkMuted)
                                .lineLimit(2)
                        }
                    }
                    Spacer(minLength: 6)

                    if conv.muted {
                        Image(systemName: "bell.slash.fill")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(Palette.inkMuted)
                    }
                    if conv.unreadCount > 0 {
                        UnreadDot(count: conv.unreadCount, muted: conv.muted)
                    }
                }
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
        .contentShape(Rectangle())
    }

    private func timestamp(_ date: Date) -> String {
        let cal = Calendar.current
        if cal.isDateInToday(date) {
            let f = DateFormatter()
            f.dateFormat = "HH:mm"
            return f.string(from: date)
        }
        if cal.isDateInYesterday(date) { return "Yesterday" }
        if let days = cal.dateComponents([.day], from: date, to: Date()).day, days < 7 {
            let f = DateFormatter()
            f.dateFormat = "EEE"
            return f.string(from: date)
        }
        let f = DateFormatter()
        f.dateFormat = "d MMM"
        return f.string(from: date)
    }
}

private struct UnreadDot: View {
    let count: Int
    let muted: Bool
    var body: some View {
        Text(count > 99 ? "99+" : "\(count)")
            .font(.system(size: 11, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(
                Capsule().fill(muted ? Palette.inkMuted : Palette.accent)
            )
    }
}
