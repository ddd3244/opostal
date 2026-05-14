import SwiftUI

/// Single source of truth. In a real app this would talk to a backend; here it is
/// fully local-first so the UI can be exercised end-to-end with no network.
@MainActor
final class AppStore: ObservableObject {
    @Published var me: User
    @Published var conversations: [Conversation]
    @Published var calls: [CallRecord]
    @Published var stories: [Story]
    @Published var preferredAppearance: Appearance = .system

    enum Appearance: String, CaseIterable, Identifiable {
        case system, light, dark
        var id: String { rawValue }
        var label: String {
            switch self {
            case .system: return "Match system"
            case .light:  return "Light"
            case .dark:   return "Dark"
            }
        }
    }

    var colorScheme: ColorScheme? {
        switch preferredAppearance {
        case .system: return nil
        case .light:  return .light
        case .dark:   return .dark
        }
    }

    init(me: User,
         conversations: [Conversation],
         calls: [CallRecord],
         stories: [Story]) {
        self.me = me
        self.conversations = conversations
        self.calls = calls
        self.stories = stories
    }

    static func live() -> AppStore {
        let seed = MockData.seed()
        return AppStore(me: seed.me,
                        conversations: seed.conversations,
                        calls: seed.calls,
                        stories: seed.stories)
    }

    // MARK: - Mutations

    func send(_ text: String, to conversationID: Conversation.ID) {
        guard let idx = conversations.firstIndex(where: { $0.id == conversationID }) else { return }
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let msg = Message(id: UUID(),
                          authorID: me.id,
                          body: trimmed,
                          sentAt: Date(),
                          delivery: .sent)
        conversations[idx].messages.append(msg)
        conversations[idx].lastActivity = msg.sentAt
        // Simulate the recipient typing then replying after a beat.
        Task { await self.simulateReply(for: conversationID) }
    }

    func markRead(_ conversationID: Conversation.ID) {
        guard let idx = conversations.firstIndex(where: { $0.id == conversationID }) else { return }
        conversations[idx].unreadCount = 0
    }

    func togglePin(_ conversationID: Conversation.ID) {
        guard let idx = conversations.firstIndex(where: { $0.id == conversationID }) else { return }
        conversations[idx].pinned.toggle()
    }

    func toggleMute(_ conversationID: Conversation.ID) {
        guard let idx = conversations.firstIndex(where: { $0.id == conversationID }) else { return }
        conversations[idx].muted.toggle()
    }

    private func simulateReply(for id: Conversation.ID) async {
        try? await Task.sleep(nanoseconds: 1_400_000_000)
        guard let idx = conversations.firstIndex(where: { $0.id == id }) else { return }
        conversations[idx].peerIsTyping = true
        try? await Task.sleep(nanoseconds: 1_600_000_000)
        guard let idx2 = conversations.firstIndex(where: { $0.id == id }) else { return }
        conversations[idx2].peerIsTyping = false
        let canned = [
            "Got it",
            "Sure, I'll take a look later today.",
            "Sending you the file in a sec.",
            "Haha okay",
            "Standing by"
        ]
        let peer = conversations[idx2].peer.id
        let reply = Message(id: UUID(),
                            authorID: peer,
                            body: canned.randomElement() ?? "ok",
                            sentAt: Date(),
                            delivery: .sent)
        conversations[idx2].messages.append(reply)
        conversations[idx2].lastActivity = reply.sentAt
    }
}
